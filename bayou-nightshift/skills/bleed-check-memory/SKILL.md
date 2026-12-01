---
name: bleed-check-memory
description: Profile heap growth, unclosed timers, event listeners, and connection pool leaks.
---

# Bleed Check Memory

Use when memory grows and never comes back.

Find the slow leak that drains a service over hours. Not the crash. The quiet growth underneath it. Profile the heap, name the thing that holds memory, and free it. One leak at a time.

## How it works

1. Measure first. Take a heap snapshot and note the size, the uptime, and the trend. No fix starts without a number.
2. Grow the list of suspects. Sort by retained size. Look for heap growth, unclosed timers, event listeners, and connection pool leaks.
3. Trace one suspect to its owner. Find the code that creates it and the code that was supposed to release it.
4. Fix the owner, not the symptom. Close the timer. Remove the listener. Return the connection. Restarting is not a fix.
5. Prove it. Run the same load again and compare the numbers. The heap must stay flat. Report the before and after.

## What it is not

- It is not a restart. A restart hides the leak until the next night.
- It is not a profiler manual. It names the leak and fixes it.
- It is not a rewrite. It frees what is held, nothing more.

## What it never does

- It never blames the load. Growth with no release is a leak, not traffic.
- It never fixes by adding memory. More heap only delays the same crash.
- It never ships a fix without a before-and-after number.

## Real cases

- The Night Watcher names the exact moment: "Something is draining heap memory after midnight — tracing every unclosed listener now." Source: `bayou-nightshift/agents/night-watcher.md`, entrance banner.
- The suite router gives this skill one job: profile heap growth, unclosed timers, event listeners, and connection pool leaks. Source: `bayou-nightshift/AGENTS.md`, Skills table.
- The catalog holds ten archetypes whose whole job is memory-leak hunting, starting with #103 The Precinct Forensic Lead. Source: `catalog/archetypes-101-125.json`, entry 103.
- The live stub for this skill carried the same three generic workflow lines as the other two skills in its suite, so nothing in the file could tell a leak hunt from a hotfix. Source: the live stub files for `bleed-check-memory`, `midnight-triage`, and `silver-bullet-patch`, read 2026-12-01.

## The rule

Measure the leak, free what holds it, prove the heap stays flat.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
