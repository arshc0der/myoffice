# Changelog

All notable changes to **MyOffice** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/) (while the major version is `0`, minor releases may contain breaking changes).

Repository: <https://github.com/arshc0der/myoffice>

## [Unreleased]

### Planned
- Save charts, merged cells and conditional-format rules in XLSX.
- Headers, footers and page numbers in MyWord; images in DOCX.
- Presenter view and tables in MyPowerPoint.
- Automated tests (QtTest) and continuous integration.

See [docs/ROADMAP.md](docs/ROADMAP.md) for the full list.

---

## [0.7.0]

### Added
- **MyWord**
  - **Custom margins…** dialog (top, bottom, left, right in cm) in *Layout → Margins*, with validation so at least 3 cm of text area remains.
  - Custom right-click menu: clipboard, formatting toggles, links, table tools, insert submenu, web search for the selection, find and replace, select all.
  - Writing aids not found in Microsoft Word: **typewriter mode** (caret line stays centred), **focus mode** (`F11` hides tabs, ribbon and status bar), **word goal** with live progress and reading time in the status bar, and **copy as Markdown**.
  - Paragraph shading and table-cell shading (multi-cell selections supported) in *Layout → Shading*.
  - Symbol picker (28 common symbols) in *Insert → Text*.
- **MyExcel** — custom right-click menu for cells (clipboard, insert/delete, sort, merge, AutoFit, create chart, statistics, find and replace).
- **MyPowerPoint** — custom right-click menus for slide objects (clipboard, duplicate, delete, arrange, align) and for slide thumbnails (new, duplicate, delete, move, start show).
- **All apps** — modern, rounded, theme-aware drop-down and context menus (`MenuStyle`).

### Fixed
- **MyWord:** page margins now apply correctly on all four sides. Margins are applied as viewport margins on the editor, and the document's built-in 4 px margin is set to 0 (in the editor and in PDF export), so the editor, ruler and exported PDF agree.

---

## [0.6.0]

### Added
- **All apps** — "Tell me what you want to do…" command search in the ribbon corner (`Alt+Q`) that finds and runs any ribbon command.
- **MyWord** — superscript, subscript, change case (UPPERCASE / lowercase / Capitalize), Format Painter, paste as plain text, insert date/time and horizontal line.
- **MyExcel**
  - New functions: `COUNTIF`, `SUMIF`, `AVERAGEIF`, `VLOOKUP`, `MEDIAN`, `STDEV`, `PRODUCT`, `IFERROR`, `ISNUMBER`, `ROUNDUP`, `ROUNDDOWN`, `PI` (with a new *Lookup* category in the Formulas tab).
  - New **Format** tab: conditional formatting (greater than, less than, equal to, text contains; four colour styles), merge/unmerge cells, AutoFit column width, column width and row height.
- **MyPowerPoint** — triangle, diamond, arrow and star shapes (also in PPTX); slide-show black screen (`B`), white screen (`W`) and laser pointer (`L`).

### Notes
- Merged cells and conditional-format rules are not saved in XLSX yet and are not undoable.

---

## [0.5.0]

### Added
- **MyExcel**
  - **Charts:** column, line, area, pie and donut with the Office colour palette, hover tooltips, live updates and PNG export.
  - **Selection statistics** (average, count, sum) in the status bar and a **Statistics** dialog (mean, median, min, max, range, sample standard deviation, variance, histogram).
- **MyWord** — *Document Statistics*: reading time, Flesch readability score with a plain-language level, sentence count, average word length and the most used words.
- **Launcher** — Office-style start screen: navigation rail (Home, Open, Settings, About), flat "blank document / workbook / presentation" tiles and a *Recent* list with a *Date modified* column.
- `IconButton` checked state.

### Changed
- Title bar and status bar use a flat app colour.
- Chart colours follow the Office default palette; columns are flat.

### Fixed
- Ribbon icons not showing: the icon name is now stored in the action property `iconName` (the built-in `icon` property is a `QIcon` and discarded the string).
- Icon resource path: `resources.qrc` lists `icons/<name>.svg` under prefix `/` and the loader reads `:/icons/<name>.svg` (with a fallback to the older path and a clear warning for a missing icon).

---

## [0.4.0]

### Added
- **MyPowerPoint** — slide thumbnails (drag to reorder), canvas with move / resize / rotate and nudge, text boxes, rectangles, rounded rectangles, ellipses, lines and pictures, speaker notes, slide backgrounds and themes, 7 slide transitions, 9 object animations with click/with-previous/after-previous triggers and an animation pane, full-screen slide show (`F5`, `Shift+F5`), undo/redo, PPTX import/export, PDF and PNG export.
- **About**, **Settings** and **Keyboard shortcuts** dialogs (`F1`); link to the GitHub repository.
- **MyWord** — horizontal ruler with margin shading and a *Ruler* toggle.
- 16 new SVG icons (126 in total).

### Changed
- MyPowerPoint card on the launcher now opens a real workspace; `.pptx` files open from the launcher, drag-and-drop and the command line.

---

## [0.3.0]

### Added
- **MyWord** — rich text editing, tables, pictures, links, find and replace bar, page setup, zoom, word count, DOCX / HTML / Markdown / TXT open and save, PDF / ODT export, autosave with crash recovery.
- **MyExcel** — sparse spreadsheet grid, formula bar and name box, multiple sheets, formula engine (`SUM`, `AVERAGE`, `IF`, `CONCAT`, …) with ranges, recalculation and cycle detection, undo/redo, fill, sort, insert/delete rows and columns, cell formatting, XLSX / CSV open and save, PDF export.
- Microsoft-style ribbon, browser-style document tabs with unsaved-change indicator, per-app colour themes, **open any file in view mode** (with an *Enable editing* banner), toast notifications and unsaved-changes prompts.
- SVG icon set (110 icons).

---

## [0.1.0]

### Added
- Application shell: frameless window with custom title bar, launcher with three app cards, light / dark / system themes, smooth hover animations.
- Core services: application navigation, shared file manager (recent files, validation), autosave manager, theme manager with reduced-motion support.
- qmake build configuration.