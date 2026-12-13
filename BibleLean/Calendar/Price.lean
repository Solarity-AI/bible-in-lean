/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import BibleLean.Calendar.Theorems
/-!
# The price of land and its redemption (Leviticus 25:14–16, 25:23–28)

* 25:15–16: the price follows "the number of years after the jubile": more years, a higher price;
  fewer years, a lower one.
* 25:27: the seller who redeems "count[s] the years of the sale thereof, and restore[s] the overplus".
* 25:28: if no one redeems, the land goes back at the Jubilee.

Encoding: a sale in year `s` buys the harvests of every year from `s` up to the next Jubilee, at
`rate` per year. Maimonides (Shemita veYovel 11:4–6) divides the price evenly across those years,
counting years, not crops; this encoding follows that. The amount is an `Int`, so a negative refund
is possible in the arithmetic, and the theorems show when it cannot happen.
-/
namespace BibleLean.Calendar

/-- The first Jubilee after year `s` (closed form; `nextJubilee_spec` proves it against the counter). -/
def nextJubilee : Reading → Nat → Nat
  | .fifty, s => s + 50 - s % 50
  | .fortyNine, s => if s < 50 then 50 else s + 49 - (s - 1) % 49

/-- `nextJubilee` is a Jubilee year of the counter, after `s`, with no Jubilee in between. -/
theorem nextJubilee_spec (r : Reading) (s : Nat) :
    s < nextJubilee r s ∧ isJubilee r (nextJubilee r s) = true ∧
      ∀ m, s < m → m < nextJubilee r s → isJubilee r m = false := by
  cases r
  · refine ⟨by simp only [nextJubilee]; omega,
      (jubilee_fifty_iff _).2 (by simp only [nextJubilee]; omega), fun m h1 h2 => ?_⟩
    cases e : isJubilee .fifty m
    · rfl
    · have := (jubilee_fifty_iff m).1 e; simp only [nextJubilee] at h2; omega
  · refine ⟨by simp only [nextJubilee]; split <;> omega,
      (jubilee_fortyNine_iff _).2 (by simp only [nextJubilee]; split <;> omega), fun m h1 h2 => ?_⟩
    cases e : isJubilee .fortyNine m
    · rfl
    · have := (jubilee_fortyNine_iff m).1 e; simp only [nextJubilee] at h2; split at h2 <;> omega

/-- Years whose harvests a sale in year `s` buys: from `s` up to the next Jubilee (Leviticus 25:15). -/
def yearsBought (r : Reading) (s : Nat) : Nat := nextJubilee r s - s

/-- The sale price at `rate` per year (Leviticus 25:16). -/
def price (r : Reading) (rate : Int) (s : Nat) : Int := rate * (yearsBought r s : Int)

/-- Redemption in year `t`: count the years since the sale and give back the rest (Leviticus 25:27). -/
def overplus (r : Reading) (rate : Int) (s t : Nat) : Int := price r rate s - rate * ((t - s : Nat) : Int)

/-- Every sale buys at least 1 year and at most 1 cycle; no sale lasts beyond the next Jubilee
    (Leviticus 25:23, 25:28: "the land shall not be sold for ever"). -/
theorem yearsBought_bounds (r : Reading) (s : Nat) (hs : s ≥ 1) :
    1 ≤ yearsBought r s ∧ yearsBought r s ≤ period r := by
  cases r <;> simp only [yearsBought, nextJubilee, period] <;> (try split) <;> omega

/-- Same rate both ways: the redeemer pays exactly `rate` for each year left until the Jubilee. -/
theorem overplus_eq (r : Reading) (rate : Int) (s t : Nat) (h1 : s ≤ t) (h2 : t ≤ nextJubilee r s) :
    overplus r rate s t = rate * ((nextJubilee r s - t : Nat) : Int) := by
  simp only [overplus, price, yearsBought, ← Int.mul_sub]
  congr 1; omega

/-- The overplus is never negative, at any redemption year up to the Jubilee. -/
theorem overplus_nonneg (r : Reading) (rate : Int) (hr : 0 ≤ rate) (s t : Nat) (h1 : s ≤ t)
    (h2 : t ≤ nextJubilee r s) : 0 ≤ overplus r rate s t := by
  rw [overplus_eq r rate s t h1 h2]
  exact Int.mul_nonneg hr (by omega)

