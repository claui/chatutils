# Metadata extraction for the spool-opencode-exports tool.
#
# OpenCode agent session export format: the creation date is the
# earliest user message timestamp (epoch milliseconds), the model is
# the most frequent assistant `.model.id`, and the title lives under
# `.info`.

def created_date:
  [.messages[] | select(.type == "user") | .time.created]
  | min / 1000 | strflocaltime("%F");

def model_name:
  (
    [ .messages[] | select(.type == "assistant") | .model.id ]
    | group_by(.) | max_by(length)[0]
  ) as $slug
  | {
      "anthropic/claude-opus-5.5": "Claude Opus 5.5",
      "deepseek/deepseek-v4.1-flash-1214": "DeepSeek V4.1 Flash 1214",
      "qwen/qwen3.8-max-0902": "Qwen3.8 Max",
      "qwen3.8-max": "Qwen3.8 Max",
      "qwen/qwen4-max": "Qwen4 Max",
      "qwen4-max": "Qwen4 Max",
      "qwen4-max-preview": "Qwen4 Max"
    }
  | (.[$slug] // $slug);

def title:
  .info.title;
