#!/usr/bin/env bats

load test_helper

@test "without a subcommand, prints usage and exits with error" {
  run nodenv default-packages

  assert_failure
  assert_output - <<OUT
Usage:
        nodenv default-packages list
        nodenv default-packages install [ --all | <version>...]
        nodenv default-packages files
OUT
}
