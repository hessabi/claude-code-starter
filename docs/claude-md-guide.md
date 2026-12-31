# Your CLAUDE.md files

`CLAUDE.md` is a plain text file Claude reads when a session starts. Write in it what you would tell a new helper on day one.

## Which file gets what

| File | Put here | Example |
|---|---|---|
| `~/.claude/CLAUDE.md` | House rules, true in every project | "Keep answers short" |
| `Claude/<project>/CLAUDE.md` | Facts and rules for that project only | "The club meets on the first Tuesday" |

Say each thing in one place. If two files disagree, Claude may follow either one.

Claude reads the file in the folder you opened, the folders above it, and your house rules. That is why you open the project folder itself.

## A layout that works

```
# Book club site

## What this is
A one-page site for our neighborhood book club.

## Done when
A neighbor can find the next date and how to join in ten seconds.

## Where things go
- originals/: copies of source files. Never edit these.
- work/: drafts and things in progress.
- finished/: ready to print, send or share.

## Rules for this project
- Use first names only, because the page is public.

## Recent changes
- 2026-12-31: Added the February date. Moved the join link to the top.
```

The order matters: what is always true at the top, history at the bottom.

## Write lines Claude can follow

| Vague | Clear |
|---|---|
| Keep it tidy | Save drafts in `work/` |
| Make it short | One page, because people read it on a phone |
| Be careful with the budget | Never change `originals/budget.xlsx` |

## Keep it up to date

| When | Do this |
|---|---|
| End of a session | Type `/wrap-up`. It adds one entry to Recent changes and fixes lines that are no longer true |
| You correct Claude twice on the same thing | Ask it to add a rule: house rules if it is true everywhere, the project file if not |
| A fact changes | Change the old line. Don't add a second one that disagrees |
| Recent changes passes ten entries | `/wrap-up` moves the oldest to `CHANGELOG-archive.md` |
| The file nears 200 lines | Ask: "What in here is old, repeated or too vague? Show me before you cut." |

**A rule never lives only in Recent changes.** That list gets archived, and the rule would go with it. Put it under Rules.

## Leave out

- Passwords, account numbers and private family details
- Anything Claude can see by opening the files
- Long documents. Keep them as their own files and name them in one line

These are instructions, not locks. Claude usually follows them, but nothing enforces them.
