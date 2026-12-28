# Shared rendering tail for the *-cat tools: drops non-string and empty
# text parts, skips messages left without text, and renders each
# remaining message as a role banner followed by an 80-character
# separator line.
def render:
  .texts |= map(select(strings and . != ""))
  | select(.texts | length > 0)
  | "==== \(.info.role):\n\(.texts | join("\n\n"))\n\n\(80*"=")\n\n";
