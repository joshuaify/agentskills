# Contributing to AgentSkills

Thank you for helping grow this library. High-quality skills save every developer time and reduce compliance/integration mistakes.

## What belongs here

- **Domain skills** with clear trigger terms (legal, payments, infra, security, locale-specific rules)
- **Actionable workflows** — checklists, decision trees, code patterns
- **Templates** for legal/ops artifacts when the skill needs them

## What does not belong here

- Project-specific secrets, API keys, or customer data
- Entire application codebases
- Skills that duplicate Cursor’s built-in `skills-cursor/` internals

## Pull request checklist

- [ ] New folder `skill-name/` with `SKILL.md` (YAML frontmatter: `name`, `description`)
- [ ] Directory name matches `name` in frontmatter (required by Claude Code and Antigravity)
- [ ] `description` is third-person, includes **what** + **when** (trigger keywords)
- [ ] `SKILL.md` stays under ~500 lines; overflow goes to `reference.md` or `templates/`
- [ ] README **Skill catalog** table updated
- [ ] Install script tested on at least one path (`scripts/install-skill.sh <skill> --all --global`)
- [ ] No Windows-style paths in skill bodies (`scripts/foo.sh` not `scripts\foo.sh`)
- [ ] No time-sensitive “before August 2025” guidance without an “old patterns” section

## Skill quality bar

1. **Discoverable** — an agent can decide to load it from `description` alone  
2. **Concise** — no textbook padding; assume the model is already smart  
3. **Verifiable** — include a testing or acceptance checklist where applicable  
4. **Honest scope** — separate “agent can implement” from “legal/ops must sign off”

## Naming

- Folder name = `name` in frontmatter = lowercase hyphenated (`ndpc-ndpa-compliance`)
- Max 64 characters for `name`

## Review

Maintainers may request edits for clarity, token efficiency, or trigger-term coverage. We merge when the skill is usable end-to-end without the author in the room.
