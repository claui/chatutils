source libexec/constants.bash
source libexec/options.bash

function __opencode_cat {
  parse_options "$@" || return 1
  jq -r -L "${__LIBEXEC}" -f "${__LIBEXEC}/opencode-cat.jq" "$@"
}

export -f __opencode_cat
