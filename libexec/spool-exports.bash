# Shared implementation for the spool-*-exports tools.
#
# Each tool moves freshly exported chat transcripts from a spool
# directory into the local chats repository, naming them by date,
# model and title. The per-tool .bash files gather the matching
# transcripts and delegate the import loop to __spool_exports.

source libexec/constants.bash
source libexec/llm-friendly-names.bash

# __spool_exports <jq-include> <target-suffix> <chat-log>...
#
# <jq-include> is a jq `include` statement naming the tool’s .jq
# module, which must define `created_date`, `model_name` and `title`.
# <target-suffix> is appended to the destination file name, e.g.
# `.kiro.session.json`.
function __spool_exports {
  local jq_include="$1" target_suffix="$2"
  shift 2

  local chats_repo="${HOME}/.local/share/chats"

  set -x

  # Fail if we’re not on the main branch
  [[ "$(git -C "${chats_repo}" symbolic-ref -q HEAD)" == "refs/heads/main" ]]

  cd "${chats_repo}" || return

  local chat_log date model_name title target_path event_text
  for chat_log in "$@"; do
    sleep 1
    date="$(jq -r -L "${__LIBEXEC}" "${jq_include} created_date" "${chat_log}")"
    model_name="$(jq -r -L "${__LIBEXEC}" "${jq_include} model_name" "${chat_log}")"
    title="$(jq -r -L "${__LIBEXEC}" "${jq_include} title" "${chat_log}")"
    echo "Model short name is: ${model_name}"
    echo "Conversation title is: ${title}"
    mkdir -p "${date%-*}"
    target_path="${date%-*}/${date} – ${model_name} (${title})${target_suffix}"
    if [[ -e "${target_path}" ]]; then
      event_text="${model_name} conversation updated"
    else
      event_text="New ${model_name} conversation added"
    fi
    mv -v "${chat_log}" "${target_path}"
    # shellcheck disable=SC1111  # Curly quotes are intentional
    notify-send "Import successful" "${event_text}: “${title}”"
  done
}

export -f __spool_exports
