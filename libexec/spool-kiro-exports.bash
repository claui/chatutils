source libexec/constants.bash
source libexec/options.bash
source libexec/spool-exports.bash

function __spool_kiro_exports {
  parse_options "$@" || return 1
  shopt -s nullglob
  local chat_logs=( "${HOME}/Downloads/"*.kiro.session.json )
  __spool_exports 'include "spool-kiro-exports";' '.kiro.session.json' "${chat_logs[@]}"
}

export -f __spool_kiro_exports
