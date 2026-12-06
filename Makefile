# Makefile

# Run recipes with bash from PATH, in strict mode (exit on error, unset vars, pipe failures).
SHELL := bash
.SHELLFLAGS := -euo pipefail -c

# Run each recipe in a single shell instead of one shell per line.
.ONESHELL:

# Delete a target if its recipe fails, so partial outputs never look up to date.
.DELETE_ON_ERROR:

# Warn when referencing an undefined variable, like `set -u` for make.
MAKEFLAGS += --warn-undefined-variables

# Disable built-in implicit rules such as %.o: %.c, so only rules defined here apply.
MAKEFLAGS += --no-builtin-rules

# Keep building independent targets after a failure, reporting all errors in one run.
MAKEFLAGS += --keep-going

# Print each target before its recipe, with the reason it's being rebuilt.
MAKEFLAGS += --trace

# Build independent targets in parallel, one job per CPU, with each target's output kept together.
MAKEFLAGS += --jobs=$(shell nproc)
MAKEFLAGS += --output-sync=target

# Tools
GIT ?= git
TYPST ?= typst
PDFTOTEXT ?= pdftotext
WRANGLER ?= wrangler
WATCH_EXEC ?= watchexec
HARPER_CLI ?= harper-cli
DIRENV ?= direnv

# Determine the repo root and exit with an error if it cannot be determined.
ifndef REPO_ROOT
REPO_ROOT := $(shell $(GIT) rev-parse --show-toplevel)
endif

ifeq ($(strip $(REPO_ROOT)),)
$(error REPO_ROOT is empty or undefined and could not be determined with `git rev-parse --show-toplevel`)
endif

# Source reference stamped into the PDF footers: the repository at that revision,
# e.g. https://github.com/selubi/resume/tree/1a2b3c4.
# Keep the full https:// URL: harper skips URLs, but spell-checks a bare sha.
# The shorter "<repo>@<rev>" was tried and broke lint: an "@" anywhere after a URL
# makes harper stop recognizing that URL, so the resume's own links got flagged.

# Repository, from the origin remote.
# https://github.com/selubi/resume.git and git@github.com:selubi/resume.git both become github.com/selubi/resume.
SOURCE_REPO := $(shell $(GIT) -C $(REPO_ROOT) remote get-url origin 2>/dev/null | sed -E 's#^[a-z+]+://##; s#^[^@/]*@##; s#:#/#; s#\.git$$##')

# Revision. CI builds a clean checkout, so its commit identifies the PDF exactly.
# Local builds may include uncommitted changes, so they claim no commit and say "local" instead.
# GitHub Actions always sets CI=true, and devenv shell passes it through:
# https://docs.github.com/en/actions/reference/workflows-and-actions/variables#default-environment-variables
# Only the exact value "true" counts. For a commit-stamped build locally: CI=true make rebuild
CI ?=
SOURCE_REV := $(if $(filter true,$(CI)),$(shell $(GIT) -C $(REPO_ROOT) rev-parse --short HEAD),local)

SOURCE_REF := https://$(SOURCE_REPO)/tree/$(SOURCE_REV)

# Changing devenv.* requires reloading the environment (`direnv reload`, or re-entering `devenv shell`).
# Building before reloading uses the stale toolchain. Run `make rebuild` to recover.
ENV_PREREQS := $(MAKEFILE_LIST) devenv.nix devenv.lock devenv.yaml

.DEFAULT_GOAL := all

SRC_DIR ?= src
BUILD_DIR ?= out
DIST_DIR ?= dist

