# spool-kiro-exports

## Synopsis

**spool-kiro-exports** [*OPTION*]...

## Description

Imports exported Kiro chat transcripts into the local chats
repository. It moves every `~/Downloads/*.kiro.session.json` file into
`~/.local/share/chats`, filing each under a `YYYY-MM` subdirectory and
naming it `YYYY-MM-DD – MODEL (TITLE).kiro.session.json`, where the
date, model short name and title are read from the export’s metadata.
A desktop notification is sent for each imported conversation.

The chats repository must be on its `main` branch; otherwise the tool
fails and leaves the exports in place.

This tool is normally **invoked by the `spool-kiro-exports.path`
systemd user unit**, which watches `~/Downloads` for new Kiro exports
and starts `spool-kiro-exports.service` automatically. Running it by
hand is possible but unusual.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Systemd unit

Enable the watcher for your user with:

```shell
systemctl --user enable --now spool-kiro-exports.path
```

Creating `~/Downloads/.systemd-ignore-path` temporarily disables the
watcher (a manual kill switch).

## See also

spool-kagi-assistant-exports(1), spool-opencode-exports(1), spool-openrouter-exports(1), kiro-cat(1), llm-friendly-names(5)
