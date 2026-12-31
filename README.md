# Claude Code Starter

A small, careful setup for your first week with Claude Code on a Mac. No coding needed.

Most starter kits hand you a hundred skills. This one gives you a short set of house rules, a few safety checks, and four skills, taken from a setup used every day and rewritten so anyone can use it.

## Set it up

You need a Mac and a paid Claude plan (Claude Code is not in the free plan).

1. Install the [Claude desktop app](https://claude.ai/claude-code/desktop-download?platform=mac) and sign in.
2. On this page, click the green **Code** button, then **Download ZIP**. Double-click the file to unzip it.
3. In the Claude app, open the **Code** tab. Under the message box, choose **Local**, then **Open folder…**, and pick the unzipped folder.
4. Type `/setup` and press Enter.

Claude asks five quick questions, shows you every change, and installs only after you say yes.

Then open `START-HERE.html` from the folder. It has your first projects, the habits that matter, and what to do when something goes wrong.

## What you get

| Part | What it does |
|---|---|
| **House rules** | A plain-text file Claude reads every session: what to call you, be brief, don't make things up, ask before deleting, where files go |
| **Safety checks** | Asks before deleting files or uploading code. Blocks reading common password and key files. Stops a few commands that could wipe your Mac |
| `/new-project` | Make a tidy folder for a new project, with a notes file Claude reads each session |
| `/plan-first` | Agree on a one-minute plan before a bigger task |
| `/vet-code` | Check a skill, plugin or script from the internet before you install it |
| `/wrap-up` | End a session with notes, so the next one picks up where you left off |

[How memory works, where projects live, and habits worth having](docs/memory-and-habits.md)

[How to organize your CLAUDE.md files and keep them current](docs/claude-md-guide.md)

## Good to know

- **It only adds.** Existing settings, skills and house rules are kept, and your settings file is backed up first.
- **It stays on your Mac.** The installer and the guard download nothing and send nothing anywhere.
- **It is a seat belt, not a wall.** The checks catch common mistakes. They cannot catch every risky command, so read what Claude asks before you say yes. Keep a backup, such as Time Machine.
- **Mac only.** Windows and Linux are not supported by the installer.

To remove it, open this folder in Claude Code and say "remove the kit". Your house rules stay.

<details>
<summary>Using a terminal instead</summary>

```bash
bash install.sh --dry-run
```

```bash
cp kit/CLAUDE.template.md my-rules.md
```

Fill in every `{{BLANK}}` in `my-rules.md`, then:

```bash
bash install.sh --rules my-rules.md
```

```bash
bash install.sh --check
```

```bash
bash install.sh --uninstall
```

`bash tests/run.sh` tests the guard and installer in a throwaway folder.

</details>

## License

MIT. This is a personal project and is not affiliated with Anthropic.
