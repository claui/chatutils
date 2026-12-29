# spool-opencode-exports

## Synopsis

**spool-opencode-exports** [*OPTION*]...

## Description

Imports exported OpenCode agent sessions into the local chats
repository. It moves every `/tmp/session-*-*-*-*-*.json` file into
`~/.local/share/chats`, filing each under a `YYYY-MM` subdirectory and
naming it `YYYY-MM-DD – MODEL (TITLE).opencode.session.json`. The date
is the earliest user message timestamp, the model is the most frequent
assistant model (mapped to a short name), and the title is read from
the session info. A desktop notification is sent for each imported
conversation.

The chats repository must be on its `main` branch; otherwise the tool
fails and leaves the exports in place.

This tool is normally **invoked by the `spool-opencode-exports.path`
systemd user unit**, which watches `/tmp` for new OpenCode exports and
starts `spool-opencode-exports.service` automatically. Running it by
hand is possible but unusual.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Systemd unit

Enable the watcher for your user with:

```shell
systemctl --user enable --now spool-opencode-exports.path
```

Creating `/tmp/.systemd-ignore-path` temporarily disables the watcher
(a manual kill switch).

## See also

spool-kagi-assistant-exports(1), spool-kiro-exports(1), spool-openrouter-exports(1), opencode-cat(1), llm-friendly-names(5)
