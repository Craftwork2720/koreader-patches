-- 1-gettext-translate.lua
-- Translates only strings wrapped in _("...") calls across patches and plugins.
-- Injected after official .po files load, so it only fills in missing strings
-- without overwriting existing official translations.
--
-- HOW TO ADD TRANSLATIONS:
--   1. Find the string in the source file — it will look like _("Some text") and _([[Some text]])
--   2. Add a line to the table of your language:  ["Some text"] = "Your translation",
--   3. Set LANGUAGE to your language code (e.g. "de", "fr", "es", "pl", "pt_BR") etc.
--   4. Set the same language in KOReader.
--
-- Every language has its own table near the bottom of this file; a new language
-- needs both the table and an entry in `catalogs`. Strings that KOReader's own
-- .po files already translate can be left out of the table.

-- ============================================================
-- CONFIGURATION — set your language code here
-- ============================================================
local LANGUAGE = "pl"

-- ============================================================

local GetText = require("gettext")

local pl = {
    
    -- =========================================================
    -- POLISH — the author's personal entries, kept as an example.
    -- Add your language as a new table further down this file.
    -- Format:  ["Original english text"] = "Translated text",
    -- =========================================================

    -- 5. Remove the my private translations below and add your own:


-- ============================================  START  ============================================= --

    -- === 2-incognito.lua / incognito.koplugin ===
    ["Open Incognito"]                           = "Otwórz incognito",
    ["Incognito"] = "Incognito",
    ["Incognito: document reload suppressed"] = "Incognito: przeładowanie dokumentu zablokowane",
    ["Opens books in incognito mode — no reading history, no progress saved, no document settings written to disk, no reading statistics recorded."] = "Otwiera książki w trybie incognito — bez historii czytania, bez zapisu postępu, bez ustawień dokumentu i bez rejestrowania statystyk.",

    -- === 2-exclude-folders.lua ===
    ["History"]                                                                                    = "Historia",
    ["Statistics"]                                                                                 = "Statystyki",
    ["Remove from exclusion list?"]                                                                = "Usunąć z listy wykluczeń?",
    ["Remove"]                                                                                     = "Usuń",
    ["(nothing excluded yet)"]                                                                     = "(brak wykluczeń)",
    ["＋ Add folder path…"]                                                                        = "＋ Dodaj ścieżkę folderu…",
    ["Exclude folder"]                                                                             = "Wyklucz folder",
    ["Any path fragment will match — e.g. 'Comics' excludes all folders and files containing that name."] = "Dowolny fragment ścieżki — np. 'Komiksy' wyklucza wszystkie foldery i pliki zawierające tę nazwę.",
    ["/path/to/folder"]                                                                            = "/ścieżka/do/folderu",
    ["Cancel"]                                                                                     = "Anuluj",
    ["Add"]                                                                                        = "Dodaj",
    ["Already in the list."]                                                                       = "Już na liście.",
    ["file"]                                                                                       = "plik",
    ["folder"]                                                                                     = "folder",
    ["✓ Ignored in History"]                                                                       = "✓ Ignorowany w historii",
    ["Ignore in History"]                                                                          = "Ignoruj w historii",
    [" added to exclusion list. Existing entries will be removed on next History open."]           = " dodano do listy wykluczeń. Istniejące wpisy zostaną usunięte przy następnym otwarciu historii.",
    ["✓ Ignored in Statistics"]                                                                    = "✓ Ignorowany w statystykach",
    ["Ignore in Statistics"]                                                                       = "Ignoruj w statystykach",
    ["Exclude from History & Statistics"]                                                          = "Wyklucz z historii i statystyk",
    ["Excluded from History"]                                                                      = "Wykluczone z historii",
    ["Excluded from Statistics"]                                                                   = "Wykluczone ze statystyk",
    ["Exclude this book…"]                                                                         = "Wyklucz tę książkę…",
    ["Change will take effect after reopening the book."]                                          = "Zmiana zostanie zastosowana po ponownym otwarciu książki.",

    -- === 2-physical-page-count.lua ===
    ["Physical page count"]                                                                        = "Liczba stron fizycznych",
    ["Enter the number of pages in the physical book.\nKOReader will calculate characters per page automatically."] = "Podaj liczbę stron fizycznej książki.\nKOReader automatycznie obliczy liczbę znaków na stronę.",
    ["Calculating page numbers…\nThis may take a moment, please wait."]                             = "Obliczanie numerów stron…\nTo może chwilę potrwać, proszę czekać.",
    ["Cancel"]                                                                                     = "Anuluj",
    ["Set"]                                                                                        = "Ustaw",
    ["Clear"]                                                                                      = "Wyczyść",
    ["Show stable page numbers in margin"]                                                         = "Pokaż stabilne numery stron na marginesie",
    ["Match printed page numbers…"]                                                                = "Dopasuj numerację do książki…",
    ["Match printed page numbers"]                                                                 = "Dopasuj numerację do książki",

    -- === 2-hide-status-bar.lua ===
    ["Hide status bar"]              = "Ukryj pasek stanu",
    ["Show status bar"]              = "Pokaż pasek stanu",
    ["Toggle status bar visibility"] = "Przełącz widoczność paska stanu",
    ["Hide status bar in night mode"] = "Ukryj pasek stanu w trybie nocnym",

    
    -- === foldermemory.koplugin / foldermemory_menu.lua ===
    ["Book status: %1"]                                                                             = "Status książki: %1",
    ["Classic (filename only)"]                                                                     = "Klasyczny (tylko nazwy plików)",
    ["Mosaic with cover images"]                                                                    = "Mozaika z okładkami",
    ["Mosaic with text covers"]                                                                     = "Mozaika z okładkami tekstowymi",
    ["Detailed list with cover images and metadata"]                                                = "Lista szczegółowa z okładkami i metadanymi",
    ["Detailed list with metadata, no images"]                                                      = "Lista szczegółowa z metadanymi, bez obrazów",
    ["Detailed list with cover images and filenames"]                                               = "Lista szczegółowa z okładkami i nazwami plików",
    ["Display mode"]                                                                                = "Tryb wyświetlania",
    ["Sort by: %1"]                                                                                 = "Sortuj według: %1",
    ["Reverse sorting"]                                                                             = "Odwrotne sortowanie",
    ["Folders and files mixed"]                                                                     = "Foldery i pliki zmieszane",
    ["Items per page in portrait mosaic mode: %1 × %2"]                                             = "Elementy na stronę w pionowym trybie mozaiki: %1 × %2",
    ["Default portrait mosaic mode"]                                                                = "Domyślny pionowy tryb mozaiki",
    ["Columns"]                                                                                     = "Kolumny",
    ["Rows"]                                                                                        = "Wiersze",
    ["Items per page in landscape mosaic mode: %1 × %2"]                                            = "Elementy na stronę w poziomym trybie mozaiki: %1 × %2",
    ["Default landscape mosaic mode"]                                                               = "Domyślny poziomy tryb mozaiki",
    ["Items per page in portrait list mode: %1"]                                                    = "Elementy na stronę w pionowym trybie listy: %1",
    ["Default portrait list mode"]                                                                  = "Domyślny pionowy tryb listy",
    ["Portrait mosaic mode"]                                                                        = "Pionowy tryb mozaiki",
    ["Landscape mosaic mode"]                                                                       = "Poziomy tryb mozaiki",
    ["Portrait list mode"]                                                                          = "Pionowy tryb listy",
    ["Clear saved settings for this folder"]                                                        = "Wyczyść zapisane ustawienia tego folderu",
    ["Clear saved settings for this folder? Settings will revert to default or global values."]     = "Wyczyścić zapisane ustawienia tego folderu? Przywrócone zostaną ustawienia domyślne lub globalne.",
    ["Clear"]                                                                                       = "Wyczyść",
    ["Folder settings cleared."]                                                                    = "Ustawienia folderu wyczyszczone.",
    ["Folder memory"]                                                                               = "Pamięć folderu",
    ["Configure this folder"]                                                                       = "Konfiguruj ten folder",
    ["Inherit settings from parent folders"]                                                        = "Dziedzicz ustawienia z folderów nadrzędnych",
    ["Configure default settings"]                                                                  = "Konfiguruj ustawienia domyślne",
    ["Clear all saved folder settings"]                                                             = "Wyczyść wszystkie zapisane ustawienia folderów",
    ["Clear all saved folder settings? Default settings will be kept if they exist."]               = "Wyczyścić wszystkie zapisane ustawienia folderów? Ustawienia domyślne zostaną zachowane, jeśli istnieją.",
    ["Clear all"]                                                                                   = "Wyczyść wszystko",
    ["All folder memory cleared."]                                                                  = "Cała pamięć folderów wyczyszczona.",

-- === pagenumbercrop.koplugin_meta.lua ===
    ["Page number crop"]                                                                           = "Przycinanie numeru strony",
    ["Crops the bottom strip of PDF/DjVu pages, to remove printed page numbers. Optionally skips cropping almost-blank pages."] = "Przycina dolny pasek stron PDF/DjVu, aby usunąć wydrukowane numery stron. Opcjonalnie pomija przycinanie niemal pustych stron.",

    -- === main.lua ===
    ["Page Number Crop"]                                                                           = "Przycinanie numeru strony",
    ["No crop on blank pages"]                                                                     = "Bez przycinania pustych stron",
    ["Page Number Crop: check for updates"]                                                        = "Przycinanie numeru strony: sprawdź aktualizacje",
    ["Could not find the updater component."]                                                      = "Nie znaleziono komponentu aktualizacji.",
    ["Page Number Crop: on"]                                                                       = "Przycinanie numeru strony: włączone",
    ["Page Number Crop: off"]                                                                      = "Przycinanie numeru strony: wyłączone",
    ["No crop on blank pages: on"]                                                                 = "Bez przycinania pustych stron: włączone",
    ["No crop on blank pages: off"]                                                                = "Bez przycinania pustych stron: wyłączone",
    ["Page Number Crop: only available when \"Page Crop\" is \"auto\"."]                           = "Przycinanie numeru strony: dostępne tylko gdy \"Przycinanie strony\" jest ustawione na \"auto\".",
    ["Cropped the page number on this page."]                                                      = "Przycięto numer strony na tej stronie.",
    ["No page number found on this page."]                                                         = "Nie znaleziono numeru strony na tej stronie.",
    ["Crop page number on this page"]                                                              = "Przytnij numer strony na tej stronie",
    ["Page Number Crop: toggle"]                                                                   = "Przycinanie numeru strony: przełącz",
    ["No crop on blank pages: toggle"]                                                              = "Bez przycinania pustych stron: przełącz",

    -- === pagenumbercrop_updater.lua ===
    ["Downloading update %1…"]                                                                     = "Pobieranie aktualizacji %1…",
    ["Download failed: %1"]                                                                        = "Pobieranie nie powiodło się: %1",
    ["Could not install update: %1"]                                                               = "Nie udało się zainstalować aktualizacji: %1",
    ["Page Number Crop was updated to %1.\nRestart KOReader now to use the new version?"]          = "Przycinanie numeru strony zostało zaktualizowane do wersji %1.\nZrestartować KOReader teraz, aby użyć nowej wersji?",
    ["Restart"]                                                                                     = "Uruchom ponownie",
    ["Later"]                                                                                       = "Później",
    ["Update cancelled."]                                                                           = "Anulowano aktualizację.",
    ["Page Number Crop is up to date (%1)."]                                                       = "Przycinanie numeru strony jest aktualne (%1).",
    ["A new version of Page Number Crop is available: %1 (you have %2)."]                          = "Dostępna jest nowa wersja Przycinania numeru strony: %1 (masz %2).",
    ["No downloadable update asset was found; open the release page instead?"]                     = "Nie znaleziono pliku aktualizacji do pobrania; otworzyć zamiast tego stronę wydania?",
    ["Open in browser"]                                                                             = "Otwórz w przeglądarce",
    ["Cancel"]                                                                                       = "Anuluj",
    ["Download and install now?"]                                                                   = "Pobrać i zainstalować teraz?",
    ["Update"]                                                                                       = "Aktualizuj",
    ["Checking for updates…"]                                                                        = "Sprawdzanie aktualizacji…",
    ["Could not check for updates."]                                                                 = "Nie udało się sprawdzić aktualizacji.",
    ["Could not check for updates: %1"]                                                              = "Nie udało się sprawdzić aktualizacji: %1",
    ["Update check cancelled."]                                                                      = "Anulowano sprawdzanie aktualizacji.",
-- ============================================  OTHER  ============================================= --

    -- === 2-browser-up-folder.lua ===
    ["Hide empty folders"]                          = "Ukryj puste foldery",
    ["Hide up folders"]                             = "Ukryj folder nadrzędny",

    -- === 2-automatic-book-series.lua ===
    ["Group book series into folders"]              = "Grupuj serie w foldery",
    ["Group series"]                                = "Grupuj serie",
    ["Group even if folder has one series"]         = "Grupuj nawet gdy folder ma jedną serię",

    -- === 2-browser-folder-cover.lua ===
    ["Crop folder custom image"]                    = "Przytnij własny obraz folderu",
    ["Folder name centered"]                        = "Wyśrodkuj nazwę folderu",
    ["Show folder name"]                            = "Pokaż nazwę folderu",

    -- === 2-browser-hide-underline.lua ===
    ["Hide last visited underline"]                 = "Ukryj podkreślenie ostatnio odwiedzonego",
    ["Mosaic and detailed list settings"]           = "Ustawienia mozaiki i listy szczegółowej",

    -- === 2-custom-navbar.lua ===
    ["Manga"]                                       = "Manga",
    ["News"]                                        = "Wiadomości",
    ["Continue"]                                    = "Kontynuuj",
    ["History"]                                     = "Historia",
    ["Favorites"]                                   = "Ulubione",
    ["Collections"]                                 = "Kolekcje",
    ["OPDS"]                                        = "OPDS",
    ["Exit"]                                        = "Wyjście",
    ["Manga folder not found: "]                    = "Nie znaleziono folderu manga: ",
    ["Rakuyomi plugin is not installed."]           = "Wtyczka Rakuyomi nie jest zainstalowana.",
    ["News folder not found: "]                     = "Nie znaleziono folderu wiadomości: ",
    ["QuickRSS plugin is not installed."]           = "Wtyczka QuickRSS nie jest zainstalowana.",
    ["Cannot open last document"]                   = "Nie można otworzyć ostatniego dokumentu",
    ["OPDS Browser plugin is not installed or not enabled."] = "Wtyczka OPDS Browser nie jest zainstalowana lub wyłączona.",
    ["Navbar settings"]                             = "Ustawienia paska nawigacji",
    ["Show labels"]                                 = "Pokaż etykiety",
    ["Show top border"]                             = "Pokaż górną ramkę",
    ["Active tab"]                                  = "Aktywna karta",
    ["Enable active tab styling"]                   = "Włącz styl aktywnej karty",
    ["Bold active tab"]                             = "Pogrub aktywną kartę",
    ["Active tab underline"]                        = "Podkreśl aktywną kartę",
    ["Underline location: "]                        = "Położenie podkreślenia: ",
    ["above"]                                       = "powyżej",
    ["below"]                                       = "poniżej",
    ["Colored active tab"]                          = "Kolorowa aktywna karta",
    ["Tabs"]                                        = "Karty",
    ["Arrange tabs"]                                = "Ułóż karty",
    ["Arrange navbar tabs"]                         = "Ułóż karty paska nawigacji",
    ["Books tab label: "]                           = "Etykieta karty Książki: ",
    ["Books"]                                       = "Książki",
    ["Home"]                                        = "Strona główna",
    ["Library"]                                     = "Biblioteka",
    ["Custom"]                                      = "Własna",
    ["Custom: "]                                    = "Własna: ",
    ["Books tab label"]                             = "Etykieta karty Książki",
    ["Cancel"]                                      = "Anuluj",
    ["Set"]                                         = "Ustaw",
    ["Manga tab action: "]                          = "Akcja karty Manga: ",
    ["Folder"]                                      = "Folder",
    ["Rakuyomi"]                                    = "Rakuyomi",
    ["Open Rakuyomi"]                               = "Otwórz Rakuyomi",
    ["Open folder: "]                               = "Otwórz folder: ",
    ["Open folder"]                                 = "Otwórz folder",
    ["News tab action: "]                           = "Akcja karty Wiadomości: ",
    ["QuickRSS"]                                    = "QuickRSS",
    ["Open QuickRSS"]                               = "Otwórz QuickRSS",
    ["Advanced"]                                    = "Zaawansowane",
    ["Show navbar in standalone views"]             = "Pokaż pasek nawigacji w widokach samodzielnych",
    ["Show the navbar in History, Favorites, Collections, Rakuyomi, QuickRSS, and OPDS views."] = "Pokazuje pasek nawigacji w widokach Historia, Ulubione, Kolekcje, Rakuyomi, QuickRSS i OPDS.",
    ["Show top gap"]                                = "Pokaż górny odstęp",
    ["Add spacing above the navbar to separate it from the content above."] = "Dodaje odstęp powyżej paska nawigacji oddzielający go od treści.",
    ["Refresh navbar"]                              = "Odśwież pasek nawigacji",

    -- === 2-browser-double-tap.lua ===
    ["Double-tap to open books"]                    = "Podwójne dotknięcie do otwierania książek",
    ["Require double-tap to open"]                  = "Wymagaj podwójnego dotknięcia do otwarcia",
    ["Double-tap timeout (ms)"]                     = "Limit czasu podwójnego dotknięcia (ms)",
    ["Double-tap timeout (milliseconds)"]           = "Limit czasu podwójnego dotknięcia (milisekundy)",
    ["Maximum time between taps to register as double-tap"] = "Maksymalny czas między dotknięciami rejestrowany jako podwójne dotknięcie",

    -- === 2-quick-settings.lua ===
    ["Are you sure you want to restart KOReader?"] = "Czy na pewno chcesz ponownie uruchomić KOReader?",
    ["Restart"]                                    = "Uruchom ponownie",
    ["Are you sure you want to exit KOReader?"]    = "Czy na pewno chcesz wyjść z KOReader?",
    ["Calibre plugin is not available."]           = "Wtyczka Calibre nie jest dostępna.",
    ["Frontlight"]                                 = "Podświetlenie",
    ["Max"]                                        = "Maks",
    ["Warmth"]                                     = "Ciepło",
    ["Wi-Fi"]                                      = "Wi-Fi",
    ["Night mode"]                                 = "Tryb nocny",
    ["SSH"]                                        = "SSH",
    ["FileBrowser"]                                = "Przeglądarka plików",
    ["KODashboard"]                                = "KODashboard",
    ["Rotate"]                                     = "Obróć",
    ["USB"]                                        = "USB",
    ["File search"]                                = "Szukaj pliku",
    ["Cloud storage"]                              = "Chmura",
    ["Z-Library"]                                  = "Z-Library",
    ["Calibre"]                                    = "Calibre",
    ["Sleep"]                                      = "Uśpij",
    ["Arrange buttons"]                            = "Ułóż przyciski",
    ["Arrange quick settings buttons"]             = "Ułóż przyciski szybkich ustawień",
    ["Quick settings"]                             = "Ustawienia szybkiego menu",
    ["Buttons"]                                    = "Przyciski",
    ["Show frontlight slider"]                     = "Pokaż suwak podświetlenia",
    ["Show warmth slider"]                         = "Pokaż suwak ciepła",
    ["Always open on this tab"]                    = "Zawsze otwieraj tę kartę",

    -- === 2-invert-document.lua ===
    ["Invert Document"]                            = "Odwróć dokument",
    ["off"]                                        = "wył.",
    ["on"]                                         = "wł.",
    ["Invert document in night mode. Useful for image heavy documents such as comics or manga."] =
        "Odwraca dokument w trybie nocnym. Przydatne dla dokumentów z dużą ilością obrazów, takich jak komiksy lub manga.",

    -- === 2-statusbar-thin-chapter.lua ===
    ["Progress bar"]                               = "Pasek postępu",
    ["Thickness and height: thin"]                 = "Grubość i wysokość: cienki",
    ["Thickness and height: thick"]                = "Grubość i wysokość: gruby",
    ["Thin"]                                       = "Cienki",
    ["Show chapter markers"]                       = "Pokaż znaczniki rozdziałów",

    -- === 2-turn-off-frontlight-during-refresh.lua ===
    ["Frontlight refresh"]                         = "Odświeżanie podświetlenia",
    ["Enable turning off frontlight on refresh"]   = "Włącz wyłączanie podświetlenia przy odświeżaniu",
    ["Force frontlight off every page turn"]       = "Wymuś wyłączanie podświetlenia przy każdej stronie",
    ["Turn off frontlight on UI refreshes"]        = "Wyłącz podświetlenie przy odświeżaniu UI",
    ["Turn off frontlight in reader only"]         = "Wyłącz podświetlenie tylko w trybie czytania",
    ["Dim relative to current brightness"]         = "Przyciemnij względem bieżącej jasności",
    ["Dim level: "]                                = "Poziom przyciemnienia: ",
    ["Dim level"]                                  = "Poziom przyciemnienia",
    ["Frontlight brightness on refresh. (Lower ⇛ Darker)"] = "Jasność podświetlenia przy odświeżaniu. (Niżej ⇛ Ciemniej)",
    ["Toggle turning off frontlight on refresh"]   = "Przełącz wyłączanie podświetlenia przy odświeżaniu",
    ["Toggle force frontlight off every page turn"] = "Przełącz wymuszanie wyłączania podświetlenia przy przekręceniu strony",
    ["Toggle turning off frontlight in UI refreshes"] = "Przełącz wyłączanie podświetlenia przy odświeżaniu UI",
    ["Toggle turning off frontlight in reader only"] = "Przełącz wyłączanie podświetlenia tylko w trybie czytania",

    -- === 2--ui-font.lua ===
    ["UI font: %1"]                                = "Czcionka UI: %1",
    ["Restart to apply the UI font change"]        = "Uruchom ponownie, aby zastosować zmianę czcionki UI",

    -- === 2-redacted-screensaver.lua ===
    ["Use redacted screensaver when reading"]      = "Używaj wygaszacza z zamazaniem podczas czytania",
    ["When enabled, shows the current page with random words blacked out like a redacted document while reading a book. This overrides the wallpaper setting above when in reader mode."] =
        "Po włączeniu pokazuje bieżącą stronę z losowo zamazanymi słowami podczas czytania książki. Zastępuje ustawienie tapety powyżej w trybie czytania.",

    -- === 2-filemanager-titlebar.lua ===
    ["Title bar"]                                          = "Pasek tytułu",
    ["Configure title bar"]                                = "Konfiguruj pasek tytułu",
    ["Arrange title bar items"]                            = "Ułóż elementy paska tytułu",
    ["Wifi"]                                               = "Wi-Fi",
    ["Memory"]                                             = "Pamięć",
    ["Storage"]                                            = "Miejsce",
    ["Clock"]                                              = "Zegar",
    ["Battery"]                                            = "Bateria",
    ["Brightness level"]                                   = "Poziom jasności",
    ["Warmth level"]                                       = "Poziom ciepła",
    ["Up time"]                                            = "Czas działania",
    ["Time spent awake"]                                   = "Czas aktywności",
    ["Time in suspend"]                                    = "Czas uśpienia",
    ["Custom text"]                                        = "Własny tekst",
    ["Custom text (long-press to edit): '%1'"]             = "Własny tekst (przytrzymaj, aby edytować): '%1'",
    ["RAM used, MiB"]                                      = "Zajęta pamięć RAM, MiB",
    ["Free storage, requires SystemStat plugin"]           = "Wolne miejsce, wymaga wtyczki SystemStat",
    ["Enter a custom text"]                                = "Wpisz własny tekst",
    ["Enter a custom separator"]                           = "Wpisz własny separator",
    ["Dot"]                                                = "Kropka",
    ["Bullet"]                                             = "Punktor",
    ["En dash"]                                            = "Półpauza",
    ["Em dash"]                                            = "Pauza",
    ["Vertical bar"]                                       = "Kreska pionowa",
    ["No separator"]                                       = "Bez separatora",
    ["Custom separator"]                                   = "Własny separator",
    ["Custom separator (long-press to edit)"]              = "Własny separator (przytrzymaj, aby edytować)",
    ["Number of spaces around separator"]                  = "Liczba spacji wokół separatora",
    ["Number of spaces around separator: %1"]              = "Liczba spacji wokół separatora: %1",
    ["Item separator: %1"]                                 = "Separator elementów: %1",
    ["Custom text: '%1'"]                                  = "Własny tekst: '%1'",
    ["Auto refresh clock"]                                 = "Automatyczne odświeżanie zegara",
    ["Show file browser path"]                             = "Pokaż ścieżkę przeglądarki plików",
    ["Show wifi status even when disabled"]                = "Pokaż status Wi-Fi nawet gdy wyłączone",
    ["Show frontlight when off"]                           = "Pokaż podświetlenie gdy wyłączone",
    ["Bold font"]                                          = "Pogrubiona czcionka",
    ["Font size"]                                          = "Rozmiar czcionki",
    ["Font size (0 = default): %1"]                        = "Rozmiar czcionki (0 = domyślny): %1",
    ["Title bar font size (0 = default)"]                  = "Rozmiar czcionki paska tytułu (0 = domyślny)",
    ["%1Off"]                                              = "%1Wył.",

    -- === 2-reading-insights-popup.lua ===
    ["Reading statistics: reading insights"]       = "Statystyki czytania: analizy",
    ["Reload streaks?"]                            = "Przeładować serie?",
    ["Reload"]                                     = "Przeładuj",
    ["Reload all insights?"]                       = "Przeładować wszystkie analizy?",
    ["No books read"]                              = "Brak przeczytanych książek",
    ["No books read in %1"]                        = "Brak przeczytanych książek w %1",
    ["Unknown"]                                    = "Nieznane",

    -- === hardcoverapp.koplugin / _meta.lua ===
    ["Hardcover"]                                       = "Hardcover",
    ["Synchronize reading progress to Hardcover.app"]   = "Synchronizuj postęp czytania z Hardcover.app",

    -- === hardcoverapp.koplugin / main.lua ===
    ["Hardcover: Link book"]                            = "Hardcover: Połącz książkę",
    ["Hardcover: Track progress"]                       = "Hardcover: Śledź postęp",
    ["Hardcover: Stop tracking progress"]               = "Hardcover: Zatrzymaj śledzenie postępu",
    ["Hardcover: Update progress"]                      = "Hardcover: Aktualizuj postęp",
    ["Hardcover: Suggest a book"]                       = "Hardcover: Zaproponuj książkę",
    ["Progress tracking enabled"]                       = "Śledzenie postępu włączone",
    ["Progress tracking disabled"]                      = "Śledzenie postępu wyłączone",
    ["Progress updated"]                                = "Postęp zaktualizowany",
    ["Hardcover status saved"]                          = "Status Hardcover zapisany",
    ["Failed to fetch book information from Hardcover"] = "Nie udało się pobrać informacji o książce z Hardcover",
    ["Hardcover quote"]                                 = "Cytat Hardcover",
    -- Uwaga: _("Linked to: " .. book.title) to błąd w pluginie —
    -- dynamiczny string niemożliwy do przetłumaczenia przez gettext.

    -- === hardcoverapp.koplugin / hardcover/lib/hardcover.lua ===
    ["Error fetching to-read list"]                     = "Błąd pobierania listy do przeczytania",

    -- === hardcoverapp.koplugin / hardcover/lib/ui/hardcover_menu.lua ===
    ["Link book"]                                       = "Połącz książkę",
    ["Automatically track progress"]                    = "Automatycznie śledź postęp",
    ["Update status"]                                   = "Aktualizuj status",
    ["Suggest a book"]                                  = "Zaproponuj książkę",
    ["Settings"]                                        = "Ustawienia",
    ["About"]                                           = "O wtyczce",
    ["Set page"]                                        = "Ustaw stronę",
    ["Set current page"]                                = "Ustaw bieżącą stronę",
    ["Add a note"]                                      = "Dodaj notatkę",
    ["Save"]                                            = "Zapisz",
    ["Set Rating"]                                      = "Ustaw ocenę",
    ["Set status visibility"]                           = "Ustaw widoczność statusu",
    ["Set track frequency"]                             = "Ustaw częstotliwość śledzenia",
    ["Set track progress"]                              = "Ustaw postęp śledzenia",

    -- === hardcoverapp.koplugin / hardcover/lib/ui/journal_dialog.lua ===
    ["Note"]                                            = "Notatka",
    ["Quote"]                                           = "Cytat",
    ["Public"]                                          = "Publiczny",
    ["Follows"]                                         = "Obserwujący",
    ["Private"]                                         = "Prywatny",
    ["Tags (comma separated)"]                          = "Tagi (oddzielone przecinkami)",
    ["Hidden tags (comma separated)"]                   = "Ukryte tagi (oddzielone przecinkami)",

    -- === hardcoverapp.koplugin / hardcover/lib/ui/search_dialog.lua ===
    ["Cancel"]                                          = "Anuluj",
    ["Search"]                                          = "Szukaj",

    -- === hardcoverapp.koplugin / hardcover/vendor/covermenu.lua ===
    ["Unignore cover"]                                  = "Przestań ignorować okładkę",
    ["Ignore cover"]                                    = "Ignoruj okładkę",
    ["Unignore metadata"]                               = "Przestań ignorować metadane",
    ["Ignore metadata"]                                 = "Ignoruj metadane",
    ["Refresh cached book information"]                 = "Odśwież zapisane informacje o książce",
    ["Extract and cache book information"]              = "Pobierz i zapisz informacje o książce",

    -- === hardcoverapp.koplugin / hardcover/vendor/listmenu.lua ===
    ["Finished"]                                        = "Przeczytana",
    ["On hold"]                                         = "Wstrzymana",
    ["(deleted)"]                                       = "(usunięta)",

    -- === koinsight ===
    ["KoInsight"]                                       = "KoInsight",
    ["Synchronize data"]                                = "Synchronizuj dane",
    ["KoInsight server URL is not configured."]         = "Adres serwera KoInsight nie jest skonfigurowany.",
    ["KoInsight sync finished."]                        = "Synchronizacja KoInsight zakończona.",
    ["KoInsight sync failed."]                          = "Synchronizacja KoInsight nie powiodła się.",
    ["Sync on suspend"]                                 = "Synchronizuj przy uśpieniu",
    ["Aggressive sync on suspend (auto Wi-Fi)"]         = "Agresywna synchronizacja przy uśpieniu (auto Wi-Fi)",
    ["Set suspend connect timeout…"]                    = "Ustaw limit czasu połączenia przy uśpieniu…",
    ["Set server URL"]                                  = "Ustaw adres serwera",
    ["About KoInsight"]                                 = "O KoInsight",
    ["KoInsight: Sync stats"]                           = "KoInsight: Synchronizuj statystyki",

    -- === syncthing.koplugin ===
    ["Failed to start Syncthing."]                     = "Nie udało się uruchomić Syncthing.",
    ["Could not retrieve network info."]               = "Nie można pobrać informacji o sieci.",
    ["Syncthing stopped."]                             = "Syncthing zatrzymany.",
    ["Choose Syncthing port"]                          = "Wybierz port Syncthing",
    ["Syncthing error (%1)"]                           = "Błąd Syncthing (%1)",
    ["Syncthing is not running"]                       = "Syncthing nie jest uruchomiony",
    ["Folders"]                                        = "Foldery",
    ["up to date"]                                     = "aktualny",
    ["Remote Devices"]                                 = "Zdalne urządzenia",
    ["Connected"]                                      = "Połączono",
    ["Last seen %1"]                                   = "Ostatnio widziany %1",
    ["Pending Devices"]                                = "Oczekujące urządzenia",
    ["No Pending Devices"]                             = "Brak oczekujących urządzeń",
    ["Add Device\n%1?"]                                = "Dodać urządzenie\n%1?",
    ["Pending Folders"]                                = "Oczekujące foldery",
    ["No Pending Folders"]                             = "Brak oczekujących folderów",
    ["Add Folder %1?"]                                 = "Dodać folder %1?",
    ["Syncthing"]                                      = "Syncthing",
    ["Syncthing Port: %1"]                             = "Port Syncthing: %1",
    ["Syncthing Web GUI"]                              = "Interfejs webowy Syncthing",
    ["Connect to port %1 for web GUI\nYou must set a password first! Default username: syncthing\n\n%2"] = "Połącz z portem %1 aby otworzyć interfejs webowy\nNajpierw ustaw hasło! Domyślna nazwa użytkownika: syncthing\n\n%2",
    ["Set GUI Password"]                               = "Ustaw hasło GUI",
    ["Set"]                                            = "Ustaw",
    ["Device ID: %1"]                                  = "ID urządzenia: %1",
    ["Show QR Code"]                                   = "Pokaż kod QR",
    ["Status"]                                         = "Status",
    ["Pending"]                                        = "Oczekujące",
    ["Start Syncthing with KOReader"]                  = "Uruchamiaj Syncthing razem z KOReaderem",
    ["Toggle Syncthing"]                               = "Przełącz Syncthing",
    ["N/A"]                                            = "Brak",
    ["Yes"]                                            = "Tak",
    ["No"]                                             = "Nie",
    ["Syncthing started.\n\nSyncthing port: %1\n%2"]  = "Syncthing uruchomiony.\n\nPort Syncthing: %1\n%2",
    ["Save"]                                           = "Zapisz",
    ["Add"]                                            = "Dodaj",

-- ============================================  END  ============================================= --

}

