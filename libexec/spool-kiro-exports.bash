source libexec/constants.bash
source libexec/options.bash
source libexec/spool-exports.bash

function __spool_kiro_exports {
  parse_options "$@" || return 1
  shopt -s nullglob
  local chat_logs=( "${HOME}/Downloads/"*.kiro.session.json )
  # Workaround for jqlang/jq#3597.
  # See `spool-kagi-assistant-exports.bash` for details.
  # Remove this workaround once jq version 1.8.3 or higher has been
  # released and has landed on extra.
  __spool_exports \
    'include "spool-kiro-exports"; include "llm-friendly-names";' \
    '.kiro.session.json' \
    "${chat_logs[@]}"
}

export -f __spool_kiro_exports
