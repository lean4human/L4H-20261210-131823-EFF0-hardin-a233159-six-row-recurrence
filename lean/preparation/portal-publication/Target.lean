import Mathlib

abbrev HardinA233159Row (k : ℕ) := Fin k → Fin 3

def hardinA233159RowLegal {k : ℕ} (r : HardinA233159Row k) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r j).val + (r ⟨j.val + 1, h⟩).val ≠ 2

def hardinA233159Compatible {k : ℕ} (r s : HardinA233159Row k) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r ⟨j.val + 1, h⟩).val + (s j).val ≠ 2

private instance hardinA233159DecidableRowLegal {k : ℕ} (r : HardinA233159Row k) :
    Decidable (hardinA233159RowLegal r) :=
  inferInstanceAs (Decidable (∀ _ _, _))

private instance hardinA233159DecidableCompatible {k : ℕ} (r s : HardinA233159Row k) :
    Decidable (hardinA233159Compatible r s) :=
  inferInstanceAs (Decidable (∀ _ _, _))

def hardinA233159Legal {k n : ℕ} (f : Fin n × Fin k → Fin 3) : Prop :=
  (∀ i, hardinA233159RowLegal (fun j => f (i, j))) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n),
    hardinA233159Compatible (fun j => f (i, j)) (fun j => f (⟨i.val + 1, h⟩, j)))

private instance hardinA233159DecidableLegal {k n : ℕ} (f : Fin n × Fin k → Fin 3) :
    Decidable (hardinA233159Legal f) :=
  inferInstanceAs (Decidable (_ ∧ _))

def hardinA233159Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun f : Fin 6 × Fin n → Fin 3 => hardinA233159Legal f)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (hardinA233159Count (n + 16) : ℤ) =
    30 * (hardinA233159Count (n + 15) : ℤ) -
    283 * (hardinA233159Count (n + 14) : ℤ) +
    1038 * (hardinA233159Count (n + 13) : ℤ) -
    573 * (hardinA233159Count (n + 12) : ℤ) -
    6705 * (hardinA233159Count (n + 11) : ℤ) +
    21056 * (hardinA233159Count (n + 10) : ℤ) -
    27636 * (hardinA233159Count (n + 9) : ℤ) +
    17216 * (hardinA233159Count (n + 8) : ℤ) -
    4128 * (hardinA233159Count (n + 7) : ℤ)
