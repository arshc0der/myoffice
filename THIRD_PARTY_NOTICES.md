# Third-party notices

MyOffice itself is released under the [MIT License](LICENSE). It depends on the software below.

## Qt

| | |
|---|---|
| Project | Qt 6 (modules: Core, Gui, Widgets, Concurrent, Svg) |
| Website | https://www.qt.io |
| License | GNU Lesser General Public License v3.0 (LGPL-3.0) |
| How it is used | Linked **dynamically**. Pre-built releases ship the Qt libraries as separate `.dll` / `.so` files. |

Qt is a trademark of The Qt Company Ltd.

### What the LGPL means for you

- You may use, modify and redistribute MyOffice under the MIT License.
- The Qt libraries stay under the LGPL-3.0. If you redistribute them with your build, include the LGPL-3.0 text and a notice that the application uses Qt.
- Because Qt is linked dynamically, you can replace the Qt libraries with your own build of the same Qt version.
- MyOffice reads and writes DOCX, XLSX and PPTX through Qt's **private** zip classes (`QZipReader` / `QZipWriter`), so build and run MyOffice against the **same Qt version**. See [docs/BUILDING.md](docs/BUILDING.md).
- Qt's source code and licence texts are available from https://www.qt.io/download-open-source and https://doc.qt.io/qt-6/lgpl.html.

## Icons and artwork

The SVG icons in `resources/icons/`, the logo and the installer artwork are part of this repository and are covered by the project licence, unless a file says otherwise. If you add an icon from another project, list its name, source and licence here.

## Tools used to build and ship MyOffice

| Tool | Licence | Used for |
|---|---|---|
| [NSIS](https://nsis.sourceforge.io) | zlib/libpng-style | Building the Windows installer |
| [GitHub Actions](https://github.com/features/actions) | n/a | Building and releasing |

Nothing from these tools is included in the MyOffice source code.

---

*Maintainers: update this file whenever you add or remove a dependency.*
