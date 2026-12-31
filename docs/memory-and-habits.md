# Memory and habits

Claude starts each session fresh. What it knows about you comes from files on your Mac, and you can read and edit all of them.

## The three places Claude remembers things

| Where | What goes there | Who writes it |
|---|---|---|
| `~/.claude/CLAUDE.md` | Your house rules, true everywhere | You, with Claude's help |
| `CLAUDE.md` in a project folder | What this project is, how it works, recent changes | You and Claude |
| Auto memory | Things Claude picks up as you work together | Claude |

`~` means your home folder. Folders that start with a dot are hidden: in Finder, press Cmd+Shift+. to show them. Or just ask Claude to open the file.

Type `/memory` to see these files or turn auto memory off.

What to put in each `CLAUDE.md`, and how to keep it current: [Your CLAUDE.md files](claude-md-guide.md).

## Keep memory useful

- **One fact per note.** Easier to fix, easier to delete.
- **Write the why.** "Keep reports to one page, because my boss reads them on a phone" beats "short reports".
- **Turn a repeated correction into a rule.** If you have said it twice, add a line to your house rules.
- **Keep files short.** Anthropic suggests under 200 lines for each `CLAUDE.md`. Long files get followed less closely.
- **Cap the history.** Keep the ten newest changes in the project file and move older ones to an archive. `/wrap-up` does this.
- **Remove what is no longer true.** An old note is worse than no note.
- **Never store passwords, account numbers or private family details.** These are plain text files.

## Where projects live

Keep one folder called `Claude` in your home folder, with one folder inside it per project. `/new-project` makes this for you:

```
Claude/
  book-club-site/
    CLAUDE.md     what this is, how it works, recent changes
    originals/    copies of your source files, never edited
    work/         drafts and things in progress
    finished/     what you print, send or share
```

- **Open the project folder, not the whole `Claude` folder.** Claude then reads that project's notes and stays out of the others.
- **Stay off Desktop and Documents.** iCloud may sync those, and syncing can clash with files while Claude is changing them.
- **Copy into `originals`, don't move.** The real file stays where it was.
- **Date first when it matters.** `2026-12-31-budget` sorts itself. `budget-final-v2-FINAL` does not.
- **`Claude` and `.claude` are different.** `Claude` is yours, for projects. The hidden `.claude` folder holds settings, so leave it alone.

This is a habit, not a lock: `originals` is protected by a house rule, not by your Mac. Keep a backup.

## Habits

1. **One task per session.** Start a new session when the topic changes.
2. **Say what done looks like.** "A one-page PDF I can print" beats "help with my notes".
3. **Point at the real thing.** Type `@` to pick a file, or drag in a screenshot.
4. **Plan the big ones.** Use `/plan-first` when a task has more than a couple of steps.
5. **Ask how it was checked.** "Done" and "done and tested" are different.
6. **Practice on copies.** Duplicate a folder before the first time Claude works in it.
7. **Vet before you install.** Skills and plugins can do anything you can do on your Mac. Use `/vet-code`.
8. **Add slowly.** Install something when you have needed it three times, not because it looks clever.
9. **Finish with `/wrap-up`.**
