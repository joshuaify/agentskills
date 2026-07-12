# AgentSkills

**Curated [Cursor Agent Skills](https://cursor.com/docs/context/skills) for shipping production software — with depth, not fluff.**

AgentSkills is a growing library of domain-specific instruction packs that teach AI coding agents *how* to implement real-world requirements: compliance, payments, deployments, and more. Each skill follows the official Cursor skill format (`SKILL.md` + optional reference files and templates).

Use them personally across all projects, pin them per-repo for your team, or fork and extend.

---

## Why AgentSkills?

Generic LLM answers miss jurisdiction-specific law, provider quirks, and battle-tested implementation patterns. These skills encode:

- **Checklists** — what “done” looks like before you ship
- **Code vs organizational work** — what the agent can build vs what legal/ops must sign off
- **Default architectures** — API consent tables, admin config keys, cookie gating, audit trails
- **Templates** — DPIAs, DPAs, runbooks you can hand to legal and ops

They are written to be **concise** (token-efficient) and **actionable** (the agent can execute without guessing).

---

## Quick start

### 1. Clone this repository

```bash
git clone https://github.com/MasbyMedia/agentskills.git
cd agentskills
```

### 2. Install a skill (personal — all projects)

Copy the skill folder into your Cursor personal skills directory:

**macOS / Linux**

```bash
cp -r ndpc-ndpa-compliance ~/.cursor/skills/
```

**Windows (PowerShell)**

```powershell
Copy-Item -Recurse ndpc-ndpa-compliance "$env:USERPROFILE\.cursor\skills\"
```

**Windows (Git Bash)**

```bash
cp -r ndpc-ndpa-compliance ~/.cursor/skills/
```

Cursor discovers skills from `~/.cursor/skills/<skill-name>/SKILL.md` automatically.

### 3. Install a skill (project — team repo)

For skills that should travel with a codebase:

```bash
mkdir -p .cursor/skills
cp -r /path/to/agentskills/ndpc-ndpa-compliance .cursor/skills/
git add .cursor/skills/ndpc-ndpa-compliance
```

Commit `.cursor/skills/` so every teammate and Cloud Agent gets the same guidance.

### 4. Invoke in Cursor

Ask naturally, or name the skill explicitly:

> “Implement NDPC registration consent using the ndpc-ndpa-compliance skill.”

The agent loads `SKILL.md` when the task matches the skill’s `description` frontmatter.

---

## Skill catalog

| Skill | Triggers | What it does |
|-------|----------|--------------|
| [**ndpc-ndpa-compliance**](./ndpc-ndpa-compliance/) | NDPC, NDPA, privacy notice, DPIA, DPO, consent, cookies, breach notification | Nigeria Data Protection Act (2023) compliance: privacy notices, registration consent, cookie banners, DPO config, DPIA/DPA/breach templates |

*More skills will be added here as the library grows.*

---

## Skill anatomy

Every skill is a directory:

```
skill-name/
├── SKILL.md              # Required — frontmatter + instructions
├── reference.md          # Optional — deep reference (loaded on demand)
└── templates/            # Optional — legal/ops artifacts
    └── *.md
```

### `SKILL.md` frontmatter (required)

```yaml
---
name: your-skill-name
description: >-
  What the skill does and when to use it. Write in third person.
  Include trigger terms so the agent discovers it reliably.
---
```

**Rules of thumb**

- Keep `SKILL.md` under ~500 lines; push detail to `reference.md`
- `description` must say **what** and **when** (trigger keywords)
- Use progressive disclosure — link one level deep to reference files
- Prefer checklists and tables over prose

---

## Adding a new skill

1. Create a folder: `your-skill-name/`
2. Add `SKILL.md` with valid YAML frontmatter (`name`, `description`)
3. Add `reference.md` or `templates/` only if the main file would get too long
4. Open a PR with:
   - A row in the **Skill catalog** table above
   - A one-line summary of trigger terms and scope
5. Follow [CONTRIBUTING.md](./CONTRIBUTING.md)

Skill names: lowercase, hyphens only, max 64 characters.

---

## Syncing with your local Cursor skills

If you maintain a personal copy under `~/.cursor/skills/` and want to pull updates from this repo:

```bash
cd ~/.cursor/skills/ndpc-ndpa-compliance
# back up any local edits, then:
cp -r /path/to/agentskills/ndpc-ndpa-compliance/* .
```

Or symlink (advanced):

```bash
ln -sf /path/to/agentskills/ndpc-ndpa-compliance ~/.cursor/skills/ndpc-ndpa-compliance
```

---

## Compatibility

| Tool | Support |
|------|---------|
| [Cursor](https://cursor.com) | Native Agent Skills (`~/.cursor/skills/`, `.cursor/skills/`) |
| Other agents | Use `SKILL.md` body as system/context documentation; frontmatter is Cursor-specific |

---

## License

[MIT](./LICENSE) — use, fork, and adapt freely. Attribution appreciated.

---

## Maintainer

Built and maintained by [MasbyMedia](https://github.com/MasbyMedia).  
Questions and skill requests: open an issue or PR.
