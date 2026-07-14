<h1 align="center">Gabriel Silva — Resume</h1>

<p align="center">
  Resume as code: plain-text source of truth → <a href="https://github.com/rendercv/rendercv">RenderCV</a> YAML → typeset PDF,<br>
  built, versioned and shipped entirely by CI.
</p>

<p align="center">
  <a href="../../releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/souzagab/resume?color=0969da"></a>
  <a href="../../actions/workflows/release.yml"><img alt="Release" src="https://github.com/souzagab/resume/actions/workflows/release.yml/badge.svg"></a>
  <a href="https://www.conventionalcommits.org"><img alt="Conventional Commits" src="https://img.shields.io/badge/Conventional%20Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white"></a>
</p>

<p align="center">
  <a href="https://souzagab.github.io/resume/"><b>📄 View the latest PDF</b></a>
  &nbsp;·&nbsp;
  <a href="../../releases/latest/download/Gabriel-Silva-Resume.pdf">Download from releases</a>
</p>

---

## How it works

```mermaid
flowchart LR
    S["sources/<br/><i>private career notes</i>"] -- "curate,<br/>never invent" --> Y["resume.yaml"]
    Y -- "rendercv render" --> P["Gabriel-Silva-Resume.pdf"]
    P --> R["GitHub Release<br/><i>semver tag</i>"]
    P --> G["GitHub Pages"]
```

| Path | Role | Tracked |
|---|---|---|
| `sources/` | Raw career notes — the single source of truth | private, gitignored |
| `resume.yaml` | The resume itself; only content backed by the source | ✅ |
| `output/` | Rendered artifacts (PDF, Typst, Markdown) | generated, gitignored |

## Pipeline

**Pull request**
- `render` — the resume must build; the PDF is attached as an artifact for preview
- `lint-pr-title` — the PR title must follow Conventional Commits (squash merges make it the commit subject on `main`)

**Merge to `main`**
- The next [semantic version](https://semver.org) is computed from the commit messages since the last tag
- A release is published with the PDF attached, and [GitHub Pages](https://souzagab.github.io/resume/) is redeployed

| Commit / PR title | Version bump |
|---|---|
| `feat!:` or `BREAKING CHANGE:` | major |
| `feat:` | minor |
| `fix:`, `docs:`, `ci:`, `chore:`, … | patch |

## Working locally

Requires [uv](https://docs.astral.sh/uv/) and `make`.

```bash
make setup   # once per clone: install pinned deps + enable git hooks
make render  # render the resume to output/
make watch   # re-render on save
```

## Layout

```
.
├── resume.yaml          # the resume (RenderCV)
├── sources/             # private career notes (gitignored)
├── output/              # rendered artifacts (gitignored)
├── pyproject.toml       # pinned toolchain (rendercv), locked by uv.lock
├── Makefile             # setup · render · watch
├── .githooks/           # commit-msg hook: Conventional Commits
└── .github/
    ├── workflows/       # ci.yml (PR checks) · release.yml (version + release + Pages)
    └── pages/           # Pages entry point (redirects to the PDF)
```

<p align="center"><sub>Typeset with <a href="https://github.com/rendercv/rendercv">RenderCV</a> + <a href="https://typst.app">Typst</a>.</sub></p>
