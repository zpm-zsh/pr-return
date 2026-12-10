#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin pr-return

run_hooks 0
assert_eq ' ✓' "$(plain "$pr_return")" 'success shows the default symbol'

run_hooks 1
assert_eq ' ✗' "$(plain "$pr_return")" 'error shows the default symbol'

PR_RETURN_ERROR_SYMBOL='E'
run_hooks 1
assert_eq ' E' "$(plain "$pr_return")" 'PR_RETURN_ERROR_SYMBOL set after load'

PR_RETURN_SUCCESS_SYMBOL='OK'
run_hooks 0
assert_eq ' OK' "$(plain "$pr_return")" 'PR_RETURN_SUCCESS_SYMBOL set after load'

harness_finish
