# AGENTS.md

Conventions for editing this repo, for humans and coding agents alike.
Setup, make targets and the project layout are in the [README](README.md).

## Working loop

- Work inside the devenv environment (direnv or `devenv shell`). Tools and fonts come from there.
- Run `make` after every change. A change is done when it compiles without warnings, Harper finds no lints, and every resume is exactly 2 pages (`pdfinfo out/resumes/*.pdf`).
- Judge layout from the PDF, not the source. Each bullet is a single source line. `pdftotext -layout out/resumes/<lang>.pdf -` shows the line breaks. Avoid a lone word on a bullet's last line, and names split across lines (`GitHub` / `Actions`, `CI/` / `CD`).
- In a git worktree, devenv's `REPO_ROOT` still points at the main checkout. Build with `make REPO_ROOT=$PWD`.

## Lint

Harper lints the text extracted from the PDFs, not the source.

- Correct words it doesn't know go in [`.harper-dictionary.txt`](.harper-dictionary.txt). Keep the first line, and keep the rest sorted case-insensitively (`sort -f`).
- Sentences over 40 words fail. Split them.
- An `@` anywhere after a URL makes Harper stop recognizing that URL. Avoid `@` in body text.

## Structure

- [`src/lib/selu-cv.typ`](src/lib/selu-cv.typ) is the template. It knows nothing about the build or the resumes. Everything reaches it as `resume()` parameters.
- Language-dependent settings live in `lang-settings` in the template.
- [`src/resumes/`](src/resumes/) holds one resume per language. They share one structure and make the same claims, so change them together.

## Writing

- Facts over adjectives. Use numbers where they exist. Claim only what the author did: describe a system the author owned as the system's work, not the author's.
- Localize, don't translate. Each language reads as if written in it first. Wording, idioms and official names may differ, the claims may not.
- Japanese:
  - The summary is in です/ます. Bullets end in nouns (体言止め). Keep sentences short.
  - Prefer natural Japanese over katakana loanwords. Keep established terms such as ベアメタル or プロビジョニング.
  - A bullet's implied subject is the author. When a system does something, name the system (e.g. 同基盤は).
  - Labels use an ASCII colon (`*就労資格:*`).
- Japanese runs closer to the page limit. If it grows, cut elsewhere to stay at 2 pages.

## Commits

- [Conventional Commits](https://www.conventionalcommits.org/): `content:` for resume text, `feat:`/`fix:`/`refactor:` for the template, build and deploy, `docs:` for documentation.
- No AI co-author trailers in commit messages.
