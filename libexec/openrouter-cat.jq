# OpenRouter Playground conversation export formats.
include "render";

if .items then

  # OpenRouter Playground schema v3 (orpg.3.0)
  #
  # Internal, undocumented chat conversation format whose
  # `.items[] | .data` node conforms to the Open Responses schema
  # v2026-04-24, see <https://www.openresponses.org/specification>.
  #
  .items[] | .data | select(.type == "message")
  | { info: ., texts: [.content[].text] }
else

  # OpenRouter Playground schema v2 (orpg.2.0)
  #
  # Internal, undocumented legacy chat conversation format.
  # No known published schema.
  #
  .messages[]
  | { info: { role: .type }, texts: [.content] }
end
| render
