source libexec/constants.bash
source libexec/options.bash

function __kiro_cat {
  parse_options "$@" || return 1

  # Kiro CLI session export format (kiro-session-export-v1)
  #
  # Internal, undocumented chat transcript format exported by the
  # Kiro CLI. No known published schema. Top-level
  # `{ format, metadata, log_entries }` object whose `.log_entries[]`
  # are `{ kind, version, data }` records with kind "Prompt" (user
  # turn), "AssistantMessage" or "ToolResults". Message parts live in
  # `.data.content[]` as `{ kind, data }` pairs with part kinds "text"
  # (data is a plain string), "thinking", "toolUse" and "toolResult".
  local filter='
    .log_entries[]
    | select(.kind == "Prompt" or .kind == "AssistantMessage")
    | {
        info: { role: (if .kind == "Prompt" then "user" else "assistant" end) },
        texts: [.data.content[]? | select(.kind? == "text") | .data]
      }'
  jq -r "${filter}${__RENDER}" "$@"
}

export -f __kiro_cat
