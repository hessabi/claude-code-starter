---
name: new-project
description: Create a tidy folder for a new project, with places for originals, work in progress and finished files, plus a short notes file. Use when the person types /new-project, starts something new, or asks where a project should live.
---

# New project

1. **Ask** at most two things, and only if they have not said: what the project is, and what done looks like.
2. **Pick a name.** Short, lowercase, hyphens instead of spaces, such as `book-club-site`. No private details, because folder names show up in many places.
3. **Pick the place.** Use `~/Claude/<name>`, the `Claude` folder in their home folder, unless they want another. If they choose Desktop, Documents or a cloud folder, mention that syncing can clash with files while you are changing them, then do as they say.
4. **Check it is free.** If that folder exists, do not touch what is in it. Say so and suggest another name.
5. **Show the layout and wait for a yes:**

   ```
   ~/Claude/<name>/
     CLAUDE.md     what this is, how it works, recent changes
     originals/    copies of source files, never edited
     work/         drafts and things in progress
     finished/     what they print, send or share
   ```

   For a website, app or other code, keep `CLAUDE.md` and use the layout that kind of project normally has. Skip folders it does not need.
6. **Create it.** Write `CLAUDE.md` with only what they told you:

   ```
   # <Project name>

   ## What this is
   <one or two sentences>

   ## Done when
   <what done looks like>

   ## Where things go
   - originals/: copies of source files. Never edit these.
   - work/: drafts and things in progress.
   - finished/: ready to print, send or share.

   ## Rules for this project
   - <only rules they gave you>

   ## Recent changes
   - <today's date>: Project created.
   ```

   Match "Where things go" to the folders you made. If they did not answer something, leave that section out. Never invent it.
7. **Hand over.** Tell them to copy their source files into `originals` (copy, not move), then open the new folder in the Code tab and start a new session there, so Claude reads its notes.

Never move or copy their existing files yourself unless they ask, and list the files first.
