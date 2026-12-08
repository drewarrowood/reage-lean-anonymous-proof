/-!
Proof irrelevance for `Prop`: a certificate of a proposition does not
record which proof term was written.
-/

set_option warningAsError true

/--
Any two proofs of the same proposition are equal.
A certificate of `p` can be checked without keeping a trace of which
write-up produced it: up to this equality there is only one proof.

This is the kernel's built-in proof irrelevance (`proof_irrel`, proved by `rfl`).
-/
theorem certificate_has_no_author {p : Prop} (h₁ h₂ : p) : h₁ = h₂ :=
  proof_irrel h₁ h₂

/-- One concrete proposition, proved twice below. -/
abbrev concrete : Prop := (0 = 0) ∧ (1 = 1)

/-- Term-mode proof of `concrete`. -/
theorem concrete_by_term : concrete :=
  And.intro (Eq.refl 0) (Eq.refl 1)

/--
Tactic-mode proof of the same proposition.
The script elaborates to `of_decide_eq_true` proofs, not the `Eq.refl` terms above.
-/
theorem concrete_by_tactic : concrete := by
  constructor
  · decide
  · decide

/-- The term write-up and the tactic write-up are the same proof. -/
theorem concrete_proofs_agree : concrete_by_term = concrete_by_tactic :=
  certificate_has_no_author concrete_by_term concrete_by_tactic

#print axioms certificate_has_no_author
#print axioms concrete_by_term
#print axioms concrete_by_tactic
#print axioms concrete_proofs_agree
