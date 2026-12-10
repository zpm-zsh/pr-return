#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_RETURN_SUCCESS_SYMBOL:='✓'}
: ${PR_RETURN_ERROR_SYMBOL:='✗'}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

typeset -g pr_return=''

function _pr_return() {
  local RETVAL=$?

  if [[ $RETVAL == 0 ]]; then
    pr_return=" %{${c[green]}${c[bold]}%}${PR_RETURN_SUCCESS_SYMBOL//\%/%%}%{${c[reset]}%}"
  else
    pr_return=" %{${c[red]}${c[bold]}%}${PR_RETURN_ERROR_SYMBOL//\%/%%}%{${c[reset]}%}"
  fi
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_return
_pr_return
