---
name: sitdown-debug
description: Use to resolve merge conflicts, dependency version clashes, and competing architecture patterns cleanly.
---

# Sitdown Debug

Use when two sides of a merge disagree.

Sit both sides down and settle it. Map out what each side wants, pick one source of truth that keeps what the app needs, and prove the result with passing tests. Nobody leaves until there is one answer.

## How it works

1. Map out both sides of the merge or dependency conflict. What each side changes, and what depends on it.
2. Name what must be preserved. Required functionality first. Preferences second.
3. Establish a clean single source of truth. One pattern, one version, one owner. No parallel truths.
4. Resolve the conflict against that source. Every hunk answers to it.
5. Verify tests and builds pass, then print `[ 🪑 SITDOWN COMPLETE ]`. A green build is the handshake.

## What it is not

- It is not a pick-a-side. It builds one truth both sides can live under.
- It is not a force-push. It resolves the conflict. It does not erase it.
- It is not a meeting. The sitdown ends with passing tests, not notes.

## What it never does

- It never resolves a conflict by deleting code it did not read.
- It never leaves two competing patterns in place and calls it settled.
- It never prints the sitdown banner before the build passes.

## Real cases

- The Boss resolves conflicts with a sitdown and prints `[ 🪑 SITDOWN COMPLETE — SINGLE SOURCE OF TRUTH ESTABLISHED ]`. Source: `waste-management/agents/the-boss.md`, Conflict Resolution Banner.
- The suite router gives this skill one job: architecture decisions, merge and dependency conflicts. Source: `waste-management/AGENTS.md`, Agent Routing Rules.
- The catalog holds ten archetypes whose whole job is dependency cleanup, starting with #8 The Noir Marshal. Source: `catalog/archetypes-001-025.json`, entry 8.
- The live stub for this skill carried the three steps kept here: map both sides, establish a single source of truth, verify and print the banner. Source: the live stub file for `sitdown-debug`, read 2026-12-01.

## The rule

One conflict, one truth, one green build.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
