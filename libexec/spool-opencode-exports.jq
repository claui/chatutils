# Metadata extraction for the spool-opencode-exports tool.
#
# OpenCode agent session export format: the creation date is the
# earliest user message timestamp (epoch milliseconds), the model is
# the most frequent assistant `.model.id`, and the title lives under
# `.info`.

include "llm-friendly-names";

def created_date:
  [.messages[] | select(.type == "user") | .time.created]
  | min / 1000 | strflocaltime("%F");

def model_name:
  [ .messages[] | select(.type == "assistant") | .model.id ]
  | group_by(.) | max_by(length)[0]
  | llm_friendly_name;

def title:
  .info.title;
