#!/bin/bash
# Export Solution's target theorem and check it with nanoda (ships with the Lean 4.35.0 toolchain).
export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
export PATH="$ELAN_HOME/bin:$PATH"
B="$ELAN_HOME/toolchains/leanprover--lean4---v4.35.0/bin"
cd "${REPO:-erdos-52-lean}"
echo "== nanoda $(date)"
lake env leanexport Solution -- Erdos52Registry.integer_sum_product | "$B/nanoda_bin" nanoda.json 2>&1 | tail -30
echo "exit codes ${PIPESTATUS[*]}"
echo "== end $(date)"
