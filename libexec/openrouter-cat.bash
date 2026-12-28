source libexec/constants.bash
source libexec/options.bash

function __openrouter_cat {
  parse_options "$@" || return 1
  jq -r -L "${__LIBEXEC}" -f "${__LIBEXEC}/openrouter-cat.jq" "$@"
}

export -f __openrouter_cat
