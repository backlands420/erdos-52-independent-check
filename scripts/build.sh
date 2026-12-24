#!/bin/bash
# Run from a checkout of jxzd123452/erdos-52-lean at commit 82bf06a (set REPO to its path).
export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
export PATH="$ELAN_HOME/bin:$PATH"
cd "${REPO:-erdos-52-lean}"
echo "== start $(date)"
elan toolchain install leanprover/lean4:v4.35.0 2>&1 | tail -5
lake --version
echo "== cache get $(date)"
lake exe cache get 2>&1 | tail -15
echo "== build $(date)"
lake build Challenge Solution Review 2>&1 | tail -80
echo "== end build $(date) exit ${PIPESTATUS[0]}"
