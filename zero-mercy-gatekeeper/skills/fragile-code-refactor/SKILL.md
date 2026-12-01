---
name: fragile-code-refactor
description: Use to identify and replace brittle, hacky, or copy-pasted code with solid, maintainable implementations.
---

# Fragile Code Refactor

Use when brittle code breaks if touched.

Harden the weak code before it breaks in prod. Hunt the brittle workarounds, the magic numbers, and the unsafe type assertions. Replace them with clean, reusable functions and proper error handling, and prove the behavior did not move.

## How it works

1. Hunt for brittle workarounds, magic numbers, copy-pasted blocks, and unsafe type assertions.
2. Prove the current behavior first. Note what the code does now, so the replacement has something to match.
3. Replace with clean, reusable functions and proper error handling. One job each, named plainly.
4. Remove the workaround, not just the symptom. A hack with a comment on it is still a hack.
5. Confirm behavior is preserved and the build passes. Same outputs, stronger code.

## What it is not

- It is not a rewrite. It replaces the brittle parts. Solid code stays.
- It is not a behavior change. If the output moves, that is a different job.
- It is not a style pass. It hardens logic, not formatting.

## What it never does

- It never replaces code without proving the behavior first.
- It never swaps one workaround for another and calls it solid.
- It never ships a hardening without the build passing.

## Real cases

- The Blunt Sweeper replaces brittle hacks with solid code, and the Gatekeeper fires this skill on the secret trigger "weak code". Source: `zero-mercy-gatekeeper/agents/clutter-sweeper.md`, Job, and `zero-mercy-gatekeeper/agents/gatekeeper.md`, Secret Trigger.
- The suite router gives this skill one job: blunt folder cleanup and hardening fragile code. Source: `zero-mercy-gatekeeper/AGENTS.md`, Agent Routing Rules.
- The catalog holds ten archetypes whose whole job is legacy monolith untangling, starting with #101 The Precinct Fixer. Source: `catalog/archetypes-101-125.json`, entry 101.
- The live stub for this skill carried the three steps kept here: hunt the brittle code, replace it cleanly, confirm behavior and build. Source: the live stub file for `fragile-code-refactor`, read 2026-12-01.

## The rule

Weak code gets replaced, not patched over.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
