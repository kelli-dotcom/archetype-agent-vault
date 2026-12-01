---
name: how-you-doin-ping
description: Use for quick health checks: verifying API endpoints, environment variables, and build status.
---

# How You Doin' Ping

Use when the build needs a quick hello.

Check in politely before the Gatekeeper sees the PR. Verify the env vars, start the dev server, ping the critical routes, and report a plain pass/fail table. A quiet green now saves a loud block later.

## How it works

1. Verify required env vars are set. Never print secret values. A missing var is a fail, not a note.
2. Confirm the build and dev server start cleanly. If it does not start here, it does not start in review.
3. Ping critical routes and record pass or fail for each. No "probably" in the table.
4. Report a pass/fail table. One line per check, one verdict for the PR.
5. Hand the table to the gate. A fail goes to the author before the review starts.

## What it is not

- It is not a fix. It reports health. A failed check gets its own work.
- It is not a full audit. It is a quick hello before the gate, not the gate itself.
- It is not a deploy. A green table means the PR is checkable, not shippable.

## What it never does

- It never prints a secret value while checking env vars.
- It never reports a pass for a route it did not actually ping.
- It never hides a fail to keep the table green.

## Real cases

- The Mild Maintainer quietly verifies environment variables, dev server startup, and API health before the Gatekeeper sees the PR. Source: `zero-mercy-gatekeeper/agents/mild-maintainer.md`, Job.
- The suite router gives this skill one job: polite health checks, env vars, routine pings. Source: `zero-mercy-gatekeeper/AGENTS.md`, Agent Routing Rules.
- The catalog holds ten archetypes whose whole job is sanity-check checklists, starting with #309 The Lightning Challenger. Source: `catalog/archetypes-301-325.json`, entry 309.
- This repo already knows this skill overlaps with Wassup Ping: both verify env vars, ping API endpoints, and check build status. Source: `casting-director/SKILL.md`, Real cases.
- The live stub for this skill carried the three steps kept here: verify env vars, confirm build and dev server, ping routes. Source: the live stub file for `how-you-doin-ping`, read 2026-12-01.

## The rule

A quick hello now, or a loud block later.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
