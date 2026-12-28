#!/usr/bin/env bats
# shellcheck shell=bash

load test_helper

@test "v2: renders messages keyed by type" {
  # The fixture also carries an empty-content message, which must be
  # skipped.
  load_framework openrouter-cat
  run __openrouter_cat "${FIXTURES}/openrouter-v2.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant 'Consectetur adipiscing elit.'
  )"
}

@test "v3: renders message items, skipping reasoning and tool items" {
  load_framework openrouter-cat
  run __openrouter_cat "${FIXTURES}/openrouter-v3.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant \
      $'Consectetur adipiscing elit.\n\nSed do eiusmod tempor incididunt.'
  )"
}

@test "processes multiple files, detecting the schema per file" {
  load_framework openrouter-cat
  run __openrouter_cat \
    "${FIXTURES}/openrouter-v2.json" "${FIXTURES}/openrouter-v3.json"
  assert_success
  assert_output "$(
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant 'Consectetur adipiscing elit.'
    expected_block user 'Lorem ipsum dolor sit amet?'
    expected_block assistant \
      $'Consectetur adipiscing elit.\n\nSed do eiusmod tempor incididunt.'
  )"
}

@test "reads from standard input when no file is given" {
  load_framework openrouter-cat
  run __openrouter_cat < "${FIXTURES}/openrouter-v3.json"
  assert_success
  assert_output --partial '==== user:'
}
