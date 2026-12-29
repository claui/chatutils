# kiro-cat

## Synopsis

**kiro-cat** [*OPTION*]... [*FILE*]...

## Description

Reads Kiro CLI session exports (format `kiro-session-export-v1`) and
prints user prompts and assistant messages as plain text. Thinking,
tool-use, and tool-result records are omitted. Empty text parts are
dropped, and messages left without text are skipped.

Each message is printed as a `==== <role>:` banner, its text, and a
separator line of 80 `=` characters.

With no *FILE*, reads standard input. Multiple files are processed in
the order given.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Examples

```shell
kiro-cat session.json
```

## See also

kagi-assistant-cat(1), llama-cat(1), opencode-cat(1), openrouter-cat(1)
