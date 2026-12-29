# Shared slug -> friendly-name resolution for the spool-*-exports tools.
#
# The map is the union of the llm-friendly-names.json files gathered by
# libexec/llm-friendly-names.bash and passed through the
# CHATUTILS_LLM_FRIENDLY_NAMES environment variable as a JSON array of
# maps, lowest priority first. Later maps override earlier ones on
# conflicting slugs.

def llm_friendly_names:
  (($ENV.CHATUTILS_LLM_FRIENDLY_NAMES // "[]") | fromjson)
  | reduce .[] as $m ({}; . + $m);

# Resolve a model slug to its friendly name. A null slug (e.g. a model
# that has been sunset) becomes "Unknown model"; a slug with no mapping
# passes through unchanged.
def llm_friendly_name($slug):
  if $slug == null then "Unknown model"
  else llm_friendly_names | (.[$slug] // $slug)
  end;

# Nullary form: resolve the current input (`.`) as the slug, so a slug
# expression can be piped straight in.
def llm_friendly_name:
  llm_friendly_name(.);
