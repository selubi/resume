# selubi/resume

Source code for my ~~slightly overengineered~~ resume with production software-grade devops treatment.

The live resume, built and deployed from this repo:

- English - <https://resume.selubi.tech/en>
- 日本語 - <https://resume.selubi.tech/ja>

## Features

- **Resume-as-code** written in [Typst](https://typst.app/). Based on the [`basic-resume` template](https://typst.app/universe/package/basic-resume) but heavily modified.
- **Bilingual and localized.** The English and Japanese resumes make the same claims, but each is written for its own readers, not translated line by line. Even the typography follows each language's conventions.
- **Accessible PDFs** built to the PDF/UA-1 standard, so screen readers and parsers get properly tagged structure.
- **Traceable PDFs.** Every deployed PDF has the commit it was built from in its footer, so any copy can be traced back to its exact source.
- **Reproducible development environment** with [devenv](https://devenv.sh/) and [Nix](https://nixos.org/). Tools and even fonts are pinned. Wrangler comes from Nix too, so there's no `package.json` or `node_modules`. Local and CI use the exact same environment, no more "works on my machine".
- **A proper [`Makefile`](./Makefile) build system.** Incremental, parallel and fast. A clean build of both resumes takes ~1 second. Linting is part of the build, and any warning or lint error fails it.
- **ATS-like check.** Built PDFs are extracted to text with [`pdftotext`](https://poppler.freedesktop.org/), and [`harper`](https://github.com/Automattic/harper) grammar-lints that extracted text, not the source.
- **Thin, fast CI.** Workflows only set up the environment and run `make`, so CI runs exactly what you run locally. Every PR is built and checked in ~1.5 min, and merges to `main` deploy. No third-party deploy action ever touches the Cloudflare token.
- **Deployed to Cloudflare** with [Workers Static Assets](https://developers.cloudflare.com/workers/static-assets/). Short URLs that always serve the latest version, and downloads save with a proper file name. Blazing fast edge delivery.

## But why?

I'm tired of resume builder sites. You forget which one you used last time, and they all want a subscription. And no, I refuse Word resumes. I want a reproducible resume I can reliably maintain for years, ideally my whole working life.

It is also an unusually good devops showcase. Devops is especially hard to showcase because it is "everything that supports the product". Here, the product is a resume, and everyone knows what a resume is. Everything else (deployment, environment, testing) is devops/platform/infra, whatever you wanna call it.

Everybody claims their resume template is "ATS-friendly". I tried to pin that down and turn it into a check. The resume must extract cleanly to plain text, and that text must pass a grammar lint, or the build fails.

## Development Guide

### Environment Setup

1. (Once per machine) Install [Nix (Determinate Nix is recommended)](https://determinate.systems/install/), [devenv](https://devenv.sh/getting-started/) and [direnv](https://direnv.net/docs/installation.html) (including its [shell hook](https://direnv.net/docs/hook.html)).

2. (Once per clone) The first run downloads the whole toolchain and may take a few minutes.

    ```bash
    direnv allow
    ```

Done. Run `make` to check that the environment works. It should build the project.

Without direnv, run `devenv shell` every session instead of step 2. Everything works except `make watch`, which needs direnv.

### Make Targets

| Command        | What it does                                                                                                        |
| -------------- | ------------------------------------------------------------------------------------------------------------------- |
| `make`         | Compile, lint and package every resume into `dist/`. [`Build`](.github/workflows/build.yaml) CI runs this.          |
| `make watch`   | Rerun `make` on every file change, each time in a freshly loaded environment. Runs until you stop it with `Ctrl+C`. |
| `make clean`   | Delete `out/` and `dist/`.                                                                                          |
| `make rebuild` | `make clean`, then `make`.                                                                                          |
| `make deploy`  | `make`, then deploy `dist/` with wrangler. [`Deploy`](.github/workflows/deploy.yaml) CI runs this.                  |

### Project Layout

- [`src/resumes/`](src/resumes/) - the resume content, one `.typ` file per language.
- [`src/lib/selu-cv.typ`](src/lib/selu-cv.typ) - the template.
- [`src/static/`](src/static/) - redirects and headers for Cloudflare. Copied directly to `dist/` on every build.
- [`.harper-dictionary.txt`](.harper-dictionary.txt) - words the lint should accept, such as names.
- [`AGENTS.md`](AGENTS.md) - conventions for editing this repo, for humans and coding agents. [`CLAUDE.md`](CLAUDE.md) points Claude Code to it.
- `out/` and `dist/` - build output, git-ignored. `out/` holds intermediate files (PDFs, extracted text, lint results), and `dist/` is exactly what gets deployed. `dist/` only updates when the lint passes, so preview the PDFs at `out/resumes/*.pdf` while editing.

## License

Everything in this repository is licensed under [MIT](LICENSE), except the resume content. The files in [`src/resumes/`](src/resumes/) and the PDFs built from them are © Gregorius Bryan, all rights reserved.

Feel free to use the template and build setup for your own resume. Just replace the content with yours. A link back to this repo is appreciated.
