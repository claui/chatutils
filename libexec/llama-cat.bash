source libexec/constants.bash
source libexec/options.bash

function __llama_cat {
  parse_options "$@" || return 1

  # llama.cpp web UI conversation export format. Top-level
  # `{ conv, messages }` object whose `.messages[]` carry a plain-string
  # `.content`. Unlike the other *-cat tools, every message is printed
  # verbatim, without filtering empty or non-string content.
  jq -r '
    .messages
    | map("==== \(.role):\n\(.content)\n\n\(80*"=")\n\n")
    | .[]' "$@"
}

export -f __llama_cat
