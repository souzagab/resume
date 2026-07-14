# resume

Resume as code: plain-text source of truth → [RenderCV](https://github.com/rendercv/rendercv) YAML → typeset PDF (Typst), built, versioned and released by CI.

**📄 Latest PDF: [souzagab.github.io/resume](https://souzagab.github.io/resume/)** — or grab it from the [latest release](../../releases/latest/download/Gabriel-Silva-Resume.pdf).

```
sources/           resume.yaml          output/
(raw career        (structured resume,  (PDF — selectable text,
 notes, private)   curated content)      ATS-friendly)
```

- **`sources/`** — raw career notes, the single source of truth. Private, gitignored.
- **`resume.yaml`** — the resume itself. Only content backed by the source; nothing invented.
- **`output/`** — rendered artifacts (PDF, Typst, Markdown). Generated, gitignored.

## Usage

```bash
git config core.hooksPath .githooks  # once per clone: Conventional Commits hook
rendercv render resume.yaml          # render to output/
rendercv render resume.yaml --watch  # re-render on save
```

## Pipeline

- **Pull requests** — CI renders the resume as a required check; the PDF is attached as a build artifact for preview.
- **Merge to `main`** — CI computes the next [semantic version](https://semver.org) from [Conventional Commits](https://www.conventionalcommits.org) (breaking change → major, `feat` → minor, anything else → patch), publishes a release with the PDF attached, and deploys it to [GitHub Pages](https://souzagab.github.io/resume/).
