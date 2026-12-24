#!/bin/bash
# Copy Check.lean from this repository into the root of the checkout first.
export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
export PATH="$ELAN_HOME/bin:$PATH"
cd "${REPO:-erdos-52-lean}"
echo "== own restatement $(date)"
lake env lean Check.lean 2>&1 | tail -20
echo "exit ${PIPESTATUS[0]}"
echo "== leanchecker --fresh Solution $(date)"
lake env leanchecker --fresh Solution 2>&1 | tail -20
echo "exit ${PIPESTATUS[0]}"
echo "== end $(date)"
