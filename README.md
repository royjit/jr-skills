# Claude Code skills

My personal Claude Code skills, kept in git so they can be shared across machines.

## Setup on a new machine

```bash
git clone <this-repo-url> ~/work/Agents/jr-skills
~/work/Agents/jr-skills/install.sh
```

`install.sh` symlinks each folder in `skills/` into `~/.claude/skills/`. Because they're symlinks, a `git pull` updates the skills immediately. Start a new Claude Code session to pick up newly added skills.

## Skills

### jrrepo

Reads and writes a personal Markdown knowledge base. The location defaults to `~/Documents/jrrepo`. To use a different location on a machine, set `JRREPO_PATH` in `~/.claude/settings.json`:

```json
{
  "env": {
    "JRREPO_PATH": "/path/to/jrrepo"
  }
}
```

You can also export `JRREPO_PATH` from your shell profile.
