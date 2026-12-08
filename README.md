# reage-lean-anonymous-proof

Pauline Réage: a Lean certificate signs for the proof, not the author (proof irrelevance in Prop).

What is proved: any two proofs of the same proposition are equal in Lean, so a checked certificate carries no trace of who wrote it.

What this does not show: that tactic scripts or source text cannot be attributed to an author, which is an untested empirical question; Lean checks steps, not definitions, premises or data.

Part of Drew Arrowood's house Lean builds.

## Build

The toolchain is pinned in `lean-toolchain`. With [elan](https://github.com/leanprover/elan) installed, build from this directory:

```sh
lake build
```

## Axioms

`#print axioms` for each main theorem is recorded in [AXIOMS.md](AXIOMS.md). Regenerate that file with `scripts/print-axioms.sh`.
