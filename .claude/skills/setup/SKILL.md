---
name: setup
description: Install the Claude Code starter kit on this Mac. Interviews the person, previews every change, then installs house rules, safety settings and four skills. Use when they say "set me up", "install the kit", "start", or "remove the kit".
---

# Set up the starter kit

The person is probably new to Claude Code and may not write code. Use plain words. Explain any technical term the first time you use it, in half a sentence.

## 1. Say what will happen

Tell them, in three or four short bullets:

- You will ask five quick questions.
- You will show them their house rules before saving anything.
- The kit adds files in `~/.claude`, the folder where Claude Code keeps its settings. Existing files are backed up first.
- It can be removed later by opening this folder and saying "remove the kit".

## 2. Interview

Ask with the AskUserQuestion tool if you have it, otherwise one question at a time in chat. They can skip any question.

1. What should I call you?
2. What do you mostly want help with? (documents and research, organizing files, a website or small app, spreadsheets and numbers)
3. How should I explain things? (short, or step by step)
4. Which folders or files should I never change? (for example family photos or tax records)
5. Is there anything I should never write or do for you? (words you dislike, topics to keep private)

If they name folders or files in question 4, tell them plainly: this is an instruction Claude follows, not a lock. Nothing on the Mac enforces it, so they should keep a backup and not open Claude Code in those folders.

Do not ask for passwords, account numbers, addresses, or anything else sensitive. If they offer some, leave it out of the file and say why: this file is plain text, and Claude reads it in every session.

## 3. Draft the house rules

Read `kit/CLAUDE.template.md`. Replace every `{{PLACEHOLDER}}` with their answers, in their own words. If they skipped a question, delete that line. Never invent a preference.

Show the finished text and ask if they want changes. Do not save it until they say yes.

## 4. Preview, then install

1. Save the approved text to `my-rules.md` in this folder.
2. Run `bash install.sh --dry-run` and explain the result in plain words.
3. Ask for a yes.
4. Run `bash install.sh --rules my-rules.md`.

If `~/.claude/CLAUDE.md` already exists, the installer leaves it alone and says so. In that case, read both files, show which rules would be new, and add only the ones they approve.

If the installer reports an error, show it as it is, say what it means, and stop. Do not work around it by editing `~/.claude` by hand.

## 5. Check it and hand over

Run `bash install.sh --check` and report the result. Then tell them:

- Start a new session so everything loads.
- The four things to type: `/new-project`, `/plan-first`, `/vet-code`, `/wrap-up`.
- Pick a first project from `START-HERE.html`, and type `/new-project` to make a folder for it.

## Removing the kit

If they ask to remove it, explain that `bash install.sh --uninstall` removes the kit's skills, guard and safety rules and keeps their house rules file. Run it after they say yes.
