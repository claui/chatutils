# llama-cat

## Synopsis

**llama-cat** [*OPTION*]... [*FILE*]...

## Description

Reads conversation exports from the llama.cpp web UI and prints every
message as plain text, verbatim. Unlike the other chatutils tools,
messages with empty content are printed as well.

Each message is printed as a `==== <role>:` banner, its content, and a
separator line of 80 `=` characters.

With no *FILE*, reads standard input. Multiple files are processed in
the order given.

## Options

`-V`, `--version`
: Print the tool's name and version, then exit.

## Examples

```shell
llama-cat conversation.json
```

## See also

kagi-assistant-cat(1), opencode-cat(1), openrouter-cat(1)