RESUME_SRCS := $(wildcard $(SRC_DIR)/resumes/*.typ)
RESUME_PDFS := $(RESUME_SRCS:$(SRC_DIR)/%.typ=$(BUILD_DIR)/%.pdf)
RESUME_DEPS := $(RESUME_PDFS:%.pdf=%.d)
RESUME_EXTRACTS := $(RESUME_PDFS:%.pdf=%.txt)
RESUME_LINTS := $(RESUME_PDFS:%.pdf=%.lint)
RESUME_DISTS := $(RESUME_PDFS:$(BUILD_DIR)/resumes/%.pdf=$(DIST_DIR)/%.pdf)

STATIC_SRCS := $(wildcard $(SRC_DIR)/static/*)
STATIC_DISTS := $(STATIC_SRCS:$(SRC_DIR)/static/%=$(DIST_DIR)/%)

# Typst settings
# Fonts are pinned. In this Makefile, Typst only uses fonts from TYPST_FONT_PATHS (system and embedded fonts are ignored).
ifeq ($(strip $(TYPST_FONT_PATHS)),)
$(error TYPST_FONT_PATHS is not set. Run inside devenv or set it explicitly)
endif

TYPST_COMPILE_FLAGS := --root $(REPO_ROOT) --pdf-standard ua-1 --font-path $(TYPST_FONT_PATHS) --ignore-system-fonts --ignore-embedded-fonts --input source=$(SOURCE_REF)

HARPER_DICT ?= $(REPO_ROOT)/.harper-dictionary.txt

# Extra harper-cli flags per resume language (the resume's file name, e.g. ja for ja.typ).
# Every resume needs a line here, even an empty one: --warn-undefined-variables flags a missing one.
HARPER_FLAGS_en :=
# 、 is the correct Japanese comma, but CommaFixes reports it as an English error.
HARPER_FLAGS_ja := --ignore CommaFixes

# ===== HIGH LEVEL TARGETS =====
.PHONY: all
all: compile check package

.PHONY: rebuild
rebuild: clean .WAIT all

.PHONY: clean
clean:
	rm -rf $(BUILD_DIR) $(DIST_DIR)

.PHONY: deploy
deploy: package
	$(WRANGLER) deploy

.PHONY: watch
watch:
	$(WATCH_EXEC) --clear -- $(DIRENV) exec $(REPO_ROOT) $(MAKE) --no-print-directory

# ==== compile
.PHONY: compile
compile: $(RESUME_PDFS)

# Fail compile when there are warnings.
# Workaround until there's a CLI flag to treat warnings as errors. (https://github.com/typst/typst/issues/6787)
$(RESUME_PDFS): $(BUILD_DIR)/%.pdf: $(SRC_DIR)/%.typ $(ENV_PREREQS)
	mkdir -p $(@D)
	$(TYPST) compile $(TYPST_COMPILE_FLAGS) --deps $(BUILD_DIR)/$*.d --deps-format make $< $@ 2>&1 | tee $(BUILD_DIR)/$*.log
	if grep -q '^warning:' $(BUILD_DIR)/$*.log; then echo "error: warnings found while compiling $<, failing." >&2; exit 1; fi

-include $(RESUME_DEPS)

# ==== check
.PHONY: check
check: extract lint

# ==== check:extract
.PHONY: extract
extract: $(RESUME_EXTRACTS)

$(RESUME_EXTRACTS): $(BUILD_DIR)/%.txt: $(BUILD_DIR)/%.pdf $(ENV_PREREQS)
	$(PDFTOTEXT) $< $@

# ==== check:lint
.PHONY: lint
lint: $(RESUME_LINTS)

# A .lint file exists only if linting passed. Its content doesn't matter.
# Its existence and timestamp let make skip re-linting unchanged documents, so it's a real file, not phony.
$(RESUME_LINTS): $(BUILD_DIR)/%.lint: $(BUILD_DIR)/%.txt $(HARPER_DICT) $(ENV_PREREQS)
	$(HARPER_CLI) lint --user-dict-path $(HARPER_DICT) $(HARPER_FLAGS_$(notdir $*)) $< 2>&1 | tee $@

# ==== package
.PHONY: package
package: $(RESUME_DISTS) $(STATIC_DISTS)

# Depending on the .lint stamp means only linted PDFs can ever reach dist/
$(RESUME_DISTS): $(DIST_DIR)/%.pdf: $(BUILD_DIR)/resumes/%.pdf $(BUILD_DIR)/resumes/%.lint
	mkdir -p $(@D)
	cp $< $@

$(STATIC_DISTS): $(DIST_DIR)/%: $(SRC_DIR)/static/%
	mkdir -p $(@D)
	cp $< $@