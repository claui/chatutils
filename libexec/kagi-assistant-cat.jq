# Kagi Assistant conversation export format (version 1)
#
# Internal, undocumented chat conversation format produced by the
# Kagi Assistant web UI's JSON export. No known published schema; the
# top-level `{ version, exported_at, conversation, messages }` envelope
# carries a numeric `version` (currently 1). `.messages[]` are
# `{ role, content, created_at }` records with role "user" or
# "assistant" and a plain-string `.content`; assistant messages also
# carry model metadata (`model_name`, `model_version`, `tokens`, ...)
# and web search `references`, none of which are rendered here.
# See also:
# - <https://help.kagi.com/kagi/ai/assistant.html>
include "render";

.messages[]
| select(.role == "user" or .role == "assistant")
| { info: { role: .role }, texts: [.content] }
| render
