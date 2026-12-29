# Metadata extraction for the spool-kiro-exports tool.
#
# Kiro CLI session export format (kiro-session-export-v1): the
# creation date, model short name and conversation title live under
# `.metadata`.

include "llm-friendly-names";

def created_date:
  .metadata.created_at[:10];

def model_name:
  .metadata.session_state.rts_model_state.model_info.model_name
  | llm_friendly_name;

def title:
  .metadata.title;
