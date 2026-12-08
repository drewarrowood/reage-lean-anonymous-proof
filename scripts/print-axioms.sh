#!/usr/bin/env bash
# Regenerate AXIOMS.md from `#print axioms` in AnonymousProof.lean.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

lake build

raw="$(mktemp)"
trap 'rm -f "$raw"' EXIT
if ! lake env lean AnonymousProof.lean >"$raw" 2>&1; then
  echo "lean failed while printing axioms" >&2
  cat "$raw" >&2
  exit 1
fi

got="$(tr -d '\r' < "$raw" | sed '/^$/d')"
expected=$(cat <<'EOF'
'certificate_has_no_author' does not depend on any axioms
'concrete_by_term' does not depend on any axioms
'concrete_by_tactic' does not depend on any axioms
'concrete_proofs_agree' does not depend on any axioms
EOF
)
if [[ "$got" != "$expected" ]]; then
  echo "unexpected #print axioms output" >&2
  printf '%s\n' "$got" >&2
  exit 1
fi

toolchain="$(tr -d '[:space:]' < lean-toolchain)"

{
  echo "# Axioms"
  echo
  echo "Output of \`#print axioms\` for the theorems in \`AnonymousProof.lean\`."
  echo "Toolchain: \`$toolchain\`. Regenerate with \`scripts/print-axioms.sh\`."
  echo
  echo "None of them names an axiom. Equality of proofs is the kernel's definitional proof irrelevance."
  echo
  echo '```text'
  printf '%s\n' "$got"
  echo '```'
} > AXIOMS.md
