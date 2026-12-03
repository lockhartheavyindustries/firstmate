#!/usr/bin/env bash
# usage: run-selected.sh <worktree> <test>...
WT=$1; shift
src="$WT/tests/fm-supervision-host-hook.test.sh"
body=$(sed '/^fm_test_run \\/,$d' "$src")
cd "$WT/tests"
# shellcheck disable=SC1090
eval "$(printf '%s\n' "$body" | sed "s#\$(dirname \"\${BASH_SOURCE\[0\]}\")#$WT/tests#")"
fm_test_run "$@"
