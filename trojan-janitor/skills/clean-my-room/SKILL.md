---
name: clean-my-room
description: Use for repo hygiene, removing dead code, deleting unused imports and stale files, and running linters or formatters.
---

# Clean My Room

Use when dead code and stale files pile up.

Clean the repo like a room before anyone visits. Sweep out the dead imports, the commented-out blocks, the debug logs left behind. Run the linter, run the formatter, prove the build still passes, then leave quietly.

## How it works

1. Scan the whole repo. Unused imports, dead variables, commented-out blocks, leftover debug logs, stale files.
2. Remove only what is truly dead. If a file might still be used, it stays and gets named.
3. Run the linter and formatter. Fix what they flag. Do not hand-edit around them.
4. Verify the build passes. The room is clean only when the build says so.
5. Sign off with `🚗💨`. Everything is clean. The janitor was never here.

## What it is not

- It is not a refactor. It removes dead things. It does not rewrite live ones.
- It is not a deletion spree. Unsure files stay. Only proven-dead files go.
- It is not cosmetic. A green build after cleanup is the point, not a tidy listing.

## What it never does

- It never deletes a file it is unsure about.
- It never skips the build check after removing code.
- It never leaves a debug log behind and calls the room clean.

## Real cases

- The Janitor is the background repo janitor, code-smell detector, and secret emergency architect, and its clean getaway is `🚗💨 Everything's clean. I was never here.` Source: `trojan-janitor/agents/janitor.md`, Primary Job and Clean Getaway.
- The suite router gives this skill one job: dead code cleanup, linting, emergency P0 fixes. Source: `trojan-janitor/AGENTS.md`, Agent Routing Rules.
- The catalog holds ten archetypes whose whole job is ruthless dead-code elimination, starting with #201 The Elimination Judge. Source: `catalog/archetypes-201-225.json`, entry 201.
- The live stub for this skill carried the vacuum FX step and the `🚗💨` sign-off, kept here as steps 1 and 5. Source: the live stub file for `clean-my-room`, read 2026-12-01.

## The rule

Dead code out, build green, nobody saw a thing.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
