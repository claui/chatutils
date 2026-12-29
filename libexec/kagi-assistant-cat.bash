source libexec/constants.bash
source libexec/options.bash

function __kagi_assistant_cat {
  parse_options "$@" || return 1
  jq -r -L "${__LIBEXEC}" -f "${__LIBEXEC}/kagi-assistant-cat.jq" "$@"
}

export -f __kagi_assistant_cat
