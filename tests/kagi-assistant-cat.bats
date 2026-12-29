#!/usr/bin/env bats
# shellcheck shell=bash

load test_helper

@test "renders user and assistant messages, skipping empty content" {
  # The fixture also carries an empty-content assistant message, which
  # must be skipped, plus model metadata and references that are omitted.
  load_framework kagi-assistant-cat
  run __kagi_assistant_cat "${FIXTURES}/kagi-assistant-v1.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant 'Consectetur adipiscing elit.'
  )"
}

@test "reads from standard input when no file is given" {
  load_framework kagi-assistant-cat
  run __kagi_assistant_cat < "${FIXTURES}/kagi-assistant-v1.json"
  assert_success
  assert_output --partial '==== user:'
}
