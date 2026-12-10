#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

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

PR_RETURN_ERROR_SYMBOL='%'
PR_RETURN_SUCCESS_SYMBOL='%'
run_hooks 1
assert_match '%' "$(plain "$pr_return")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_return" | grep -c '%{')" 'a literal % does not open a prompt escape'

harness_finish
