source libexec/constants.bash
source libexec/options.bash
source libexec/spool-exports.bash

function __spool_openrouter_exports {
  parse_options "$@" || return 1
  shopt -s nullglob
  local chat_logs=( "${HOME}/Downloads/OpenRouter Chat "*.json )
  __spool_exports 'include "spool-openrouter-exports";' '.openrouter.json' "${chat_logs[@]}"
}

export -f __spool_openrouter_exports
