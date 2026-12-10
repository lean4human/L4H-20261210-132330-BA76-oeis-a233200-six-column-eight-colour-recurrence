import Mathlib

open scoped BigOperators

abbrev HardinA233200Target.Row := Fin 6 → Fin 8

def HardinA233200Target.rowLegal (c : HardinA233200Target.Row) : Prop :=
  ∀ j : Fin 5, c j.castSucc ≠ c j.succ ∧ (c j.castSucc).val + (c j.succ).val ≠ 7

def HardinA233200Target.bonds (c d : HardinA233200Target.Row) : Prop :=
  (∀ j : Fin 6, c j ≠ d j ∧ (c j).val + (d j).val ≠ 7) ∧
    (∀ j : Fin 5, c j.succ ≠ d j.castSucc ∧ (c j.succ).val + (d j.castSucc).val ≠ 7)

def HardinA233200Target.rho {h : ℕ} (p : Fin h × Fin 6) : ℕ :=
  6 * p.1.val + p.2.val

def HardinA233200Target.Legal {h : ℕ} (A : Fin h × Fin 6 → Fin 8) : Prop :=
  (∃ i : Fin h, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ i, HardinA233200Target.rowLegal (fun j => A (i, j))) ∧
  (∀ (i : Fin h) (hi : i.val + 1 < h),
    HardinA233200Target.bonds (fun j => A (i, j)) (fun j => A (⟨i.val + 1, hi⟩, j))) ∧
  (∀ i j,
    ((A (i, j) = 2 ∨ A (i, j) = 3 ∨ A (i, j) = 4 ∨ A (i, j) = 5 ∨ A (i, j) = 6) →
      ∃ q, HardinA233200Target.rho q < HardinA233200Target.rho (i, j) ∧ A q = 1) ∧
    ((A (i, j) = 3 ∨ A (i, j) = 4 ∨ A (i, j) = 5) →
      ∃ q, HardinA233200Target.rho q < HardinA233200Target.rho (i, j) ∧ A q = 2) ∧
    (A (i, j) = 4 → ∃ q, HardinA233200Target.rho q < HardinA233200Target.rho (i, j) ∧ A q = 3))

noncomputable def HardinA233200Target.a (h : ℕ+) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin h.val × Fin 6 → Fin 8 =>
    HardinA233200Target.Legal A)).card

def HardinA233200Target.lagCoefficient : Fin 22 → ℤ := ![2624,
  -2916352,
  2023751680,
  -1022873305088,
  396210733056000,
  -117075448369774592,
  24978582014512857088,
  -3235719238675389743104,
  32228191279027496943616,
  79127659192314522138312704,
  -14330945495506960134011092992,
  573127552562903399144703918080,
  175763191005253023447780744495104,
  -41436012082310191504073111849926656,
  7185129802334419767282615543889133568,
  -1237277610717122610430160500786185895936,
  170446905899499762382455179339748584980480,
  -17499361001276181422067502561786112042336256,
  1430383734999503249937564429831586312219525120,
  -95447189449711067045772874206934987245596180480,
  4407340875076004112707987073660040981149921574912,
  -93536104789177786765035829293842113257979682750464]

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ+) (hn : 24 ≤ n.val),
    (HardinA233200Target.a n : ℤ) =
      ∑ j : Fin 22, HardinA233200Target.lagCoefficient j *
        (HardinA233200Target.a ⟨n.val - (j.val + 1), by omega⟩ : ℤ)
