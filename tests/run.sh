#!/usr/bin/env bash
set -u

out=$(bash scripts/greet.sh)

# Regression: the greeting must be exactly "Hello, world".
# A change that dropped the comma ("Hello world") previously broke CI; this
# assertion locks the intended format, comma included.
[ "$out" = "Hello, world" ] || { echo "FAIL greet: got '$out'"; exit 1; }

# Regression guard for the comma specifically, with a clearer message.
case "$out" in
  *,*) ;;
  *) echo "FAIL greet: missing comma in '$out'"; exit 1 ;;
esac

echo "all tests passed"
