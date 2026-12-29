# spool-kagi-assistant-exports

## Synopsis

**spool-kagi-assistant-exports** [*OPTION*]...

## Description

Imports exported Kagi Assistant conversations into the local chats
repository. Kagi names each export just `<TITLE>.json`, so the tool
sniffs every `~/Downloads/*.json` file and imports only those that match
the Kagi Assistant export format. It moves each matching file into
`~/.local/share/chats`, filing it under a `YYYY-MM` subdirectory and
naming it `YYYY-MM-DD – MODEL (TITLE).kagi-assistant.session.json`. The
date and title are read from the export’s conversation metadata, and the
model is the most frequent assistant model (mapped to a short name).
Kagi sets the model name to `null` once a model has been sunset; such
conversations are filed as `Unknown model`. A desktop notification is
sent for each imported conversation.

The chats repository must be on its `main` branch; otherwise the tool
fails and leaves the exports in place.

This tool is normally **invoked by the `spool-kagi-assistant-exports.path`
systemd user unit**, which watches `~/Downloads` for new JSON files and
starts `spool-kagi-assistant-exports.service` automatically. Running it
by hand is possible but unusual.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Systemd unit

Enable the watcher for your user with:

```shell
systemctl --user enable --now spool-kagi-assistant-exports.path
```

Creating `~/Downloads/.systemd-ignore-path` temporarily disables the
watcher (a manual kill switch).

## See also

spool-kiro-exports(1), spool-opencode-exports(1), spool-openrouter-exports(1), kagi-assistant-cat(1), llm-friendly-names(5)
