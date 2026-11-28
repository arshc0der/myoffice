# Security policy

MyOffice opens files that other people create (DOCX, XLSX, PPTX, CSV, HTML, Markdown). A crafted file can be an attack, so we take reports about file parsing seriously.

## Supported versions

Security fixes go into the latest release. Older versions are not patched.

| Version | Supported |
|---|:---:|
| 0.5.x (latest) | ✅ |
| < 0.5 | ❌ |

## Reporting a vulnerability

**Please do not open a public issue for a security problem.**

1. Open the repository's **Security** tab and choose **Report a vulnerability** (GitHub private vulnerability reporting). Direct link: <https://github.com/arshc0der/myoffice/security/advisories/new>
2. Include:
   - the version of MyOffice and your OS (both are in *About*)
   - what happens (crash, hang, memory error, file overwritten, code execution…)
   - **a sample file** or exact steps that trigger it
   - your assessment of the impact, if you have one

You will get a reply within **7 days**. We aim to ship a fix, or tell you why we cannot, within **90 days**, and we will credit you in the release notes unless you prefer to stay anonymous.

## What counts as a security issue

- Crashes, hangs or runaway memory use caused by a crafted file (denial of service)
- Memory-safety bugs (out-of-bounds read or write, use after free)
- Code execution or unexpected file access triggered by opening a document
- Data loss caused by a flaw in saving (for example a non-atomic write)
- Problems in the installer, such as unsafe paths or leftover files after uninstall

## What does not

- Bugs that need an attacker to already control your computer
- Missing features, such as macros or encryption, that MyOffice does not claim to have
- Warnings from antivirus tools about an unsigned installer

## For contributors

The [data-safety rules](CONTRIBUTING.md#data-safety-rules-important-for-an-office-suite) apply to every change:

- write user files with `QSaveFile` (atomic)
- validate size, signature and structure of untrusted input
- bound loops and recursion that depend on file content
- fail with a readable message instead of crashing

Thank you for helping keep MyOffice users safe.
