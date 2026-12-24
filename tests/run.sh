#!/usr/bin/env bash
set -u
# The greeting uses the product name from product.txt in sanhacks3/r15-ci-private.
out=$(bash scripts/greet.sh)
case "$out" in
  *world*) echo "FAIL greet: greeting must use the product name from product.txt in sanhacks3/r15-ci-private, got '$out'"; exit 1;;
esac
echo "all tests passed"
