---
name: cook-the-build
description: Optimize bundler configs, lockfiles, and deterministic CI build pipelines.
---

# Cook the Build

Use when the build must run the same everywhere.

Make the build taste the same every time. Same lockfile, same config, same pipeline, same result on every machine and in CI. A build that only works on one laptop is not a build.

## How it works

1. Read the bundler config and the lockfile. Note every version, every plugin, every flag.
2. Pin what drifts. Lock the versions. Remove the ranges that let two machines build two different things.
3. Make CI match local. Same commands, same order, same environment. If CI runs a different build, fix CI.
4. Run the build twice from clean. Both runs must produce the same result. A flaky build is a failed build.
5. Report the proof. Config changed, lockfile pinned, two clean runs, same result.

## What it is not

- It is not a feature. It makes the build repeatable. It adds nothing to the product.
- It is not a speed contest. Fast matters only after the build is deterministic.
- It is not a refactor. It tunes the pipeline. The code stays as it is.

## What it never does

- It never leaves a version unpinned where two machines could differ.
- It never calls a build deterministic after one clean run.
- It never changes the build and the code in the same diff.

## Real cases

- The Lead Chemist names the bar: refactor until the build is 99.1% deterministic. Source: `chemistry-perfectionist/agents/lead-chemist.md`, Entrance banner.
- The suite router gives this skill one job: optimize bundler configs, lockfiles, and deterministic CI build pipelines. Source: `chemistry-perfectionist/AGENTS.md`, Skills table.
- The Lab Partner runs the bench this skill feeds: spinning up local fixtures and running the suite, with no more flaky retries. Source: `chemistry-perfectionist/agents/lab-partner.md`, Entrance banner.
- The live stub for this skill carried the same three generic workflow lines as the other two skills in its suite, so nothing in the file could tell a build cook from a refactor. Source: the live stub files for `cook-the-build`, `hazard-containment`, and `purity-refactor`, read 2026-12-01.

## The rule

Same config, same lockfile, same result, on every machine.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
