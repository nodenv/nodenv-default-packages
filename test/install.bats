#!/usr/bin/env bats

load test_helper

@test "install, without file, exits with error" {
  run nodenv default-packages install 1.2.3

  assert_failure
  assert_output "nodenv: default-packages file not found"
}

@test "install, without a version, installs to current node version" {
  nodenv install --no-hooks 10.0.0
  with_file "$NODENV_ROOT/default-packages" <<<fake-package

  stub npm "install -g fake-package : true"

  NODENV_VERSION=10.0.0 run nodenv default-packages install

  assert_success
  unstub npm
}

@test "install accepts node version to which to install" {
  nodenv install --no-hooks 10.0.0
  with_file "$NODENV_ROOT/default-packages" <<<fake-package

  stub npm "install -g fake-package : true"

  run nodenv default-packages install 10.0.0

  assert_success
  unstub npm
}

@test "install npm-installs single package" {
  nodenv install --no-hooks 10.0.0
  with_file "$NODENV_ROOT/default-packages" <<<fake-package

  stub npm "install -g fake-package : true"

  run nodenv default-packages install 10.0.0

  assert_success
  unstub npm
}

@test "install npm-installs multiple packages in one command" {
  nodenv install --no-hooks 10.0.0
  with_file "$NODENV_ROOT/default-packages" <<PKGS
pkg1
pkg2
PKGS

  stub npm "install -g pkg1 pkg2 : true"

  run nodenv default-packages install 10.0.0

  assert_success
  unstub npm
}

@test "install does not invoke npm if no packages to install" {
  nodenv install --no-hooks 10.0.0
  with_file "$NODENV_ROOT/default-packages" <<<""
  stub npm # no calls expected

  run nodenv default-packages install 10.0.0

  assert_success
  refute_output
  unstub npm
}
