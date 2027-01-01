# AgentSkills

**Curated [Agent Skills](https://agentskills.io/) for shipping production software — with depth, not fluff.**

AgentSkills is a growing library of domain-specific instruction packs that teach AI coding agents *how* to implement real-world requirements: compliance, payments, deployments, and more.

Each skill uses the open **SKILL.md** format (YAML frontmatter + markdown instructions + optional `reference.md` / `templates/`). The same folder works across [Cursor](https://cursor.com), [Claude Code](https://code.claude.com), [Google Antigravity](https://antigravity.google), [Windsurf](https://windsurf.com), and other agents that adopted the standard — you only change the install path.

Use skills personally on your machine, commit them per-repo for your team, or fork and extend.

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
git clone https://github.com/joshuaify/agentskills.git
cd agentskills
```

### 2. Install a skill (recommended — all IDEs at once)

**macOS / Linux / Git Bash**

```bash
chmod +x scripts/install-skill.sh

# Personal — available in every project on this machine
./scripts/install-skill.sh ndpc-ndpa-compliance --all --global

# Team repo — commit so everyone gets the same skill
./scripts/install-skill.sh ndpc-ndpa-compliance --all --project /path/to/your-app
```

**Windows (PowerShell)**

```powershell
.\scripts\install-skill.ps1 -SkillName ndpc-ndpa-compliance -All -Global
.\scripts\install-skill.ps1 -SkillName ndpc-ndpa-compliance -All -ProjectPath C:\dev\your-app
```

Pick individual targets if you only use one IDE: `--cursor`, `--claude`, `--antigravity`, `--windsurf`, `--agents`.

### 3. Invoke in your agent

Ask naturally, or name the skill explicitly:

> “Implement NDPC registration consent using the ndpc-ndpa-compliance skill.”

The agent discovers skills from each tool’s skill directory, reads the `description` in frontmatter, and loads full instructions when the task matches.

---

## Install paths by IDE

All skills in this repo are folders with a `SKILL.md` at the root. Copy the folder to the path your tool expects.

| IDE / agent | Personal (all projects) | Project (team / repo) | Notes |
|-------------|-------------------------|------------------------|-------|
| **[Cursor](https://cursor.com/docs/context/skills)** | `~/.cursor/skills/<skill>/` | `.cursor/skills/<skill>/` | Native Agent Skills |
| **[Claude Code](https://code.claude.com/docs/en/custom-skills)** | `~/.claude/skills/<skill>/` | `.claude/skills/<skill>/` | Same `SKILL.md` format; optional `/skill-name` slash command |
| **[Google Antigravity](https://antigravity.google/docs/skills)** | `~/.gemini/config/skills/<skill>/` | `.agents/skills/<skill>/` | Restart Antigravity after adding global skills |
| **[Windsurf](https://docs.windsurf.com)** (Cascade) | `~/.codeium/windsurf/skills/<skill>/` | `.windsurf/skills/<skill>/` or `.agents/skills/<skill>/` | Also scans `.agents/skills/` for cross-tool skills |
| **Cross-tool convention** | `~/.agents/skills/<skill>/` | `.agents/skills/<skill>/` | Portable path used by Antigravity, Windsurf/Devin, Copilot, Codex, Gemini CLI, and others |

**Windows path examples**

| Tool | Personal |
|------|----------|
| Cursor | `%USERPROFILE%\.cursor\skills\` |
| Claude Code | `%USERPROFILE%\.claude\skills\` |
| Antigravity | `%USERPROFILE%\.gemini\config\skills\` |
| Windsurf | `%USERPROFILE%\.codeium\windsurf\skills\` |
| Cross-tool | `%USERPROFILE%\.agents\skills\` |

### Manual copy (single IDE)

**Cursor**

```bash
cp -r ndpc-ndpa-compliance ~/.cursor/skills/
```

**Claude Code**

```bash
cp -r ndpc-ndpa-compliance ~/.claude/skills/
```

**Antigravity (global)**

```bash
mkdir -p ~/.gemini/config/skills
cp -r ndpc-ndpa-compliance ~/.gemini/config/skills/
```

**Windsurf (global)**

```bash
mkdir -p ~/.codeium/windsurf/skills
cp -r ndpc-ndpa-compliance ~/.codeium/windsurf/skills/
```

**Cross-tool (project — best for teams)**

```bash
mkdir -p .agents/skills
cp -r /path/to/agentskills/ndpc-ndpa-compliance .agents/skills/
git add .agents/skills/ndpc-ndpa-compliance
```

One commit under `.agents/skills/` can serve Antigravity, Windsurf, and other agents that scan that path — while Cursor and Claude Code users may also add tool-specific copies or symlinks.

---

## Which install strategy should I use?

| Goal | Recommendation |
|------|----------------|
| Solo dev, one IDE | Install to that IDE’s personal path only |
| Solo dev, multiple IDEs | `./scripts/install-skill.sh <skill> --all --global` |
| Team, one primary IDE | Commit to that IDE’s project path (e.g. `.cursor/skills/`) |
| Team, mixed IDEs | Commit to **`.agents/skills/`** + document optional per-IDE paths in your README |
| Maximum portability | Prefer `.agents/skills/`; it is the converging cross-tool layout in 2026 |

---

## Skill catalog

| Skill | Triggers | What it does |
|-------|----------|--------------|
| [**ndpc-ndpa-compliance**](./ndpc-ndpa-compliance/) | NDPC, NDPA, privacy notice, DPIA, DPO, consent, cookies, breach notification | Nigeria Data Protection Act (2023) compliance: privacy notices, registration consent, cookie banners, DPO config, DPIA/DPA/breach templates |
| [**ui-polish**](./ui-polish/) | Polish a UI, feels cheap or flat, button states, loading feedback, undo, press effect, haptics, micro-interactions, bottom sheet | Audits and refines the feel of any front end without a redesign: radii, states, undo, press feedback, motion, libraries. Web, React Native and Flutter references |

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
- Directory name should match `name` in frontmatter (Claude Code and Antigravity enforce this)
- Use progressive disclosure — link one level deep to reference files
- Prefer checklists and tables over prose

---

## Compatibility & fallbacks

| Tool | Native skills | Fallback if skills folder unsupported |
|------|---------------|----------------------------------------|
| Cursor | Yes | Paste `SKILL.md` body into chat or a Cursor rule |
| Claude Code | Yes | Same folder layout; loads automatically |
| Antigravity | Yes | Use `GEMINI.md` for always-on rules; skills for on-demand tasks |
| Windsurf | Yes | `.windsurfrules` or root `AGENTS.md` for always-on context |
| GitHub Copilot | Partial | `.github/copilot-instructions.md` or `.agents/skills/` |
| Generic / other | Varies | Copy markdown body of `SKILL.md` into system prompt or `AGENTS.md` |

**Related open standards**

- [Agent Skills specification](https://agentskills.io/) — portable `SKILL.md` folders (this repo’s format)
- [AGENTS.md](https://agents.md/) — project-level agent README (complementary; not a replacement for skills)

Skills = *how to do a specific task*. AGENTS.md = *what this repo is and how to work in it*. Use both when needed.

---

## Adding a new skill

1. Create a folder: `your-skill-name/`
2. Add `SKILL.md` with valid YAML frontmatter (`name`, `description`)
3. Add `reference.md` or `templates/` only if the main file would get too long
4. Open a PR with a row in the **Skill catalog** table above
5. Follow [CONTRIBUTING.md](./CONTRIBUTING.md)

Skill names: lowercase, hyphens only, max 64 characters.

---

## Syncing updates

After pulling new commits from this repo:

```bash
./scripts/install-skill.sh ndpc-ndpa-compliance --all --global
```

Or copy over a single skill folder into each IDE path you use.

---

## License

[MIT](./LICENSE) — use, fork, and adapt freely. Attribution appreciated.

---

## Maintainer

Built and maintained by [joshuaify](https://github.com/joshuaify).  
Questions and skill requests: open an issue or PR.
