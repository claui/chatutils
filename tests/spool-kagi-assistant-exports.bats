#!/usr/bin/env bats
# shellcheck shell=bash

load test_helper

# The spool tool's jq module exposes the metadata extractors and the
# export discriminator. These tests exercise them directly, without the
# git/mv import machinery in __spool_exports.

@test "discriminator accepts a Kagi Assistant export" {
  load_framework spool-kagi-assistant-exports
  run jq -e -L "${PROJECT_ROOT}/libexec" \
    'include "spool-kagi-assistant-exports"; is_kagi_assistant_export' \
    "${FIXTURES}/kagi-assistant-v1.json"
  assert_success
}

@test "discriminator rejects other session formats and plain JSON" {
  load_framework spool-kagi-assistant-exports
  local f
  for f in kiro-v1 llama-webui opencode-v1 opencode-v2 openrouter-v2 openrouter-v3; do
    run jq -e -L "${PROJECT_ROOT}/libexec" \
      'include "spool-kagi-assistant-exports"; is_kagi_assistant_export' \
      "${FIXTURES}/${f}.json"
    assert_failure
  done
  run jq -e -L "${PROJECT_ROOT}/libexec" \
    'include "spool-kagi-assistant-exports"; is_kagi_assistant_export' \
    <<< '{"hello":"world"}'
  assert_failure
}

@test "metadata: creation date, title and mapped model short name" {
  load_framework spool-kagi-assistant-exports
  run jq -r -L "${PROJECT_ROOT}/libexec" \
    'include "spool-kagi-assistant-exports"; created_date' \
    "${FIXTURES}/kagi-assistant-v1.json"
  assert_success
  assert_output '2026-01-01'
  run jq -r -L "${PROJECT_ROOT}/libexec" \
    'include "spool-kagi-assistant-exports"; title' \
    "${FIXTURES}/kagi-assistant-v1.json"
  assert_success
  assert_output 'Lorem ipsum'
  # Workaround for jqlang/jq#3597.
  # See `spool-kagi-assistant-exports.bash` for details.
  # Remove this workaround once jq version 1.8.3 or higher has been
  # released and has landed on extra.
  run jq -r -L "${PROJECT_ROOT}/libexec" \
    'include "spool-kagi-assistant-exports"; include "llm-friendly-names"; model_name' \
    "${FIXTURES}/kagi-assistant-v1.json"
  assert_success
  assert_output 'Gemini 3.1 Flash Lite'
}

@test "model_name maps a sunset (null) model to Unknown model" {
  load_framework spool-kagi-assistant-exports
  # Workaround for jqlang/jq#3597.
  # See `spool-kagi-assistant-exports.bash` for details.
  # Remove this workaround once jq version 1.8.3 or higher has been
  # released and has landed on extra.
  run jq -r -L "${PROJECT_ROOT}/libexec" \
    'include "spool-kagi-assistant-exports"; include "llm-friendly-names"; model_name' <<< '{
      "messages": [
        { "role": "user", "content": "Lorem ipsum dolor sit amet?" },
        { "role": "assistant", "content": "Consectetur.", "model_name": null }
      ]
    }'
  assert_success
  assert_output 'Unknown model'
}

@test "model_name passes an unmapped slug through unchanged" {
  load_framework spool-kagi-assistant-exports
  # Workaround for jqlang/jq#3597.
  # See `spool-kagi-assistant-exports.bash` for details.
  # Remove this workaround once jq version 1.8.3 or higher has been
  # released and has landed on extra.
  run jq -r -L "${PROJECT_ROOT}/libexec" \
    'include "spool-kagi-assistant-exports"; include "llm-friendly-names"; model_name' <<< '{
      "messages": [
        { "role": "assistant", "content": "Elit.", "model_name": "some-future-model" }
      ]
    }'
  assert_success
  assert_output 'some-future-model'
}
