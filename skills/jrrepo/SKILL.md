---
name: jrrepo
description: Read from and write to the user's personal knowledge base, jrrepo. Use it when the user asks to store, save, remember, note or record something in jrrepo or their knowledge base. Also use it when they ask what jrrepo or their knowledge base says about a topic, ask you to look something up there, or refer to something they saved earlier.
---

# jrrepo knowledge base

## Locating the knowledge base

The location is set by the `JRREPO_PATH` environment variable and defaults to `~/Documents/jrrepo`. Resolve it before doing anything else:

```bash
echo "${JRREPO_PATH:-$HOME/Documents/jrrepo}"
```

Below, `$KB` means that resolved absolute path. Always use the absolute path in tool calls.

If `$KB` doesn't exist, tell the user and ask whether to create it there or use a different location. To change the location, they set `JRREPO_PATH`, either in the `env` block of `~/.claude/settings.json` or in their shell profile. If they confirm creating it, make `$KB/entries/`, an `$KB/INDEX.md` containing just a `# jrrepo index` heading, and an `$KB/AGENTS.md` that describes the layout below.

## Layout

The conventions are in `$KB/AGENTS.md`. Read it if you need the exact entry or index format. Summary:

- `INDEX.md` is the catalog, one line per entry, grouped by `## <category>`.
- `entries/<category>/<slug>.md` holds one topic per file, with YAML frontmatter (`title`, `category`, `tags`, `summary`, `created`, `updated`) and a `## Log` section at the end.

## Querying

1. Read `$KB/INDEX.md` and pick candidate entries by title, summary and tags.
2. If nothing clearly matches, search the entries: `grep -ril "<term>" "$KB/entries"`. Try synonyms as well.
3. Read only the relevant entry files, then answer. Cite each entry you used by its path.
4. If the knowledge base has nothing on the topic, say so plainly. Don't fill the gap from general knowledge without labelling it as such.

## Writing

1. **Check for an existing entry first.** Read `INDEX.md` and grep for the topic. If an entry already covers it, update that file: merge in the new information, fix anything outdated, bump `updated` and add a line to `## Log`. Never create a duplicate.
2. **For a new topic:**
   - Choose a category. Reuse an existing category from `INDEX.md` when one fits. Otherwise make a short, lowercase, hyphenated one (for example `tools`, `projects`, `people`, `how-to`, `decisions`, `reference`).
   - Choose a short, lowercase, hyphenated slug that says what the topic is.
   - Write `$KB/entries/<category>/<slug>.md` in the entry format from AGENTS.md. Use today's date for `created` and `updated`.
3. **Write for later retrieval:**
   - `summary`: one specific sentence saying what the entry answers.
   - `tags`: 3–8 lowercase keywords, including synonyms and related terms someone might search for.
   - Body: store the user's details faithfully, with the reasons behind decisions, exact commands, versions and links. Use headings and bullets. Convert relative dates ("yesterday") to absolute dates.
4. **Update `INDEX.md` in the same turn.** Add or edit the entry's line under its `## <category>` heading, creating the heading if needed. Keep categories and lines sorted alphabetically and remove any `<!-- No entries yet. -->` placeholder. The index must always match the files on disk.
5. **Confirm briefly.** Tell the user which file you created or updated, and whether it was a new entry or an update.

## Maintenance

- If a topic grows too large or covers several distinct things, split it into separate entries and update the index.
- When deleting or renaming an entry, update `INDEX.md` too.
- Only write what the user asked you to store. Never store secrets such as passwords, API keys or tokens. If the user asks you to, warn them and ask them to confirm first.
