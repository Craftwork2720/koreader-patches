local UIManager = require("ui/uimanager")
local _         = require("gettext")

local M = {
    _active = false,
    _file   = nil,
}

local ok_rh, ReadHistory = pcall(require, "readhistory")
if ok_rh and ReadHistory then
    local orig_addItem = ReadHistory.addItem
    ReadHistory.addItem = function(self, file, ts, no_flush)
        if M._active and file == M._file then return end
        return orig_addItem(self, file, ts, no_flush)
    end

    -- ReaderUI:onClose always calls this: it rewrites hist[1].time and flushes.
    -- In incognito the incognito book is not in history, so hist[1] is the
    -- previous book (or nil on a fresh device). Skip it to avoid touching that
    -- entry or crashing on an empty history.
    local orig_updateLastBookTime = ReadHistory.updateLastBookTime
    ReadHistory.updateLastBookTime = function(self, no_flush)
        if M._active then return end
        return orig_updateLastBookTime(self, no_flush)
    end

    local orig_reload = ReadHistory.reload
    ReadHistory.reload = function(self, force_read)
        orig_reload(self, force_read)
        if not M._active then return end
        local filtered = {}
        for _, item in ipairs(self.hist) do
            if item.file ~= M._file then
                table.insert(filtered, item)
            end
        end
        if #filtered ~= #self.hist then
            self.hist = filtered
        end
    end
end

-- ReaderUI:onClose also bumps the book's access time in every collection it
-- belongs to. In incognito, leave that untouched too.
local ok_rc, ReadCollection = pcall(require, "readcollection")
if ok_rc and ReadCollection then
    local orig_updateCollectionTime = ReadCollection.updateLastBookTime
    ReadCollection.updateLastBookTime = function(self, file)
        if M._active then return end
        return orig_updateCollectionTime(self, file)
    end
end

local ok_dr, DocumentRegistry = pcall(require, "document/documentregistry")
if ok_dr and DocumentRegistry then
    local orig_openDocument = DocumentRegistry.openDocument
    DocumentRegistry.openDocument = function(self, file, provider)
        local doc = orig_openDocument(self, file, provider)
        if doc and M._active and file == M._file then
            doc.is_pic = true
        end
        return doc
    end
end

local ok_ds, DocSettings = pcall(require, "docsettings")
if ok_ds and DocSettings then
    local orig_flush = DocSettings.flush
    DocSettings.flush = function(self_ds, ...)
        if M._active then return end
        return orig_flush(self_ds, ...)
    end
end

UIManager:scheduleIn(0, function()
    local ok_rui, ReaderUI = pcall(require, "apps/reader/readerui")
    if not ok_rui or not ReaderUI then return end

    local orig_saveSettings = ReaderUI.saveSettings
    ReaderUI.saveSettings = function(self_rui, ...)
        if M._active then
            self_rui:handleEvent(require("ui/event"):new("SaveSettings"))
            return
        end
        return orig_saveSettings(self_rui, ...)
    end

    local orig_reloadDocument = ReaderUI.reloadDocument
    if orig_reloadDocument then
        ReaderUI.reloadDocument = function(self_rui, ...)
            if M._active then
                require("ui/widget/notification"):notify(_("Incognito: document reload suppressed"))
                return
            end
            return orig_reloadDocument(self_rui, ...)
        end
    end

    local orig_onClose = ReaderUI.onClose
    ReaderUI.onClose = function(self_rui, ...)
        if not M._active then
            return orig_onClose(self_rui, ...)
        end
        local closed_file = M._file
        local ret = orig_onClose(self_rui, ...)
        M._active = false
        M._file   = nil
        local ok_bl, BookList = pcall(require, "ui/widget/booklist")
        if ok_bl and BookList and BookList.resetBookInfoCache then
            BookList.resetBookInfoCache(closed_file)
        end
        return ret
    end
end)

-- Register the long-press dialog buttons now, before plugins are loaded:
-- ink-away registers its row on the FileManager *instance*, which shadows a
-- class-level list registered later from a scheduled callback (issue #4).
local function row_func(file, is_file)
    if not is_file then return nil end
    return {
        {
            text = _("Open Incognito"),
            callback = function()
                M._active = true
                M._file   = file
                local dialog = UIManager:getTopmostVisibleWidget()
                if dialog then UIManager:close(dialog) end
                UIManager:scheduleIn(0.1, function()
                    require("apps/reader/readerui"):showReader(file)
                end)
            end,
        },
    }
end

local ok_fm, FileManager = pcall(require, "apps/filemanager/filemanager")
if ok_fm and FileManager then
    -- Register early: the class-level list then exists before plugins load, so
    -- ink-away (and anything else registering on the FileManager instance)
    -- inherits it instead of shadowing it.
    FileManager.addFileDialogButtons(FileManager, "incognito", row_func)

    local dialog_classes = { FileManager }

    local ok_fmh, FileManagerHistory = pcall(require, "apps/filemanager/filemanagerhistory")
    if ok_fmh and FileManagerHistory then
        FileManager.addFileDialogButtons(FileManagerHistory, "incognito", row_func)
        dialog_classes[#dialog_classes + 1] = FileManagerHistory
    end

    local ok_fmc, FileManagerCollection = pcall(require, "apps/filemanager/filemanagercollection")
    if ok_fmc and FileManagerCollection then
        FileManager.addFileDialogButtons(FileManagerCollection, "incognito", row_func)
        dialog_classes[#dialog_classes + 1] = FileManagerCollection
    end

    local ok_fms, FileManagerFileSearcher = pcall(require, "apps/filemanager/filemanagerfilesearcher")
    if ok_fms and FileManagerFileSearcher then
        FileManager.addFileDialogButtons(FileManagerFileSearcher, "incognito", row_func)
        dialog_classes[#dialog_classes + 1] = FileManagerFileSearcher
    end

    -- Plugins add their rows during FileManager:init, so move ours after them:
    -- the dialog keeps its familiar order (plugins first, then the patches:
    -- exclude-folders, then incognito) whatever the plugin load order.
    local function moveToEnd(t, id)
        local by_pos = {}
        for rid, pos in pairs(t.index or {}) do by_pos[pos] = rid end
        local kept, moved = {}, {}
        for i = 1, #t do
            local entry = { id = by_pos[i], fn = t[i] }
            if entry.id == id then
                moved[#moved + 1] = entry
            else
                kept[#kept + 1] = entry
            end
        end
        if #moved == 0 then return end
        for i = #t, 1, -1 do t[i] = nil end
        t.index = {}
        for _, list in ipairs({ kept, moved }) do
            for _, e in ipairs(list) do
                t[#t + 1] = e.fn
                if e.id then t.index[e.id] = #t end
            end
        end
    end

    local orig_FM_init = FileManager.init
    FileManager.init = function(self, ...)
        local ret = orig_FM_init(self, ...)
        local rows = self.file_dialog_added_buttons
        if rows then moveToEnd(rows, "incognito") end
        for _, cls in ipairs(dialog_classes) do
            local class_rows = cls.file_dialog_added_buttons
            if class_rows then moveToEnd(class_rows, "incognito") end
        end
        return ret
    end
end

return M
