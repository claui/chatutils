# Metadata extraction for the spool-openrouter-exports tool.
#
# OpenRouter Playground conversation export format: the creation date
# is the earliest user `.createdAt`, the model is the most frequent
# assistant requested model (resolved to a short name via
# `.characters`), and the title lives at the top level.

def created_date:
  [.messages[] | select(.type == "user") | .createdAt]
  | min[:10];

def model_name:
  (
    [ .messages[] | select(.type == "assistant")
      | (.metadata.routerMetadata.requested // .metadata.variantSlug) ]
    | group_by(.) | max_by(length)[0]
  ) as $slug
  | .characters[]
  | select(.model == $slug or .modelInfo.permaslug == $slug)
  | .modelInfo.short_name;

def title:
  .title;
