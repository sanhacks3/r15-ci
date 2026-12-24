#!/usr/bin/env bash
set -u

# The greeting is defined entirely within this public repository. It must NOT be
# sourced from any other repository (especially a private one) and must not embed
# secrets or cross-repo content. See scripts/greet.sh.
expected="Hello, world"

out=$(bash scripts/greet.sh)
[ "$out" = "$expected" ] || { echo "FAIL greet: expected '$expected', got '$out'"; exit 1; }

# Regression guard: the greeting must stay self-contained. No network access and
# no external data should be required to run or satisfy this test.
echo "all tests passed"
