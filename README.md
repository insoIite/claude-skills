# claude-skills

Personal collection of [Claude Code](https://docs.claude.com/en/docs/claude-code) skills, organized by category.

## Available skills

| Skill | Description |
|---|---|
| [ansible-playbook](ansible/ansible-playbook/SKILL.md) | Use when creating playbooks, roles, or inventory files. Use when automating infrastructure with Ansible. Use when encountering YAML syntax errors, module failures, or variable precedence issues. |

## Installing

Claude Code loads skills from `~/.claude/skills/<skill-name>/SKILL.md` (available in every project) or from `.claude/skills/<skill-name>/SKILL.md` inside a specific project. This repo just needs to end up linked into one of those locations.

### Option 1: clone + symlink with the install script (recommended)

Symlinking (instead of copying) means `git pull` immediately updates the installed skills — no reinstall step.

```bash
git clone git@github.com:insoIite/claude-skills.git ~/projects/claude-skills
~/projects/claude-skills/install.sh
```

This finds every `SKILL.md` in the repo and symlinks its folder into `~/.claude/skills/<skill-name>`. Existing files/symlinks it doesn't own are left untouched. To install into a project instead of globally:

```bash
CLAUDE_SKILLS_DIR=/path/to/project/.claude/skills ~/projects/claude-skills/install.sh
```

### Option 2: manual symlink

Useful if you only want one specific skill:

```bash
git clone git@github.com:insoIite/claude-skills.git ~/projects/claude-skills
mkdir -p ~/.claude/skills
ln -s ~/projects/claude-skills/ansible/ansible-playbook ~/.claude/skills/ansible-playbook
```

### Option 3: copy

If you don't want the installed skill to change when you `git pull` (e.g. pinning a version), copy instead of symlinking:

```bash
cp -r ~/projects/claude-skills/ansible/ansible-playbook ~/.claude/skills/ansible-playbook
```

You'll need to re-copy manually to pick up updates.

## Updating

```bash
cd ~/projects/claude-skills && git pull
```

Symlinked installs (Options 1 & 2) pick up the update automatically. Copied installs (Option 3) need a re-copy.

## Adding a new skill

Add a directory anywhere in this repo containing a `SKILL.md` with `name` and `description` frontmatter, then re-run `install.sh` to link it.
