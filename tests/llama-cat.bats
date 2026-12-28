#!/usr/bin/env bats
# shellcheck shell=bash

load test_helper

@test "renders every message verbatim" {
  load_framework llama-cat
  run __llama_cat "${FIXTURES}/llama-webui.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant 'Consectetur adipiscing elit.'
  )"
}

@test "prints empty content unfiltered, unlike the other tools" {
  load_framework llama-cat
  run __llama_cat <<< '{
    "messages": [ { "role": "assistant", "content": "" } ]
  }'
  assert_success
  assert_output "$(expected_block assistant '')"
}

@test "reads from standard input when no file is given" {
  load_framework llama-cat
  run __llama_cat < "${FIXTURES}/llama-webui.json"
  assert_success
  assert_output --partial '==== user:'
}
