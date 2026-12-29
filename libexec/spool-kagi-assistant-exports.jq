# Metadata extraction for the spool-kagi-assistant-exports tool.
#
# Kagi Assistant conversation export format (version 1): the creation
# date and title live under `.conversation`, and the model is the most
# frequent assistant `.model_name` (mapped to a short name). Kagi sets
# `.model_name` to null once a model has been sunset, which maps to
# "Unknown model".

def created_date:
  .conversation.created_at[:10];

def model_name:
  (
    [ .messages[] | select(.role == "assistant") | .model_name ]
    | group_by(.) | max_by(length)[0]
  ) as $slug
  | if $slug == null then "Unknown model"
    else
      {
        "gemini-3-1-flash-lite": "Gemini 3.1 Flash Lite",
        "gemini-3-flash-thinking": "Gemini 3 Flash Thinking"
      }
      | (.[$slug] // $slug)
    end;

def title:
  .conversation.title;

# Discriminator used by __spool_kagi_assistant_exports to tell Kagi
# exports apart from other agentic session exports and arbitrary JSON
# files sharing the generic `~/Downloads/*.json` glob. The numeric
# `version`, the top-level `conversation` object and the `exported_at`
# stamp together form an envelope no other supported format uses.
def is_kagi_assistant_export:
  (type == "object")
  and (.version == 1)
  and (.exported_at | type == "string")
  and (.conversation | type == "object"
       and (.title | type == "string")
       and (.created_at | type == "string"))
  and (.messages | type == "array");
