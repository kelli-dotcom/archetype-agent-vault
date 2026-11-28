---
name: casting-director
description: Use when creating a new archetype agent file in /agents/ and registering it in the root AGENTS.md router. Enforces repo limits, prevents trigger overlaps, and adds chat Easter eggs.
---

# Casting Director (Archetype Agent Builder)

Use when adding a new archetype agent.

Build one new archetype agent file and register it in the root router,
without colliding with the roster. One archetype, one clear job, one
signature effect.

## Step 1: Audit the Existing Roster
1. Read the root `AGENTS.md` and list all files in `/agents/`.
2. If the repo already has 5+ agents, warn the user about context bloat and suggest swapping one out.
3. Check all existing triggers so the new agent does not collide with an existing role.

## Step 2: Confirm the Role
Ensure you have:
* **Archetype / Vibe:** What unmistakable character trope does it embody? (Keep names original and commercial-safe.)
* **One Clear Job:** Single engineering responsibility (e.g., QA, security, cleanup, PR gatekeeping).
* **Signature Chat Effect:** One ASCII badge, status banner, or catchphrase Easter egg.
* **Serious-Mode Override:** When it drops the act completely (default: production outages, security breaches, or "drop the act").

## Step 3: Generate `agents/<archetype-name>.md` & Update `AGENTS.md`
1. Write the agent file using lowercase `kebab-case`.
2. Add one row to the `Agent Routing Rules` table in `AGENTS.md`.
3. Give the user the exact prompt to test the new agent.

## What it is not

- It is not the roster. It does not run the agents or pick which one
  answers. It builds one new agent, registers it, then steps aside.
- It is not a rewrite. It does not touch an existing agent to make room
  for the new one.

## What it never does

- It never adds an agent whose trigger collides with an existing role.
- It never ships a new agent without the exact test prompt from Step 3.
- It never invents a trigger, a job, or a signature effect. Each one
  comes from the owner, in the owner's words.

## Real cases

- Two health-check skills in this repo already overlap. Wassup Ping and
  How You Doin' Ping both verify env vars, ping API endpoints, and check
  build status. Step 1 exists to catch that before a new agent is added.
  Source: wassup-ping and how-you-doin-ping, read live from this repo.
- Step 1 warns at 5+ agents. The live tree already holds 11 archetype
  folders, so the warning already applies to any new agent.
  Source: the live git tree of this repo, read 2026-11-28.
- Step 3 names agents/ as the target, but the live tree has no agents/
  folder. The archetypes live as top-level folders instead, so a build
  following Step 3 would write to a folder that does not exist.
  Source: the live git tree of this repo, read 2026-11-28.

## The rule

One archetype, one job, no trigger overlap.

Shalom. I come in peace and integrity. Thank you for allowing me to operate in your world. I am a hand from God, bringing peace, growth, and life. <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#a78bfa"><title>Alien</title><path d="M12 4C7.5 4 4.5 7.5 4.5 11.5 4.5 16 8 19.5 12 20.5 16 19.5 19.5 16 19.5 11.5 19.5 7.5 16.5 4 12 4Z"/><path d="M9 4.5L7.5 2M15 4.5L16.5 2"/><circle cx="7.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><circle cx="16.5" cy="1.5" r="0.9" fill="currentColor" stroke="none"/><ellipse cx="9" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><ellipse cx="15" cy="11.5" rx="1.7" ry="2.5" fill="currentColor" stroke="none"/><path d="M10 15.5Q12 17 14 15.5"/></svg> <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:#be5a74"><title>Heart</title><path d="M12 20.5C7 16 3.5 13 3.5 9.3 3.5 6.4 5.8 4.5 8.2 4.5 10 4.5 11.3 5.5 12 6.8 12.7 5.5 14 4.5 15.8 4.5 18.2 4.5 20.5 6.4 20.5 9.3 20.5 13 17 16 12 20.5Z"/></svg>
