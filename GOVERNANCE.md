# Governance

MyOffice is a community project that is easy to join and easy to grow. This page explains who decides what, so contributors know what to expect.

## Roles

| Role | Who | What they do |
|---|---|---|
| **Maintainer** | [@arshc0der](https://github.com/arshc0der) (project founder) | Sets direction, merges pull requests, publishes releases, enforces the [Code of Conduct](CODE_OF_CONDUCT.md) |
| **Reviewer** | Contributors invited by a maintainer | Review pull requests in an area they know; their approval carries weight |
| **Contributor** | Anyone | Opens issues, pull requests, discussions; improves docs and tests |

## Becoming a reviewer or maintainer

Roles are earned through sustained, helpful work: good pull requests, careful reviews and constructive discussion. A maintainer can invite a contributor after a track record of roughly **five merged pull requests** or equivalent help. Areas can have their own reviewers (for example MyExcel formulas, or the installer). They are listed in [.github/CODEOWNERS](.github/CODEOWNERS).

## How decisions are made

1. **Small changes** (bug fixes, docs, small features): a maintainer or reviewer approves the pull request.
2. **Larger changes** (new modules, file-format changes, dependencies, anything that changes how users work): open an issue or discussion first. Aim for rough consensus; if there is none, the maintainer decides and explains why.
3. **Breaking changes** and anything that touches the [data-safety rules](CONTRIBUTING.md#data-safety-rules-important-for-an-office-suite) need extra care and a note in the [changelog](CHANGELOG.md).

## Principles

- **Data safety first.** A user's document is never put at risk for a feature.
- **Small and readable beats clever.** Code must be understandable by a newcomer.
- **Native and lightweight.** New dependencies need a strong reason.
- **Kind and constructive.** Disagree with ideas, never with people.

## Releases

Versions follow [Semantic Versioning](https://semver.org). The release process is described in [docs/RELEASING.md](docs/RELEASING.md).

## Changing this document

Open a pull request. Governance changes stay open for at least 7 days so everyone can comment.
