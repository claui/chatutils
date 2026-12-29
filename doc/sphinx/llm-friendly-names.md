# llm-friendly-names

## Description

`llm-friendly-names.json` maps model slugs to the human-friendly model
names that the `spool-*-exports` tools use when filing imported
conversations into the chats repository.

Each file is a single JSON object whose keys are model slugs and whose
values are the friendly names to display, for example:

```json
{
  "claude-opus-5": "Claude Opus 5",
  "qwen4-max": "Qwen4 Max"
}
```

A slug with no mapping passes through unchanged. A `null` model — for
example one that has been sunset — is filed as `Unknown model`.

## Precedence

The tools read every existing file below and merge them into a single
map, listed from lowest to highest priority. Where the same slug appears
in more than one file, the value from the higher-priority file wins.
Files that do not exist, or whose contents are not a JSON object, are
ignored.

1. `/usr/share/chatutils/llm-friendly-names.json` — vendor defaults
2. `/etc/chatutils/llm-friendly-names.json` — system-wide overrides
3. `$XDG_CONFIG_HOME/chatutils/llm-friendly-names.json` — per-user
   overrides, falling back to
   `~/.config/chatutils/llm-friendly-names.json` when `XDG_CONFIG_HOME`
   is unset

## Examples

Override a model name for your user only:

```shell
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/chatutils"
cat > "${XDG_CONFIG_HOME:-$HOME/.config}/chatutils/llm-friendly-names.json" <<'JSON'
{ "qwen4-max": "My Favorite Model" }
JSON
```

## See also

spool-kagi-assistant-exports(1), spool-kiro-exports(1), spool-opencode-exports(1), spool-openrouter-exports(1)
