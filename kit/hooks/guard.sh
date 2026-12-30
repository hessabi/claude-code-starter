#!/bin/bash
# Runs before every terminal command Claude wants to use.
# Blocks a few commands that can wipe a Mac, and asks first about a few risky ones.
# It is a seat belt for honest mistakes. It is not a security wall.
# Uses only tools that come with macOS. Reads nothing but the command, and sends nothing anywhere.

decide() { # $1 = deny or ask, $2 = reason (plain text, no quotes)
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
  exit 0
}

command_text=$(/usr/bin/plutil -extract tool_input.command raw -o - - 2>/dev/null) ||
  decide ask "Starter kit guard could not read this command, so please check it yourself."

# Treat line breaks as command separators, and drop quotes so "~/Documents" and ~/Documents look alike.
text=$(printf '%s' "$command_text" | /usr/bin/tr '\n' ';' | /usr/bin/tr -d "\"'")
has() { printf '%s' "$text" | /usr/bin/grep -Eq -- "$1"; }

start='(^|[;&|(/[:space:]])'
end='([[:space:];&|)]|$)'
home_dir=$(printf '%s' "$HOME" | /usr/bin/sed 's/\./\\./g')
home="(~|\\\$HOME|\\\$\\{HOME\\}|$home_dir)"
personal='(Documents|Desktop|Downloads|Pictures|Movies|Music|Library|Applications)'

if has "${start}rm[[:space:]]" && has '[[:space:]](-[a-zA-Z]*[rR]|--recursive)'; then
  if has "[[:space:]](/|/\\*|/(Users|System|Library|Applications|Volumes)/?\\*?|$home/?\\*?|$home/$personal/?\\*?)$end"; then
    decide deny "Blocked by the starter kit guard: this would delete a whole system or personal folder. Name the exact files instead."
  fi
fi

if has "${start}diskutil[[:space:]]+(erase|partition|apfs[[:space:]]+delete)" || has "${start}(mkfs|newfs)" || has 'of=/dev/r?disk'; then
  decide deny "Blocked by the starter kit guard: this can erase a disk."
fi

if has "(curl|wget)[[:space:]].*\\|[[:space:]]*(sudo[[:space:]]+)?(/bin/)?(ba|z)?sh$end"; then
  decide ask "This downloads a script and runs it straight away. Only say yes if you trust where it comes from."
fi

if has "${start}git[[:space:]].*push.*[[:space:]](--force|--force-with-lease|-f)"; then
  decide ask "This force-pushes, which can overwrite work on GitHub."
fi

if has "${start}git[[:space:]]+-.*[[:space:]]push$end"; then
  decide ask "This uploads your work to GitHub."
fi

if has "${start}find[[:space:]].*(-delete|-exec[[:space:]]+rm)"; then
  decide ask "This deletes every file a search finds. Ask to see the list first."
fi

exit 0
