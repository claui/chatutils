# Absolute path of the libexec directory, resolved at source time so
# the *-cat functions find their .jq files regardless of the working
# directory they are invoked from.
__LIBEXEC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
export __LIBEXEC
