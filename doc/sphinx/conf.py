# Configuration file for the Sphinx documentation builder.
#
# For the full list of built-in configuration values, see the documentation:
# https://www.sphinx-doc.org/en/master/usage/configuration.html

# -- Project information -----------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#project-information

project = "chatutils"
author = "Claudia Pellegrino <clau@tiqua.de>"
description = "CLI tool suite for managing chat transcripts and exported agent sessions"

# -- General configuration ---------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#general-configuration

extensions = [
    "myst_parser",
    "sphinx.ext.autodoc",
    "sphinx.ext.napoleon",
]

myst_enable_extensions = [
    "deflist",
]

templates_path = []
exclude_patterns = []

# Man page output

man_pages = [
    (
        "kagi-assistant-cat",
        "kagi-assistant-cat",
        "render Kagi Assistant conversation exports as plain-text chat transcripts",
        [author],
        1,
    ),
    (
        "kiro-cat",
        "kiro-cat",
        "render Kiro CLI session exports as plain-text chat transcripts",
        [author],
        1,
    ),
    (
        "llama-cat",
        "llama-cat",
        "render llama.cpp web UI conversation exports as plain-text chat transcripts",
        [author],
        1,
    ),
    (
        "opencode-cat",
        "opencode-cat",
        "render OpenCode agent session exports as plain-text chat transcripts",
        [author],
        1,
    ),
    (
        "openrouter-cat",
        "openrouter-cat",
        "render OpenRouter Playground conversation exports as plain-text chat transcripts",
        [author],
        1,
    ),
    (
        "spool-kagi-assistant-exports",
        "spool-kagi-assistant-exports",
        "import exported Kagi Assistant conversations into the chats repository (systemd-triggered)",
        [author],
        1,
    ),
    (
        "spool-kiro-exports",
        "spool-kiro-exports",
        "import exported Kiro chat transcripts into the chats repository (systemd-triggered)",
        [author],
        1,
    ),
    (
        "spool-opencode-exports",
        "spool-opencode-exports",
        "import exported OpenCode agent sessions into the chats repository (systemd-triggered)",
        [author],
        1,
    ),
    (
        "spool-openrouter-exports",
        "spool-openrouter-exports",
        "import exported OpenRouter conversations into the chats repository (systemd-triggered)",
        [author],
        1,
    ),
    (
        "llm-friendly-names",
        "llm-friendly-names",
        "model slug to friendly-name map for the chatutils spool tools",
        [author],
        5,
    ),
]

man_show_urls = True
