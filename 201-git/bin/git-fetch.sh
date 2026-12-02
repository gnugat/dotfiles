#!/usr/bin/env bash
# File: /201-git/bin/git-fetch.sh
# ──────────────────────────────────────────────────────────────────────────────
# Fetches with prune, then removes local branches tracking deleted remotes.
#
# Usage:
#
# ```shell
# git-fetch.sh
# ```
#
# This command:
# 1. Runs `git fetch -p` to prune remote tracking branches
# 2. Finds local branches whose upstream has been deleted (marked as "gone")
# 3. Removes their worktree, if any (unless it has uncommitted changes)
# 4. Removes those local branches
#
# The current worktree is left alone.
# ──────────────────────────────────────────────────────────────────────────────

echo "Fetching and pruning remote tracking branches..."
git fetch -p

echo "Removing local branches tracking deleted remotes..."
# Worktree's top folder
_GIT_FETCH_ROOT=$(git rev-parse --show-toplevel)

# List local branches in the following format:
# - `%(upstream:track)`: flag to compare against upstream (``, `[gone]`, `[ahead 2]`, etc)
# - `%09`: tab as separator between the fields
# - `%(refname:short)`: branch name (no `refs/heads/` nonsense as the prefix)
# - `%09`: another tab
# - `%(worktreepath)`: path to the checked out worktree, is empty if the branch isn't checked out
#
# For example:
#
# ```
# main ~/code/app
# [gone] feature-x ~/code/app-feature-x
# [ahead 1] wip 
# ```
#
# We then use awk to only keep branches flagged as `[gone]`
# And finally split the branch name in 3: flag, branch name, worktree path
git for-each-ref --format='%(upstream:track)%09%(refname:short)%09%(worktreepath)' refs/heads \
    | awk -F'\t' '$1 == "[gone]"' \
    | while IFS=$'\t' read -r _ _GIT_FETCH_BRANCH _GIT_FETCH_WORKTREE; do
        # if the branch is checked out in the worktree we're running from, skip it
        [ "$_GIT_FETCH_WORKTREE" = "$_GIT_FETCH_ROOT" ] && continue
        # if the branch is checked out in a worktree, then remove worktree (if that fails, e.g. uncommitted changes, keep the branch)
        [ -n "$_GIT_FETCH_WORKTREE" ] && { git worktree remove "$_GIT_FETCH_WORKTREE" || continue; }
        # delete the branch
        git branch -D "$_GIT_FETCH_BRANCH"
    done
