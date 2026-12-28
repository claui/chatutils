#!/usr/bin/env bats
# shellcheck shell=bash

load test_helper

@test "v1: renders each text part as its own block" {
  load_framework
  run __opencode_cat "${FIXTURES}/opencode-v1.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant 'Consectetur adipiscing elit.'
    expected_block assistant 'Sed do eiusmod tempor incididunt.'
  )"
}

@test "v2: renders user and assistant messages, skips the rest" {
  # The fixture also carries system, synthetic, idle, and empty-text
  # messages; none of them may appear in the output.
  load_framework
  run __opencode_cat "${FIXTURES}/opencode-v2.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant \
      $'Consectetur adipiscing elit.\n\nSed do eiusmod tempor incididunt.'
  )"
}

@test "reads from standard input when no file is given" {
  load_framework
  run __opencode_cat < "${FIXTURES}/opencode-v2.json"
  assert_success
  assert_output --partial '==== user:'
}

@test "processes multiple files, detecting the schema per file" {
  load_framework
  run __opencode_cat \
    "${FIXTURES}/opencode-v1.json" "${FIXTURES}/opencode-v2.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant 'Consectetur adipiscing elit.'
    expected_block assistant 'Sed do eiusmod tempor incididunt.'
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant \
      $'Consectetur adipiscing elit.\n\nSed do eiusmod tempor incididunt.'
  )"
}

@test "drops empty and non-string texts" {
  load_framework
  run __opencode_cat <<< '{
    "messages": [
      { "type": "user", "text": "" },
      { "type": "user", "text": 42 },
      { "type": "assistant", "content": [
        { "type": "text", "text": "" },
        { "type": "text", "text": "Lorem ipsum." }
      ] }
    ]
  }'
  assert_success
  assert_output "$(expected_block assistant 'Lorem ipsum.')"
}
