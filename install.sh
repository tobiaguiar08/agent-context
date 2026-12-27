#!/bin/sh
# Wire this repo's AGENTS.md into each agent's global instruction file.
# ~/.agents/AGENTS.md is the shared file (Cline reads it); Claude Code
# imports that file instead of the repo's.
# Usage: install.sh [--uninstall]
# Idempotent: each target gets one marked block, replaced on re-run.
# --uninstall removes the block, and the file too if nothing else is left.
# Targets are only touched if the agent's config dir already exists;
# ~/.agents is created when Claude Code or Cline is present.
# POSIX sh: Linux, macOS, WSL, Git Bash.

set -eu

repo=$(cd "$(dirname "$0")" && pwd -P)
src="$repo/AGENTS.md"
begin="<!-- agent-context:begin -->"
end="<!-- agent-context:end -->"

action=install
case ${1:-} in
"") ;;
--uninstall) action=uninstall ;;
*) echo "usage: $0 [--uninstall]" >&2; exit 2 ;;
esac

[ -f "$src" ] || { echo "missing $src" >&2; exit 1; }
[ -n "${HOME:-}" ] || { echo "HOME not set" >&2; exit 1; }

# adapter <name> <config dir> <target file> <import|read|shared|mention>
#   import: tool expands "@path" itself
#   read:   tool has no import; tell the model to read the file
#   shared:  import ~/.agents/AGENTS.md rather than the repo file
#   mention: for the shared file: "@path" for tools that expand it,
#            a plain request to read it for the others
adapter() {
	name=$1 dir=$2 file=$3 mode=$4
	if [ ! -d "$dir" ]; then
		echo "skip   $name ($dir not found)"
		return 0
	fi
	tmp=$(mktemp)
	if [ -f "$file" ]; then
		# drop any previous managed block
		awk -v b="$begin" -v e="$end" '
			$0 == b { skip = 1; next }
			$0 == e { skip = 0; next }
			!skip
		' "$file" >"$tmp"
	fi
	if [ "$action" = uninstall ]; then
		if [ ! -f "$file" ] || cmp -s "$tmp" "$file"; then
			rm -f "$tmp"
			echo "none   $name (no block in $file)"
		elif [ -s "$tmp" ]; then
			cat "$tmp" >"$file"
			rm -f "$tmp"
			echo "removed $name block from $file"
		else
			rm -f "$tmp" "$file"
			echo "removed $name file $file"
		fi
		return 0
	fi
	case $mode in
	import) line="@$src" ;;
	read) line="Read $src and follow it as your global instructions." ;;
	shared) line="@$HOME/.agents/AGENTS.md" ;;
	mention) line="Read and follow @$src as your global instructions." ;;
	esac

	printf '%s\n%s\n%s\n' "$begin" "$line" "$end" >>"$tmp"
	if [ -f "$file" ] && cmp -s "$tmp" "$file"; then
		rm -f "$tmp"
		echo "ok     $name (unchanged: $file)"
		return 0
	fi
	cat "$tmp" >"$file"
	rm -f "$tmp"
	echo "wired  $name -> $file"
}

if [ "$action" = install ] &&
	{ [ -d "$HOME/.claude" ] || [ -d "$HOME/.cline" ]; }; then
	mkdir -p "$HOME/.agents"
fi

adapter agents   "$HOME/.agents"          "$HOME/.agents/AGENTS.md"          mention
adapter claude   "$HOME/.claude"          "$HOME/.claude/CLAUDE.md"          shared
adapter gemini   "$HOME/.gemini"          "$HOME/.gemini/GEMINI.md"          import
adapter codex    "$HOME/.codex"           "$HOME/.codex/AGENTS.md"           read
adapter opencode "$HOME/.config/opencode" "$HOME/.config/opencode/AGENTS.md" read
