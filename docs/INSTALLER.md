# Windows installer

The installer is built with [NSIS](https://nsis.sourceforge.io) (3.x) and the Modern UI 2 (MUI2) wizard. Everything lives in [`installer/`](../installer).

```
installer/
├── MyOffice.nsi             the installer script
└── assets/
    ├── setup.bmp            welcome / finish page sidebar   164 × 314, 24-bit BMP
    ├── header.bmp           banner on the inner pages       150 × 57,  24-bit BMP
    └── icons/               one icon per file type: docx, xlsx, pptx, csv, html (.ico)
logo.ico                     (repository root) installer, uninstaller and app icon
LICENSE                      (repository root) shown on the licence page
```

## Build it

1. Build MyOffice in release mode and collect it: `windeployqt --release --no-translations <folder>\MyOffice.exe`.
2. Install NSIS 3.x and make sure `makensis` is on your `PATH`.
3. Run:

```bat
makensis /DPRODUCT_VERSION=0.5.0 /DSRC_DIR=..\dist\MyOffice installer\MyOffice.nsi
```

| Option | Meaning | Default |
|---|---|---|
| `/DPRODUCT_VERSION=` | Version as `a.b.c` | `0.5.0` |
| `/DSRC_DIR=` | Folder with `MyOffice.exe` and the Qt files, relative to `installer/` | `..\dist\MyOffice` |

The output is `installer\MYOFFICE_WIN_<version>.exe`. The GitHub workflow does all of this for you; see [RELEASING.md](RELEASING.md).

## What the installer does

**Pages:** Welcome → Licence → Components → Folder → Install → Finish. The uninstaller has Welcome → Confirm → Progress → Finish.

**Components the user can pick**

| Component | Installs |
|---|---|
| MyOffice (required) | The app, the uninstaller and the *Apps & features* entry |
| Start Menu shortcuts | MyOffice, Website and Uninstall |
| Desktop shortcut | A shortcut on the desktop |
| File types and icons | The five file-type icons and registry entries so DOCX, XLSX, PPTX, CSV and HTML files can show the MyOffice icon and be opened with MyOffice |

**Good behaviour**

- Installs per machine in `Program Files\MyOffice`; the folder name always ends in `MyOffice`, so an uninstall can never wipe a parent folder.
- Offers to remove an older version before installing a newer one.
- Allows only one installer at a time and refuses 32-bit Windows.
- Starts the app as the normal user (not elevated) from the *Launch MyOffice* checkbox.
- The final page has an unchecked box that opens Windows *Default apps*.

## File types, icons and the default app

For each type the installer writes a ProgID such as `MyOffice.docx` with a `DefaultIcon` and an `open` command, and adds it to the extension's `OpenWithProgids`.

Windows 10 and 11 protect the user's default-app choice, so **an installer cannot make itself the default**. What happens instead:

- MyOffice appears in the *Open with* list.
- Once the user picks MyOffice as the default for a type, those files show the MyOffice icon.
- On a PC with no other app for the type, MyOffice becomes the default automatically.

**Uninstall removes** every ProgID, `OpenWithProgids` value and `Applications\MyOffice.exe` entry, the icon files and the whole install folder, then tells Explorer to refresh. Files then show the icon of the next app, or none.

## Customise it

| I want to… | Change |
|---|---|
| Rename the product, publisher, website or exe | The `PRODUCT_*` and `APP_EXE` defines at the top of `MyOffice.nsi` |
| Change the sidebar or banner | Replace `setup.bmp` / `header.bmp`. Keep the sizes and use **24-bit BMP** (no alpha) |
| Change the installer icon | Replace `logo.ico` in the repository root |
| Change the file-type icons | Replace the `.ico` files in `installer/assets/icons/` (keep the names) |
| Add another file type | Add an `!insertmacro RegisterType` line and an `!insertmacro UnregisterType` line, and an icon |
| Add a language | `!insertmacro MUI_LANGUAGE "German"` after the English line |
| Change the wizard text | The `MUI_WELCOMEPAGE_*` and `MUI_FINISHPAGE_*` defines |

Sizes at a glance: sidebar 164 × 314, banner 150 × 57. NSIS does not scale them on high-DPI screens; the installer is marked DPI-aware so text stays sharp.

## Tips

- If `makensis` complains `no files found`, a path is wrong. Paths are relative to the `.nsi` file.
- An old NSIS can fail on `logo.ico` if it contains a 256 × 256 PNG-compressed image. Use NSIS 3.x or a BMP-based `.ico`.
- Test on a clean VM: install, launch, pick MyOffice as default for one type, uninstall, check that nothing is left.

## Ideas for contributors

- Code signing in the release workflow
- A silent-install test in CI (`/S`)
- Per-user install mode (no admin rights)
- A Windows Store (MSIX) package
