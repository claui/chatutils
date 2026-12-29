# kagi-assistant-cat

## Synopsis

**kagi-assistant-cat** [*OPTION*]... [*FILE*]...

## Description

Reads Kagi Assistant conversation exports (format version 1) and prints
user and assistant messages as plain text. Model metadata and web search
references are omitted. Empty text parts are dropped, and messages left
without text are skipped.

Each message is printed as a `==== <role>:` banner, its text, and a
separator line of 80 `=` characters.

With no *FILE*, reads standard input. Multiple files are processed in
the order given.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Examples

```shell
kagi-assistant-cat conversation.json
```

## See also

kiro-cat(1), llama-cat(1), opencode-cat(1), openrouter-cat(1)
