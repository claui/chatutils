#!/usr/bin/env bats
# shellcheck shell=bash

load test_helper

@test "renders Prompt and AssistantMessage entries as chat blocks" {
  # The fixture also carries thinking, toolUse, and toolResult parts,
  # a ToolResults entry, an empty text part, and a text-less message;
  # none of them may appear in the output.
  load_framework kiro-cat
  run __kiro_cat "${FIXTURES}/kiro-v1.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant 'Consectetur adipiscing elit.'
    expected_block assistant \
      $'Ut enim ad minim veniam.\n\nQuis nostrud exercitation ullamco.'
  )"
}

@test "reads from standard input when no file is given" {
  load_framework kiro-cat
  run __kiro_cat < "${FIXTURES}/kiro-v1.json"
  assert_success
  assert_output --partial '==== user:'
}
