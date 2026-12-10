#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

# run_hooks clobbers $? before the first hook; run the hooks with a given exit status instead.
run_hooks_status() {
  local rc=$1 f
  for f in $precmd_functions; do
    (exit $rc)
    "$f"
  done
}

load_plugin colors
load_plugin pr-return

run_hooks_status 0
assert_eq ' ✓' "$(plain "$pr_return")" 'success shows the default symbol'

run_hooks_status 1
assert_eq ' ✗' "$(plain "$pr_return")" 'error shows the default symbol'

PR_RETURN_ERROR_SYMBOL='E'
run_hooks_status 1
assert_eq ' E' "$(plain "$pr_return")" 'PR_RETURN_ERROR_SYMBOL set after load'

PR_RETURN_SUCCESS_SYMBOL='OK'
run_hooks_status 0
assert_eq ' OK' "$(plain "$pr_return")" 'PR_RETURN_SUCCESS_SYMBOL set after load'

harness_finish