-- ============================================================
-- Brazilian Portuguese (pt_BR)
-- Generic labels (Cancel, Add, Remove, Set, Clear, History,
-- Statistics…) already come from KOReader's own pt_BR .po.
-- ============================================================
local pt_BR = {

    -- === 2-incognito.lua / incognito.koplugin ===
    ["Open Incognito"]                             = "Abrir em modo anônimo",
    ["Incognito"]                                  = "Anônimo",
    ["Incognito: document reload suppressed"]      = "Anônimo: recarregamento do documento bloqueado",
    ["Opens books in incognito mode — no reading history, no progress saved, no document settings written to disk, no reading statistics recorded."] = "Abre livros em modo anônimo — sem histórico de leitura, sem progresso salvo, sem configurações do documento gravadas no disco e sem registro de estatísticas de leitura.",

    -- === 2-exclude-folders.lua ===
    ["Excluded from History"]                      = "Excluídos do histórico",
    ["Excluded from Statistics"]                   = "Excluídos das estatísticas",
    ["Exclude from History & Statistics"]          = "Excluir do histórico e das estatísticas",
    ["Exclude this book…"]                         = "Excluir este livro…",
    ["Exclude folder"]                             = "Excluir pasta",
    ["＋ Add folder path…"]                        = "＋ Adicionar caminho da pasta…",
    ["Remove from exclusion list?"]                = "Remover da lista de exclusão?",
    ["(nothing excluded yet)"]                     = "(nada excluído ainda)",
    ["Already in the list."]                       = "Já está na lista.",
    ["Any path fragment will match — e.g. 'Comics' excludes all folders and files containing that name."] = "Qualquer trecho do caminho corresponde — por exemplo, 'Quadrinhos' exclui todas as pastas e arquivos que contenham esse nome.",
    ["/path/to/folder"]                            = "/caminho/para/pasta",
    ["file"]                                       = "arquivo",
    ["folder"]                                     = "pasta",
    ["✓ Ignored in History"]                       = "✓ Ignorado no histórico",
    ["Ignore in History"]                          = "Ignorar no histórico",
    ["✓ Ignored in Statistics"]                    = "✓ Ignorado nas estatísticas",
    ["Ignore in Statistics"]                       = "Ignorar nas estatísticas",
    [" added to exclusion list. Existing entries will be removed on next History open."] = " agora está na lista de exclusão. Os itens existentes serão removidos na próxima abertura do histórico.",
    ["Change will take effect after reopening the book."] = "A alteração terá efeito após reabrir o livro.",

    -- === 2-physical-page-count.lua ===
    ["Match printed page numbers"]                 = "Igualar números de página impressos",
    ["Match printed page numbers…"]                = "Igualar números de página impressos…",
    ["Enter the number of pages in the physical book.\nKOReader will calculate characters per page automatically."] = "Digite o número de páginas do livro físico.\nO KOReader calculará os caracteres por página automaticamente.",
    ["Calculating page numbers…\nThis may take a moment, please wait."] = "Calculando números de página…\nIsso pode demorar um pouco, aguarde.",

    -- === 2-hide-status-bar.lua ===
    ["Hide status bar"]                            = "Ocultar barra de status",
    ["Show status bar"]                            = "Mostrar barra de status",
    ["Toggle status bar visibility"]               = "Alternar visibilidade da barra de status",
    ["Hide status bar in night mode"]              = "Ocultar barra de status no modo noturno",
}


