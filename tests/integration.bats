#!/usr/bin/env bats
# shellcheck shell=bash
# End-to-end tests through the real bin/ stubs.
# Each test cd's into the sandbox first, proving the tools are independent
# of the working directory they are invoked from.

load test_helper

setup() {
  common_setup
  cd "${TEST_TMP}" || return 1
}

@test "kagi-assistant-cat stub renders a transcript from any working directory" {
  run "${PROJECT_ROOT}/bin/kagi-assistant-cat" "${FIXTURES}/kagi-assistant-v1.json"
  assert_success
  assert_output --partial '==== user:'
}

@test "kiro-cat stub renders a transcript from any working directory" {
  run "${PROJECT_ROOT}/bin/kiro-cat" "${FIXTURES}/kiro-v1.json"
  assert_success
  assert_output --partial '==== user:'
}

@test "llama-cat stub renders a transcript from any working directory" {
  run "${PROJECT_ROOT}/bin/llama-cat" "${FIXTURES}/llama-webui.json"
  assert_success
  assert_output --partial '==== user:'
}

@test "opencode-cat stub renders a transcript from any working directory" {
  run "${PROJECT_ROOT}/bin/opencode-cat" "${FIXTURES}/opencode-v2.json"
  assert_success
  assert_output --partial '==== user:'
}

@test "openrouter-cat stub renders a transcript from any working directory" {
  run "${PROJECT_ROOT}/bin/openrouter-cat" "${FIXTURES}/openrouter-v3.json"
  assert_success
  assert_output --partial '==== user:'
}

@test "--version works through every stub" {
  for tool in kagi-assistant-cat kiro-cat llama-cat opencode-cat openrouter-cat; do
    run "${PROJECT_ROOT}/bin/${tool}" --version
    assert_success
    assert_output --partial "${tool} v0.1.0"
  done
}

@test "unknown options fail through every stub" {
  for tool in kagi-assistant-cat kiro-cat llama-cat opencode-cat openrouter-cat; do
    run "${PROJECT_ROOT}/bin/${tool}" --bogus
    assert_failure
    assert_output --partial 'Unknown option'
  done
}
