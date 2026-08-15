SHELL := /bin/bash
.DEFAULT_GOAL := help

# The standalone installer currently places the Codex launcher here.
export PATH := $(HOME)/.local/bin:$(PATH)

.PHONY: help setup install login check run audit

help:
	@printf '%s\n' \
	  'make setup    Install or update Codex, sign in if needed, and verify setup' \
	  'make install  Install or update Codex with the official standalone installer' \
	  'make login    Start the ChatGPT browser login only when not authenticated' \
	  'make check    Verify tools, repository files, Codex version, and login state' \
	  'make run      Start Codex from this repository' \
	  'make audit    Scan the repository before publication'

setup: install login check

install:
	@./scripts/install-codex.sh

login:
	@if codex login status >/dev/null 2>&1; then \
	  codex login status; \
	else \
	  codex login; \
	fi

check:
	@./scripts/preflight.sh

run:
	@codex

audit:
	@./scripts/audit-public-repo.sh
