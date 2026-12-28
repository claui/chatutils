source libexec/constants.bash
source libexec/options.bash
source libexec/spool-exports.bash

function __spool_opencode_exports {
  parse_options "$@" || return 1
  shopt -s nullglob
  local chat_logs=( /tmp/session-*-*-*-*-*.json )
  __spool_exports 'include "spool-opencode-exports";' '.opencode.session.json' "${chat_logs[@]}"
}

export -f __spool_opencode_exports
