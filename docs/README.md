# MyOffice documentation

Start here if you want to use, understand, build, extend or ship the project.

## I want to…

| Goal | Read |
|---|---|
| Install and use MyOffice | [Project README](../README.md), [SHORTCUTS.md](SHORTCUTS.md), [FAQ.md](FAQ.md) |
| Build from source | [BUILDING.md](BUILDING.md) |
| Understand the code | [ARCHITECTURE.md](ARCHITECTURE.md) (15 minutes), then the area guides below |
| Add or change something | [ADDING_FEATURES.md](ADDING_FEATURES.md) (copy-paste recipes) |
| Write tests | [TESTING.md](TESTING.md) |
| Fix something that is broken | [TROUBLESHOOTING.md](TROUBLESHOOTING.md) |
| Check file compatibility | [FILE_FORMATS.md](FILE_FORMATS.md) |
| Change the Windows installer | [INSTALLER.md](INSTALLER.md) |
| Publish a new version | [RELEASING.md](RELEASING.md) |
| See what is planned | [ROADMAP.md](ROADMAP.md) |

## Reference by area

| Area | Document |
|---|---|
| Core services (navigation, files, autosave, theme, icons, async I/O) | [CORE.md](CORE.md) |
| Shared widgets (ribbon, tabs, buttons, toasts, dialogs) | [UI_FRAMEWORK.md](UI_FRAMEWORK.md) |
| MyWord | [MYWORD.md](MYWORD.md) |
| MyExcel | [MYEXCEL.md](MYEXCEL.md) |
| MyPowerPoint | [MYPOWERPOINT.md](MYPOWERPOINT.md) |

## Project policies (repository root)

[Contributing](../CONTRIBUTING.md) · [Code of Conduct](../CODE_OF_CONDUCT.md) · [Security](../SECURITY.md) · [Support](../SUPPORT.md) · [Governance](../GOVERNANCE.md) · [Changelog](../CHANGELOG.md) · [License](../LICENSE) · [Third-party notices](../THIRD_PARTY_NOTICES.md) · [Citation](../CITATION.cff)

## Conventions used in these documents

- Paths are relative to the repository root.
- `Class::method()` refers to the C++ symbol; the header that declares it sits next to the `.cpp` file.
- "UI thread" means the Qt main thread. Only file *reading* runs on a worker thread (see [CORE.md](CORE.md#fileio)).

## Improving the docs

Documentation is code. If something confused you, fix it and open a pull request. Small corrections are as welcome as new pages. Keep pages short, use examples, and link instead of repeating.
