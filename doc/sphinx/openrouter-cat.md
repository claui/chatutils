# openrouter-cat

## Synopsis

**openrouter-cat** [*OPTION*]... [*FILE*]...

## Description

Reads conversation exports from the OpenRouter Playground and prints
user and assistant messages as plain text. Both schema versions are
supported and detected automatically per file:

- v2 (`orpg.2.0`): legacy format with plain-string message content.
- v3 (`orpg.3.0`): message items conforming to the
  [Open Responses](https://www.openresponses.org/specification) schema;
  non-message items such as reasoning and web search are omitted.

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
openrouter-cat conversation.json
```

## See also

kagi-assistant-cat(1), kiro-cat(1), llama-cat(1), opencode-cat(1)
