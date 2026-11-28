# Releasing MyOffice

A release is a version tag plus downloadable files on the GitHub **Releases** page. The [release workflow](../.github/workflows/release.yml) builds the Windows installer and a portable zip for you.

## Where things live

| What | Where | Why |
|---|---|---|
| Source code, installer script (`installer/`), docs | The repository | So anyone can read, rebuild and improve them |
| `MYOFFICE_WIN_<version>.exe`, portable `.zip`, `SHA256SUMS.txt` | **Releases** | This is where users download software |
| Built `.exe` and Qt `.dll` files | **Never** commit them | They are large and belong in release assets |

> **Releases, not Packages.** GitHub *Packages* is a registry for libraries (npm, NuGet, Docker, Maven…). End users download desktop software from *Releases*.

## Versioning

[Semantic Versioning](https://semver.org): `MAJOR.MINOR.PATCH`.

- While MyOffice is below 1.0, bump **MINOR** for features and **PATCH** for fixes.
- Tags look like `v0.6.0`. Only `vX.Y.Z` is accepted by the workflow.

## Release checklist

1. **Update the version** in all three places (they must match):
   - `main.cpp`: `setApplicationVersion(QStringLiteral("X.Y.Z"))`
   - `ui/launcher/launcherpage.cpp`: the footer text
   - `CITATION.cff`: `version:` (and the BibTeX block in `README.md`)
2. **Update [CHANGELOG.md](../CHANGELOG.md)** with a new section for the version.
3. **Check the build** locally on at least one platform, and that CI is green on `main`.
4. **Smoke test** the app: open one file of each type, save, reopen, switch themes.
5. **Commit and push** to `main`.
6. **Tag and push the tag:**
   ```bash
   git tag -a v0.6.0 -m "MyOffice 0.6.0"
   git push origin v0.6.0
   ```
7. **Wait for the workflow** (Actions tab → *Release*). It builds the app, bundles Qt, builds the installer, zips the portable version, writes checksums and publishes the release with auto-generated notes.
8. **Edit the release notes** on GitHub: add highlights, known issues and thanks to contributors. Mark it **pre-release** if it is not ready for everyone.
9. **Test the installer** on a clean Windows machine or VM: install, open a file, uninstall, check that shortcuts and file-type icons are gone.

## If the workflow fails

| Symptom | Fix |
|---|---|
| `Tag must look like v1.2.3` | Delete the tag (`git push --delete origin <tag>`), retag as `vX.Y.Z` |
| Qt not found or wrong architecture | Check `QT_VERSION` and the `arch` in the workflow; the arch names depend on the Qt version |
| `private/qzipreader_p.h` missing | The Qt install must include private headers; use an official Qt build |
| NSIS cannot find a file | Check `installer/assets/` and `logo.ico`, see [INSTALLER.md](INSTALLER.md) |
| A job needs a rerun | Actions → the run → **Re-run failed jobs** |

You can also run the workflow by hand: Actions → *Release* → **Run workflow**. A run on a branch builds and uploads the files as a workflow artifact but does not publish a release.

## Building the installer by hand

On Windows with NSIS installed and the app deployed to `dist\MyOffice`:

```bat
windeployqt --release --no-translations dist\MyOffice\MyOffice.exe
makensis /DPRODUCT_VERSION=0.6.0 /DSRC_DIR=..\dist\MyOffice installer\MyOffice.nsi
```

The installer is written to `installer\MYOFFICE_WIN_0.6.0.exe`.

## Later improvements

- Code-sign the installer to remove the SmartScreen warning
- Linux packages (AppImage, Flatpak, DEB/RPM)
- Automatic version bump from a single source of truth
