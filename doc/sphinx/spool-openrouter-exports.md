# spool-openrouter-exports

## Synopsis

**spool-openrouter-exports** [*OPTION*]...

## Description

Imports exported OpenRouter Playground conversations into the local
chats repository. It moves every `~/Downloads/OpenRouter Chat *.json`
file into `~/.local/share/chats`, filing each under a `YYYY-MM`
subdirectory and naming it `YYYY-MM-DD – MODEL (TITLE).openrouter.json`.
The date is the earliest user message timestamp, the model is the most
frequent requested assistant model (resolved to a short name), and the
title is read from the export. A desktop notification is sent for each
imported conversation.

The chats repository must be on its `main` branch; otherwise the tool
fails and leaves the exports in place.

This tool is normally **invoked by the `spool-openrouter-exports.path`
systemd user unit**, which watches `~/Downloads` for new OpenRouter
exports and starts `spool-openrouter-exports.service` automatically.
Running it by hand is possible but unusual.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Systemd unit

Enable the watcher for your user with:

```shell
systemctl --user enable --now spool-openrouter-exports.path
```

Creating `~/Downloads/.systemd-ignore-path` temporarily disables the
watcher (a manual kill switch).

## See also

spool-kagi-assistant-exports(1), spool-kiro-exports(1), spool-opencode-exports(1), openrouter-cat(1), llm-friendly-names(5)
