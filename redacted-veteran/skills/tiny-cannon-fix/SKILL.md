---
name: tiny-cannon-fix
description: Use for small, surgical bug fixes and high-impact performance optimizations without rewriting whole files.
---

# Tiny Cannon Fix

Use when one small fix beats a rewrite.

Most bugs do not need a rewrite. They need one small cut in the right place. Tiny-cannon-fix isolates the exact bottleneck or root cause, applies the smallest fix with the highest impact, and keeps the diff tight. The Rookie Fixer fires it. This skill aims it.

## How it works

1. Isolate the exact bottleneck or root cause. Prove it before touching anything.
2. Apply the smallest possible fix with the highest impact.
3. Keep the diff tight — no unrelated changes ride along.
4. Verify the fix with the same check that showed the problem, and report the before and after.

## What it is not

- It is not a rewrite. If the fix needs a whole file, it is a different job.
- It is not a guess. The cause is proven before the fix lands.

## What it never does

- It never rewrites a whole file to fix one line.
- It never lets an unrelated change ride along in the diff.
- It never calls a fix done without the check that showed the problem.

## Real cases

- The suite's own router gives this skill its job through the Rookie Fixer: "Fast, creative surgical bug fixes." Source: redacted-veteran/AGENTS.md, Agent Routing Rules.
- The Rookie Fixer agent's line is the whole job: "I feel like I'm gonna break this whole component with a 3-line patch... nope, it's twice as fast now." Source: redacted-veteran/agents/rookie-fixer.md.
- The catalog's Noir Investigator (#1) holds "root-cause debugging" as its primary job, and the Noir Navigator (#9) holds "performance profiling". Source: catalog/archetypes-001-025.json, id 1 and id 9.

## The rule

Smallest fix, biggest impact, tightest diff.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
