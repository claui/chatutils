source libexec/constants.bash
source libexec/options.bash

function __kiro_cat {
  parse_options "$@" || return 1
  jq -r -L "${__LIBEXEC}" -f "${__LIBEXEC}/kiro-cat.jq" "$@"
}

export -f __kiro_cat
