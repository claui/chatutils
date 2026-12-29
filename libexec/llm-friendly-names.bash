# Shared friendly-name map loading for the spool-*-exports tools.
#
# Collects the llm-friendly-names.json maps found in the locations below,
# listed from lowest to highest priority (a later file overrides an
# earlier one on conflicting slugs):
#
#   1. ../share/llm-friendly-names.json   (relative to libexec; source tree)
#   2. /usr/share/chatutils/llm-friendly-names.json
#   3. /etc/chatutils/llm-friendly-names.json
#   4. ${XDG_CONFIG_HOME:-$HOME/.config}/chatutils/llm-friendly-names.json
#
# The existing maps are exported, in that order, as a JSON array in
# CHATUTILS_LLM_FRIENDLY_NAMES. libexec/llm-friendly-names.jq performs the
# actual merge. This runs at source time so the map is available to every
# jq invocation, including direct module use in the test suite.

# Candidate map files, lowest priority first.
function __llm_friendly_names_files {
  printf '%s\n' \
    "${__LIBEXEC}/../share/llm-friendly-names.json" \
    '/usr/share/chatutils/llm-friendly-names.json' \
    '/etc/chatutils/llm-friendly-names.json' \
    "${XDG_CONFIG_HOME:-${HOME}/.config}/chatutils/llm-friendly-names.json"
}

# Emit the existing, object-shaped map files as a JSON array, in priority
# order. Nonexistent or non-object files are skipped.
function __llm_friendly_names_json {
  local files=() path
  while IFS= read -r path; do
    if [[ -f "${path}" ]] \
        && jq -e 'type == "object"' "${path}" >/dev/null 2>&1; then
      files+=( "${path}" )
    fi
  done < <(__llm_friendly_names_files)
  if (( ${#files[@]} == 0 )); then
    printf '[]\n'
  else
    jq -c -s '.' "${files[@]}"
  fi
}

CHATUTILS_LLM_FRIENDLY_NAMES="$(__llm_friendly_names_json)"
export CHATUTILS_LLM_FRIENDLY_NAMES

export -f __llm_friendly_names_files __llm_friendly_names_json
