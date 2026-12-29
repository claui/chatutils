<!-- markdownlint-configure-file { "MD041": { "level": 1 } } -->

# Synopsis

```shell
kagi-assistant-cat [OPTION]... [FILE]...
kiro-cat [OPTION]... [FILE]...
llama-cat [OPTION]... [FILE]...
opencode-cat [OPTION]... [FILE]...
openrouter-cat [OPTION]... [FILE]...
```

# Description

chatutils renders exported chat transcripts and agent sessions as
plain text. Each tool reads one or more JSON exports and prints every
user and assistant message as a `==== <role>:` banner, its text, and a
separator line of 80 `=` characters. With no `FILE`, each tool reads
standard input.

The tools differ in the export formats they accept:

`kagi-assistant-cat`
: Kagi Assistant conversation exports (format version 1).

`kiro-cat`
: Kiro CLI session exports (`kiro-session-export-v1`).

`llama-cat`
: llama.cpp web UI conversation exports. Prints every message
verbatim, including empty ones.

`opencode-cat`
: OpenCode agent session exports, schema v1 (`opencode export`) and
v2 (`opencode session export`), detected automatically per file.

`openrouter-cat`
: OpenRouter Playground conversation exports, schema v2 (`orpg.2.0`)
and v3 (`orpg.3.0`), detected automatically per file.

# Flags

The following flags are supported by all five tools:

## `-V`, `--version`

Print the tool's name and version, then exit.

# Examples

```shell
opencode-cat session-*.json
```

```bash
opencode session export $(
    opencode session list | head -1 | cut -f 1
) | opencode-cat
```

See the man pages for details.
