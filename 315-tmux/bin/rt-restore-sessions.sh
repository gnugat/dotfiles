#!/usr/bin/env bash
# File: /315-tmux/bin/rt-restore-sessions.sh
# ──────────────────────────────────────────────────────────────────────────────
# RipTide - Restores the tmux sessions saved by `rt-save-sessions.sh`.
#
# Usage:
#
# ```shell
# rt-restore-sessions.sh
# tmux attach
# ```
#
# Recreates sessions with their windows (same names, indexes and directories),
# and resumes the Claude session each window had.
#
# Sessions that already exist are skipped.
# ──────────────────────────────────────────────────────────────────────────────

set -euo pipefail

_RT_STATE="${XDG_STATE_HOME:-${HOME}/.local/state}/riptide/sessions.tsv"
_RT_TAB=$'\t'
_RT_SHELL="${SHELL:-/bin/zsh}"

if [ ! -f "${_RT_STATE}" ]; then
    echo "No sessions saved in ${_RT_STATE}" >&2
    exit 1
fi

## tmux.conf has a `session-created` hook which opens the default windows:
## it's turned off while restoring, and put back on exit.
## Note: `start-server` also loads tmux.conf, when no server is running yet.
_RT_HOOK=$(tmux start-server \; show-options -gv session-created)
_rt_put_hook_back() {
    [ -z "${_RT_HOOK}" ] || tmux set-hook -g session-created "${_RT_HOOK}"
}
trap _rt_put_hook_back EXIT

_RT_CURRENT=""
_RT_SKIPPED=""
while IFS="${_RT_TAB}" read -r session index name active claude_session path <&3; do
    [ "$session" != "${_RT_SKIPPED}" ] || continue
    if [ ! -d "$path" ]; then
        echo "Missing directory, using ${HOME} instead: $path" >&2
        path="${HOME}"
    fi

    ## Claude is started as the window's command, as keys sent to a shell that's
    ## still starting get lost. A normal shell replaces it when it exits.
    command=()
    if [ "$claude_session" != "none" ]; then
        command=("${_RT_SHELL}" -lic "claude --resume $claude_session; exec ${_RT_SHELL} -l")
    fi

    if [ "$session" != "${_RT_CURRENT}" ]; then
        if tmux has-session -t "=$session" 2>/dev/null; then
            echo "Skipped, already exists: $session"
            _RT_SKIPPED="$session"
            continue
        fi
        _RT_CURRENT="$session"

        window=$(tmux start-server \; set-hook -gu session-created \; \
            new-session -d -P -F '#{window_id}' -s "$session" -n "$name" -c "$path" \
            ${command[@]+"${command[@]}"})
        if [ "$(tmux display-message -p -t "$window" '#{window_index}')" != "$index" ]; then
            tmux move-window -s "$window" -t "=$session:$index"
        fi
        echo "Restored: $session"
    else
        window=$(tmux new-window -d -P -F '#{window_id}' -t "=$session:$index" -n "$name" -c "$path" \
            ${command[@]+"${command[@]}"})
    fi

    [ "$active" != 1 ] || tmux select-window -t "$window"
done 3< "${_RT_STATE}"
