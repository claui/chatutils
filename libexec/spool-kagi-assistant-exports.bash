source libexec/constants.bash
source libexec/options.bash
source libexec/spool-exports.bash

function __spool_kagi_assistant_exports {
  parse_options "$@" || return 1
  shopt -s nullglob
  # Kagi names each export just "<title>.json", so unlike the other
  # spool tools we must sniff every candidate before importing it.
  local candidate chat_logs=()
  for candidate in "${HOME}/Downloads/"*.json; do
    if jq -e -L "${__LIBEXEC}" \
        'include "spool-kagi-assistant-exports"; is_kagi_assistant_export' \
        "${candidate}" >/dev/null 2>&1; then
      chat_logs+=( "${candidate}" )
    fi
  done
  __spool_exports 'include "spool-kagi-assistant-exports";' '.kagi-assistant.session.json' "${chat_logs[@]}"
}

export -f __spool_kagi_assistant_exports
