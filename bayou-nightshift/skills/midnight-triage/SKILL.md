---
name: midnight-triage
description: Rapid production outage playbook: isolate blast radius, capture logs, restore service.
---

# Midnight Triage

Use when production breaks after hours.

Get the service back first. Understand it second. Isolate what is broken, capture what proves it, and restore service in the smallest safe move. The outage ends before the postmortem starts.

## How it works

1. Name the blast radius. What is down, who is affected, and what still works. Say it in one short line.
2. Capture the evidence before touching anything. Logs, error output, recent deploys, and the exact time it started.
3. Stop the bleeding. Roll back, disable the bad path, or shed load. Pick the move that restores service fastest.
4. Verify the restore. Check the real path a user takes, not just the health check. Service is back only when users can use it.
5. Hand over a clean record. Blast radius, evidence, the move taken, and the time service returned. Then stop. The fix comes after.

## What it is not

- It is not the fix. Triage restores service. The root cause gets its own work.
- It is not a postmortem. The record it hands over feeds one. It is not one.
- It is not a guess. Every move comes from evidence captured in step 2.

## What it never does

- It never changes code during triage. Roll back or switch off. Do not patch in the dark.
- It never skips capturing logs. Once the service restarts, the evidence is gone.
- It never calls service restored on a green health check alone.

## Real cases

- The suite router gives this skill one job: isolate blast radius, capture logs, restore service. Source: `bayou-nightshift/AGENTS.md`, Skills table.
- The catalog holds ten archetypes whose whole job is incident triage, starting with #7 The Noir Courier. Source: `catalog/archetypes-001-025.json`, entry 7.
- The Night Watcher is the agent this skill serves: after-hours outage triage and memory-leak hunter. Source: `bayou-nightshift/agents/night-watcher.md`, Primary Job.
- The live stub for this skill carried the same three generic workflow lines as the other two skills in its suite, so nothing in the file could tell triage from a leak hunt. Source: the live stub files for `midnight-triage`, `bleed-check-memory`, and `silver-bullet-patch`, read 2026-12-01.

## The rule

Restore service first, from evidence, in the smallest safe move.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