/-- The overplus is never more than the price paid. -/
theorem overplus_le_price (r : Reading) (rate : Int) (hr : 0 ≤ rate) (s t : Nat) :
    overplus r rate s t ≤ price r rate s := by
  have := Int.mul_nonneg hr (show (0 : Int) ≤ ((t - s : Nat) : Int) by omega)
  simp only [overplus]; omega

/-- Nothing lost, nothing gained: the buyer keeps exactly the value of the years used, and the
    seller pays exactly the value of the years not used. -/
theorem fair_split (r : Reading) (rate : Int) (s t : Nat) (h1 : s ≤ t) (h2 : t ≤ nextJubilee r s) :
    rate * ((t - s : Nat) : Int) + rate * ((nextJubilee r s - t : Nat) : Int) = price r rate s := by
  rw [← overplus_eq r rate s t h1 h2]; simp only [overplus]; omega

/-- At the Jubilee the land goes back for nothing (Leviticus 25:28). -/
theorem overplus_at_jubilee (r : Reading) (rate : Int) (s : Nat) :
    overplus r rate s (nextJubilee r s) = 0 := by
  have := (nextJubilee_spec r s).1
  rw [overplus_eq r rate s _ (by omega) (Nat.le_refl _)]; simp

/-- Redeeming later never costs more. -/
theorem overplus_antitone (r : Reading) (rate : Int) (hr : 0 ≤ rate) (s t t' : Nat) (h1 : s ≤ t)
    (h2 : t ≤ t') (h3 : t' ≤ nextJubilee r s) : overplus r rate s t' ≤ overplus r rate s t := by
  rw [overplus_eq r rate s t h1 (by omega), overplus_eq r rate s t' (by omega) h3]
  exact Int.mul_le_mul_of_nonneg_left (by omega) hr

/-- Why the Jubilee matters: counting past it, the same formula would turn negative. -/
theorem overplus_negative_past_jubilee (r : Reading) (rate : Int) (hr : 0 < rate) (s t : Nat)
    (h : nextJubilee r s < t) : overplus r rate s t < 0 := by
  have := (nextJubilee_spec r s).1
  have hlt : ((yearsBought r s : Nat) : Int) < ((t - s : Nat) : Int) := by
    simp only [yearsBought]; omega
  simp only [overplus, price, ← Int.mul_sub]
  exact Int.mul_neg_of_pos_of_neg hr (by omega)

/-- Within 1 cycle, every sale reaches the same Jubilee. -/
theorem nextJubilee_same (r : Reading) (s s' : Nat) (h1 : s ≤ s') (h2 : s' < nextJubilee r s) :
    nextJubilee r s' = nextJubilee r s := by
  obtain ⟨a1, a2, a3⟩ := nextJubilee_spec r s
  obtain ⟨b1, b2, b3⟩ := nextJubilee_spec r s'
  rcases Nat.lt_trichotomy (nextJubilee r s') (nextJubilee r s) with h | h | h
  · have := a3 _ (by omega) h; simp [b2] at this
  · exact h
  · have := b3 _ h2 h; simp [a2] at this

/-- Leviticus 25:16: within 1 cycle, a later sale buys fewer years, so it never costs more. -/
theorem price_falls_toward_jubilee (r : Reading) (rate : Int) (hr : 0 ≤ rate) (s s' : Nat)
    (h1 : s ≤ s') (h2 : s' < nextJubilee r s) : price r rate s' ≤ price r rate s := by
  have := nextJubilee_same r s s' h1 h2
  simp only [price, yearsBought, this]
  exact Int.mul_le_mul_of_nonneg_left (by omega) hr

/-! Worked cases, checked by evaluation. -/

/-- A sale in year 1 buys 49 years in both readings. -/
example : yearsBought .fifty 1 = 49 ∧ yearsBought .fortyNine 1 = 49 := by decide
/-- A sale in year 51: 49 years in the 50-year reading, 48 in the 49-year reading (Jubilee in year 99). -/
example : yearsBought .fifty 51 = 49 ∧ yearsBought .fortyNine 51 = 48 := by decide
/-- Sold in year 10 at 3 per year, redeemed in year 20: price 120, overplus 90. -/
example : price .fifty 3 10 = 120 ∧ overplus .fifty 3 10 20 = 90 := by decide

end BibleLean.Calendar