-- ============================================================
-- Russian (ru)
-- Generic labels (Cancel, Add, Remove, Set, Clear, History,
-- Statistics…) already come from KOReader's own ru .po.
-- ============================================================
local ru = {

    -- === 2-incognito.lua / incognito.koplugin ===
    ["Open Incognito"]                             = "Открыть в режиме инкогнито",
    ["Incognito"]                                  = "Инкогнито",
    ["Incognito: document reload suppressed"]      = "Инкогнито: перезагрузка документа отключена",
    ["Opens books in incognito mode — no reading history, no progress saved, no document settings written to disk, no reading statistics recorded."] = "Открывает книги в режиме инкогнито — без сохранения истории чтения, прогресса, настроек документов на диске и статистики чтения.",

    -- === 2-exclude-folders.lua ===
    ["Excluded from History"]                      = "Исключено из истории",
    ["Excluded from Statistics"]                   = "Исключено из статистики",
    ["Exclude from History & Statistics"]          = "Исключить из истории и статистики",
    ["Exclude this book…"]                         = "Исключить эту книгу…",
    ["Exclude folder"]                             = "Исключить папку",
    ["＋ Add folder path…"]                        = "＋ Добавить путь к папке…",
    ["Remove from exclusion list?"]                = "Убрать из списка исключений?",
    ["(nothing excluded yet)"]                     = "(пока ничего не исключено)",
    ["Already in the list."]                       = "Уже есть в списке.",
    ["Any path fragment will match — e.g. 'Comics' excludes all folders and files containing that name."] = "Достаточно указать часть пути — например, 'Comics' исключит все папки и файлы, содержащие это название.",
    ["/path/to/folder"]                            = "/путь/к/папке",
    ["file"]                                       = "файл",
    ["folder"]                                     = "папка",
    ["✓ Ignored in History"]                       = "✓ Не учитывается в истории",
    ["Ignore in History"]                          = "Не учитывать в истории",
    ["✓ Ignored in Statistics"]                    = "✓ Не учитывается в статистике",
    ["Ignore in Statistics"]                       = "Не учитывать в статистике",
    [" added to exclusion list. Existing entries will be removed on next History open."] = " добавлено в список исключений. Существующие записи будут удалены при следующем открытии истории.",
    ["Change will take effect after reopening the book."] = "Изменение вступит в силу после повторного открытия книги.",

    -- === 2-physical-page-count.lua ===
    ["Match printed page numbers"]                 = "Сопоставить с номерами страниц в печатной книге",
    ["Match printed page numbers…"]                = "Сопоставить с номерами страниц в печатной книге…",
    ["Enter the number of pages in the physical book.\nKOReader will calculate characters per page automatically."] = "Введите количество страниц в печатной книге.\nKOReader автоматически рассчитает количество символов на страницу.",
    ["Calculating page numbers…\nThis may take a moment, please wait."] = "Вычисление номеров страниц…\nЭто может занять некоторое время. Пожалуйста, подождите.",

    -- === 2-hide-status-bar.lua ===
    ["Hide status bar"]                            = "Скрыть строку состояния",
    ["Show status bar"]                            = "Показать строку состояния",
    ["Toggle status bar visibility"]               = "Переключить видимость строки состояния",
    ["Hide status bar in night mode"]              = "Скрывать строку состояния в ночном режиме",
}


local catalogs = {
    pl    = pl,
    pt_BR = pt_BR,
    ru    = ru, 
}

local function inject()
    for msgid, msgstr in pairs(catalogs[LANGUAGE] or {}) do
        if not GetText.translation[msgid] then
            GetText.translation[msgid] = { [0] = msgstr } -- skips strings already translated by official .mo files
        end
    end
end

local orig = GetText.changeLang
GetText.changeLang = function(lang, ...)
    local result = orig(lang, ...)
    if lang and lang:sub(1, #LANGUAGE) == LANGUAGE then
        inject()
    end
    return result
end
