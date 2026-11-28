# Changelog

## 1.0.2 — 2026-11-28

What changed in this release:

- agent-etiquette synced from its canonical (keeps this repo's own signature color).
- repo-audit synced from its canonical.
- skill-use synced from its canonical.
- likeness-gate synced from its canonical.

What breaks in 1.0.2:

- Nothing breaking.

What a dev should check before updating:

- Read this entry first, then update only if they want the new bits.

## v1.0.1 — 2026-11-28
- Retro-updated the `casting-director` skill to the maker's standard: title, trigger, job, steps, what it is not, what it never does, real cases, the rule in one line, the tag, under 8 KB.
- Breaking changes: nothing breaking.
- What a dev should check: read this entry first, run the verify command after updating; staying on the old version changes nothing.

## v1.0.0 — 2026-11-20
- Initial public release of **Archetype Agent Vault** (7 full-cast suites, 27 specialists, reusable `SKILL.md` modules, and `AGENTS.md` routers).
- Added `scripts/fx.sh` (with `gum` + `tte` auto-detection, zero-dependency ANSI fallback, and `./scripts/fx.sh demo` mode).
- Added one-command installer `scripts/install.sh`.
- Added animated terminal demo `demo/preview.svg` and `demo/demo.tape`.
- Added `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, PR template with IP-safe checklist, and issue templates.
