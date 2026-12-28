# shellcheck shell=bash
# Common setup for the chatutils test suite.
# Everything runs against a throwaway sandbox (HOME, XDG directories)
# with a private PATH for shims, so the suite works offline and
# regardless of the host's actual state.

bats_load_library bats-support
bats_load_library bats-assert

PROJECT_ROOT="$(cd -- "${BATS_TEST_DIRNAME}/.." && pwd)"
# shellcheck disable=SC2034  # Used by the bats test files
FIXTURES="${BATS_TEST_DIRNAME}/fixtures"
BASENAME=opencode-cat

# The 80-character separator line emitted after each message.
SEPARATOR="$(printf '%080d' 0 | tr '0' '=')"

common_setup() {
  TEST_TMP="$(mktemp -d)"
  export TEST_TMP
  export SHIM_STATE_DIR="${TEST_TMP}"
  export HOME="${TEST_TMP}/home"
  export XDG_CACHE_HOME="${TEST_TMP}/cache"
  export XDG_CONFIG_HOME="${TEST_TMP}/config"
  mkdir -p -- "${HOME}" "${XDG_CACHE_HOME}" "${XDG_CONFIG_HOME}" \
    "${TEST_TMP}/bin"
  export PATH="${TEST_TMP}/bin:${PATH}"
}

common_teardown() {
  rm -rf -- "${TEST_TMP}"
}

setup() { common_setup; }
teardown() { common_teardown; }

# Source the framework for the given tool (default: opencode-cat),
# defining its main function and all supporting functions. The pushd
# mirrors the internal stub: libexec scripts source their siblings
# relative to the project root.
load_framework() { # [<tool>]
  local tool="${1:-opencode-cat}"
  # shellcheck disable=SC2034  # Read by parse_options in libexec
  BASENAME="${tool}"
  pushd "${PROJECT_ROOT}" > /dev/null || return 1
  # shellcheck disable=SC1090  # Dynamic tool name
  source "libexec/${tool}.bash"
  popd > /dev/null || return 1
}

# Expected rendering of a single message block, including the trailing
# blank lines jq emits. Concatenate calls to build multi-block output.
expected_block() { # <role> <text>
  printf '==== %s:\n%s\n\n%s\n\n\n' "$1" "$2" "${SEPARATOR}"
}

# Install a PATH shim; the body comes from stdin. Shims can record calls
# and steer their behavior through flag files in SHIM_STATE_DIR.
make_shim() { # <name>
  cat > "${TEST_TMP}/bin/$1"
  chmod +x "${TEST_TMP}/bin/$1"
}
