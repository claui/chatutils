# Metadata extraction for the spool-openrouter-exports tool.
#
# OpenRouter Playground conversation export format: the creation date
# is the earliest user `.createdAt`, the model is the most frequent
# assistant requested model, and the title lives at the top level. The
# slug is resolved to a friendly name via the shared map, falling back to
# the export's own `.characters` short name, then to the slug itself.

include "llm-friendly-names";

def created_date:
  [.messages[] | select(.type == "user") | .createdAt]
  | min[:10];

def model_name:
  (
    [ .messages[] | select(.type == "assistant")
      | (.metadata.routerMetadata.requested // .metadata.variantSlug) ]
    | group_by(.) | max_by(length)[0]
  ) as $slug
  | if $slug == null then "Unknown model"
    else
      (llm_friendly_names | .[$slug])
      // ([ .characters[]
            | select(.model == $slug or .modelInfo.permaslug == $slug)
            | .modelInfo.short_name ][0])
      // $slug
    end;

def title:
  .title;
