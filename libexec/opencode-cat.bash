source libexec/constants.bash
source libexec/options.bash

function __opencode_cat {
  parse_options "$@" || return 1

  # OpenCode’s agent session export format, produced by
  # `opencode export` (V1) and `opencode session export` (V2).
  # Schemas maintained by OpenCode (Anomaly) as TS structs.
  # shellcheck disable=SC2016  # jq filter, not bash expansions
  local filter='
    if any(.messages[]; has("info")) then

      # OpenCode session schema v1 (opencode v1.x)
      #
      # Legacy agent session format as produced by the `opencode export`
      # subcommand in OpenCode v1. Schema maintained as an
      # `{ info, parts }` TS struct named `MessageV2.WithParts`.
      # See also:
      # - <https://github.com/anomalyco/opencode/blob/v1.18.31/packages/schema/src/v1/session.ts#L493-L500>
      #
      .messages[] | .info as $info | .parts[]
      | select(.type == "text") | { $info, texts: [.text] }
    else

      # OpenCode session schema v2 (opencode v2.x)
      #
      # Flat `Session.Message.Info` union discriminated by `.type`.
      # See also:
      # - <https://opencode.ai/v2/openapi.json>
      # - <https://github.com/anomalyco/opencode/blob/v2.0.8/packages/schema/src/session-message.ts#L308-L319>
      #
      .messages[]
      | (
          if .type == "assistant" then [.content[] | select(.type == "text") | .text]
          elif .type == "user" then [.text]
          else empty
          end
        ) as $texts
      | { info: { role: .type }, $texts }
    end'
  jq -r "${filter}${__RENDER}" "$@"
}

export -f __opencode_cat
