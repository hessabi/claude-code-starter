---
name: wrap-up
description: Close out a work session so the next one can pick up cleanly. Use when the person types /wrap-up, or says they are done for the day or want to stop here.
---

# Wrap up

1. **Check what really happened.** Look at the files. Do not rely on memory of the conversation.
2. **Update the project's notes.** In the project's `CLAUDE.md`, keep a section called `## Recent changes`:
   - Add one entry at the top: the date and two to four short lines on what changed and why.
   - Keep the ten newest entries. Move older ones, word for word, to `CHANGELOG-archive.md` beside it.
   - If there is no `CLAUDE.md`, offer to create one. Skip this for one-off tasks.
3. **Save lessons.** If the person corrected you on something that will come up again, offer one line for their house rules in `~/.claude/CLAUDE.md`. Add it only if they say yes. Never save passwords or private details.
4. **Report** in a few bullets:
   - **Done**, and how it was checked
   - **Not done or not checked**
   - **Next step:** the one thing to start with next time

Do not commit, push, publish or delete anything as part of wrapping up.
