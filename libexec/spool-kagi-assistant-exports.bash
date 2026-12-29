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
  # Workaround for jqlang/jq#3597: add the transitive closure of the
  # include tree (`include "llm-friendly-names";`).
  # Remove this workaround once jq version 1.8.3 or higher has been
  # released and has landed on extra.
  # See also:
  # - https://github.com/jqlang/jq/issues/3597
  # - https://github.com/jqlang/jq/issues/3636
  __spool_exports \
    'include "spool-kagi-assistant-exports"; include "llm-friendly-names";' \
    '.kagi-assistant.session.json' \
    "${chat_logs[@]}"
}

export -f __spool_kagi_assistant_exports
