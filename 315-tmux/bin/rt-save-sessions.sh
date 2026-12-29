#!/usr/bin/env bash
# File: /315-tmux/bin/rt-save-sessions.sh
# ──────────────────────────────────────────────────────────────────────────────
# RipTide - Saves tmux sessions, to restore them after a reboot.
#
# Usage:
#
# ```shell
# rt-save-sessions.sh
# ```
#
# Saves in `~/.local/state/riptide/sessions.tsv` one line per window, with:
# session name, window index, window name, active flag, Claude session ID, path.
#
# The Claude session ID is the one running in the window.
# If there are none, then it's `none`, except for windows named `ai`:
# these get the latest Claude session from their directory.
#
# Only the first pane of each window is saved (the others are reported).
#
# See `rt-restore-sessions.sh` to restore them.
# ──────────────────────────────────────────────────────────────────────────────

set -euo pipefail

_RT_STATE="${XDG_STATE_HOME:-${HOME}/.local/state}/riptide/sessions.tsv"
_RT_TAB=$'\t'

## Prints the ID of the Claude session running in the given tmux pane (e.g. `%83`)
_rt_claude_session_in_pane() {
    local file pid
    for file in "${HOME}/.claude/sessions"/*.json; do
        [ -f "$file" ] || continue
        pid=$(basename "$file" .json)
        kill -0 "$pid" 2>/dev/null || continue
        jq -r --arg pane "$1" \
            'select(((.tmux // "") | split(".") | last) == $pane) | .sessionId' "$file"
    done | head -n 1
}

## Prints the ID of the Claude session with the most recent message in the given directory
_rt_latest_claude_session() {
    local dir file last
    dir="${HOME}/.claude/projects/$(printf '%s' "$1" | sed 's/[^a-zA-Z0-9]/-/g')"
    for file in "$dir"/*.jsonl; do
        [ -f "$file" ] || continue
        last=$(tail -n 200 "$file" | jq -r '.timestamp // empty' | sort | tail -n 1)
        [ -z "$last" ] || printf '%s\t%s\n' "$last" "$(basename "$file" .jsonl)"
    done | sort | tail -n 1 | cut -f 2
}

_RT_FORMAT="#{session_name}${_RT_TAB}#{window_index}${_RT_TAB}#{window_name}${_RT_TAB}#{window_active}"
_RT_FORMAT="${_RT_FORMAT}${_RT_TAB}#{pane_id}${_RT_TAB}#{pane_index}${_RT_TAB}#{pane_current_path}"
_RT_PANES=$(tmux list-panes -a -F "${_RT_FORMAT}")

mkdir -p "$(dirname "${_RT_STATE}")"
_RT_TMP=$(mktemp "${_RT_STATE}.XXXXXX")

_RT_PREVIOUS=""
while IFS="${_RT_TAB}" read -r session index name active pane_id pane_index path; do
    if [ "${_RT_PREVIOUS}" = "$session:$index" ]; then
        echo "Not saved: extra pane $pane_index in $session:$index ($name)" >&2
        continue
    fi
    _RT_PREVIOUS="$session:$index"

    claude_session=$(_rt_claude_session_in_pane "$pane_id")
    if [ -z "$claude_session" ] && [ "$name" = "ai" ]; then
        claude_session=$(_rt_latest_claude_session "$path")
    fi

    printf '%s\t%s\t%s\t%s\t%s\t%s\n' \
        "$session" "$index" "$name" "$active" "${claude_session:-none}" "$path" >> "${_RT_TMP}"
done <<< "${_RT_PANES}"

[ ! -f "${_RT_STATE}" ] || cp "${_RT_STATE}" "${_RT_STATE}.bak"
mv "${_RT_TMP}" "${_RT_STATE}"

column -t -s "${_RT_TAB}" "${_RT_STATE}"
