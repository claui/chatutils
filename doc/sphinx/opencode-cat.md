# opencode-cat

## Synopsis

**opencode-cat** [*OPTION*]... [*FILE*]...

## Description

Reads OpenCode agent session exports and prints user and assistant
messages as plain text. Both schema versions are supported and
detected automatically per file:

- v1, as produced by `opencode export` (OpenCode v1.x): each text part
  is printed as its own block; non-text parts are omitted.
- v2, as produced by `opencode session export` (OpenCode v2.x): text
  parts of assistant messages are joined; other record types (system,
  synthetic, idle, and the like) are omitted.

Empty text parts are dropped, and messages left without text are
skipped. Each message is printed as a `==== <role>:` banner, its text,
and a separator line of 80 `=` characters.

With no *FILE*, reads standard input. Multiple files are processed in
the order given.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Examples

```shell
opencode session export | opencode-cat
```

## See also

kagi-assistant-cat(1), kiro-cat(1), llama-cat(1), openrouter-cat(1)
