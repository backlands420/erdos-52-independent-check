# Erdős problem 52 (integers): independent check of the Lean proof by jxzd123452

This repository records a **third-party rebuild and audit** of the Lean 4 proof of the integer sum–product bound (Erdős problem 52) published by **jxzd123452** at
[github.com/jxzd123452/erdos-52-lean](https://github.com/jxzd123452/erdos-52-lean/tree/82bf06a5a58cb4b6a9390ceec41bb42fb70d13ef), commit `82bf06a5a58cb4b6a9390ceec41bb42fb70d13ef`.

**The proof and its credit belong to jxzd123452 and to the contributors named in that repository's `formalization.yaml`.** These are the OpenAI math formalizations (585 of the files), OpenAI Codex and earlier Antigravity work. This repository adds no mathematics and claims no priority. It reports what we checked and how, so that others can repeat it.

## Statement checked

For every real ε with 0 < ε < 1 there is C > 0 such that for every finite set A of integers (negatives, zero and the empty set included),

max(|A+A|, |A·A|) ≥ C·|A|^(2−ε).

This is the integer statement `erdos_52` in google-deepmind/formal-conjectures `ErdosProblems/52.lean`, as retrieved from its main branch on 24 December 2026. The same file also has a real-number variant, which the proof does **not** cover.

## Result

| Check | Outcome | Log |
| --- | --- | --- |
| Package integrity: `sha256sum -c SOURCE.sha256` | 627/627 OK | [sha256_check.log](logs/sha256_check.log) |
| The 585 OAI files against the author's `OPENAI-SOURCES.txt` (git blob hashes) | 576 identical; the 9 files listed in `PORT.md` differ | [oai_blob_check.log](logs/oai_blob_check.log) |
| Those 9 files against the [openai/math@0a7d702](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean) originals | Compatibility edits only: imports, renamed Mathlib lemmas, an explicit `motive` | [oai_9_ported_files.diff](logs/oai_9_ported_files.diff) |
| `lake build Challenge Solution Review`, Lean 4.35.0, official Mathlib cache (`56a0058`) | `Build completed successfully (4819 jobs)` | [build_first_run.log](logs/build_first_run.log) |
| Own restatement ([Check.lean](Check.lean)): the Challenge statement and the formal-conjectures statement, copied under new names and closed by the author's theorems | Accepted; both depend only on `[propext, Classical.choice, Quot.sound]` | [check.log](logs/check.log) |
| `lake env leanchecker --fresh Solution` (replays every declaration that Solution depends on through the kernel, from scratch) | exit 0 | [check.log](logs/check.log) |
| nanoda 0.4.19 (an independent kernel that ships with the toolchain) on the export of `Erdos52Registry.integer_sum_product`, with any extra axiom set to be a hard error | 112,048 declarations checked, no errors; exit 0 | [nanoda.log](logs/nanoda.log) |
| Source scan for `sorry`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `ofReduceBool` | Only the deliberate `sorry` in `Challenge.lean`. Two `opaque` constants are subtype-valued with explicit witnesses, and one custom tactic (`diag_bound`) only builds proof terms. The kernel replays cover all three | — |

The final statement uses only Mathlib definitions, so these results show that the theorem holds in Lean's standard foundations. That holds whatever the intermediate OpenAI or author definitions are called. The results are **not** a human review of the mathematics. They also say nothing about whether OpenAI's formal statements match the classical conjectures they are named after.

## Reproduce

1. Clone the author's repository at `82bf06a`.
2. Copy [Check.lean](Check.lean) and [scripts/nanoda.json](scripts/nanoda.json) into its root.
3. Run [scripts/build.sh](scripts/build.sh), [scripts/check.sh](scripts/check.sh) and [scripts/nanoda.sh](scripts/nanoda.sh) with `REPO` set to the checkout.

[scripts/oai_blob_check.py](scripts/oai_blob_check.py) produced `oai_blob_check.log`.

About the logs:

* The build log is from the first run, made with an earlier copy of `build.sh` that printed Spanish labels. That run started at 17:53. The toolchain and cache download finished at 18:07, and the build finished at 18:34: 41 minutes in total, 27 of them building.
* `check.log` and `nanoda.log` come from a second run, using the scripts exactly as published.
* Both runs were on a Windows 11 workstation.

## How the audit was done

Three AI systems audited the proof separately, then reviewed each other's notes:

* Claude Opus 5.5 ran the build and the checks above.
* OpenAI GPT-6 (Codex) audited the source. Codex also contributed to the proof itself, so its review is not independent.
* Grok 4.7 audited the public repository only.

None of the three reported errors. The points they raised:

* The comment at `V9Foundations.lean:617–619` names files that do not exist. This is a documentation slip, not a proof issue.
* The logs in the author's repository are from v11 (Lean 4.34.1). The rebuild above covers the current commit.

## Related claims, not checked here

* TheJustinSunPrize/awards PR #5935 (JSP-000075): a different proof of the integer sum–product bound, by another author.
* 8crsk/alpoge-fc-bridges: claims a separate route to Erdős 52.

We have rebuilt neither.

No human review is claimed. Published by backlands420.
