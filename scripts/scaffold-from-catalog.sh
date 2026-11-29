#!/usr/bin/env bash
set -euo pipefail

SLUG="${1:-}"
TARGET="${2:-.}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$ROOT_DIR/catalog/manifest.json"

if [ -z "$SLUG" ] || [ "$SLUG" = "--list" ]; then
  python3 -c '
import json, os, sys
manifest = json.load(open(sys.argv[1]))
base = os.path.dirname(sys.argv[1])
items = []
for part in manifest["parts"]:
    items += json.load(open(os.path.join(base, part)))["archetypes"]
print("Total catalog archetypes:", manifest["count"])
for item in items[:20]:
    print("  %-34s | %-22s | %s" % (item["slug"], item["category_label"], item["primary_job"]))
print("  ... see catalog/INDEX.md for all 500 slugs.")
' "$MANIFEST"
  exit 0
fi

python3 - "$MANIFEST" "$SLUG" "$TARGET" <<'PYEOF'
import json, os, sys
manifest_path, slug, target = sys.argv[1], sys.argv[2], sys.argv[3]
manifest = json.load(open(manifest_path, encoding="utf-8"))
base = os.path.dirname(manifest_path)
items = []
for part in manifest["parts"]:
    items += json.load(open(os.path.join(base, part), encoding="utf-8"))["archetypes"]
match = next((x for x in items if x["slug"] == slug), None)
if not match:
    sys.stderr.write(f"Error: Unknown catalog slug '{slug}'. See catalog/INDEX.md.\n")
    sys.exit(1)

os.makedirs(os.path.join(target, "agents"), exist_ok=True)
os.makedirs(os.path.join(target, "skills", f"{slug}-workflow"), exist_ok=True)

agents_md = (
    f"# {match['name']} — Suite Router (`AGENTS.md`)\n\n"
    f"- **Category:** {match['category_label']}\n"
    f"- **Primary Job:** {match['primary_job']}\n\n"
    f"| Trigger | File |\n| :--- | :--- |\n"
    f"| {match['primary_job']} | `agents/{slug}.md` |\n"
    f"| Reusable workflow | `skills/{slug}-workflow/SKILL.md` |\n"
)
with open(os.path.join(target, "AGENTS.md"), "w", encoding="utf-8") as f:
    f.write(agents_md)

agent_file = (
    f"# Agent: {match['name']}\n\n"
    f"## Role & Scope\n"
    f"- **Category:** {match['category_label']}\n"
    f"- **Primary Job:** {match['primary_job']}\n\n"
    f"## Active Chat Banner\n"
    f"- **Entrance:** `{match['entrance_banner']}` *\"{match['hook']}\"*\n"
    f"- **Sign-Off:** `{match['sign_off']}` *\"Verified and complete.\"*\n\n"
    f"## Guardrails\n"
    f"- Inspect before editing; verify every claim with direct tool output.\n"
    f"- 100% original, IP-safe coding-native voice.\n"
)
with open(os.path.join(target, "agents", f"{slug}.md"), "w", encoding="utf-8") as f:
    f.write(agent_file)

skill_file = (
    f"---\nname: {slug}-workflow\n"
    f"description: Execute {match['primary_job']} using the {match['name']} specialist protocol.\n---\n\n"
    f"# Skill: {slug}-workflow\n\n"
    f"## Workflow\n"
    f"1. Inspect target files and current state.\n"
    f"2. Execute {match['primary_job']} with minimal, clean diffs.\n"
    f"3. Verify with tests/checks and report exact output.\n"
)
with open(os.path.join(target, "skills", f"{slug}-workflow", "SKILL.md"), "w", encoding="utf-8") as f:
    f.write(skill_file)

print(f"✓ Scaffolded '{slug}' ({match['name']}) into {target}")
PYEOF
