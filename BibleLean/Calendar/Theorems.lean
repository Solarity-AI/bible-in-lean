/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import BibleLean.Calendar.Basic
/-!
# What Lean proves about the year count

Every theorem is about the year-by-year counter in `Basic.lean`, for every year `n`, checked by
Lean's kernel with no unproved steps and no extra axioms. The first 6 results put the counter in
closed form; every later result is stated with the counter's own `isJubilee` and `isSabbatical`.
-/
namespace BibleLean.Calendar

/-! ## The counter in closed form -/

theorem walk_fifty (n : Nat) : walk .fifty n = ⟨n % 50 / 7, n % 50 % 7⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [walk, ih, Nat.add_mod]
    clear ih
    have hm : n % 50 < 50 := Nat.mod_lt _ (by decide)
    generalize n % 50 = m at *
    revert m; decide

theorem walk_fortyNine (n : Nat) :
    walk .fortyNine (n + 1) = ⟨(n % 49 + 1) / 7, (n % 49 + 1) % 7⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [walk, ih, Nat.add_mod n 1 49]
    clear ih
    have hm : n % 49 < 49 := Nat.mod_lt _ (by decide)
    generalize n % 49 = m at *
    revert m; decide

/-- 50-year reading: the Jubilee is every year that is a multiple of 50. -/
theorem isJubilee_fifty_eq (n : Nat) : isJubilee .fifty n = (decide (n ≥ 1) && n % 50 == 0) := by
  cases n with
  | zero => rfl
  | succ k =>
    simp only [isJubilee, kind, Nat.add_sub_cancel, walk_fifty, Nat.add_mod k 1 50]
    rw [decide_eq_true (show k + 1 ≥ 1 by omega)]
    have hm : k % 50 < 50 := Nat.mod_lt _ (by decide)
    generalize k % 50 = m at *
    revert m; decide

theorem isSabbatical_fifty_eq (n : Nat) :
    isSabbatical .fifty n = (decide (n ≥ 1) && n % 50 != 0 && n % 50 % 7 == 0) := by
  cases n with
  | zero => rfl
  | succ k =>
    simp only [isSabbatical, kind, Nat.add_sub_cancel, walk_fifty, Nat.add_mod k 1 50]
    rw [decide_eq_true (show k + 1 ≥ 1 by omega)]
    have hm : k % 50 < 50 := Nat.mod_lt _ (by decide)
    generalize k % 50 = m at *
    revert m; decide

theorem isJubilee_fortyNine_eq (n : Nat) :
    isJubilee .fortyNine n = (decide (n ≥ 2) && n % 49 == 1) := by
  match n with
  | 0 => rfl
  | 1 => rfl
  | k + 2 =>
    simp only [isJubilee, kind, show k + 2 - 1 = k + 1 by omega, walk_fortyNine,
      Nat.add_mod k 2 49]
    rw [decide_eq_true (show k + 2 ≥ 1 by omega), decide_eq_true (show k + 2 ≥ 2 by omega)]
    have hm : k % 49 < 49 := Nat.mod_lt _ (by decide)
    generalize k % 49 = m at *
    revert m; decide

theorem isSabbatical_fortyNine_eq (n : Nat) :
    isSabbatical .fortyNine n = (decide (n ≥ 1) && n % 7 == 0) := by
  match n with
  | 0 => rfl
  | 1 => rfl
  | k + 2 =>
    simp only [isSabbatical, kind, show k + 2 - 1 = k + 1 by omega, walk_fortyNine]
    have e : (k + 2) % 7 = (k % 49 + 2) % 7 := by omega
    rw [e, decide_eq_true (show k + 2 ≥ 1 by omega)]
    clear e
    have hm : k % 49 < 49 := Nat.mod_lt _ (by decide)
    generalize k % 49 = m at *
    revert m; decide

/-! ## Every 50th year, and 7 sabbaths of years before it -/

/-- 50-year reading: year `n` is a Jubilee exactly when it is a multiple of 50 (Leviticus 25:10). -/
theorem jubilee_fifty_iff (n : Nat) : isJubilee .fifty n = true ↔ n ≥ 1 ∧ n % 50 = 0 := by
  rw [isJubilee_fifty_eq]; simp

/-- 50-year reading: the sabbatical years are years 7, 14, ..., 49 of each 50-year cycle. -/
theorem sabbatical_fifty_iff (n : Nat) :
    isSabbatical .fifty n = true ↔ n ≥ 1 ∧ n % 50 ≠ 0 ∧ n % 50 % 7 = 0 := by
  rw [isSabbatical_fifty_eq]; simp [and_assoc]

/-- 49-year reading: the Jubilees are years 50, 99, 148, ...: the fiftieth year, then every 49 years. -/
theorem jubilee_fortyNine_iff (n : Nat) :
    isJubilee .fortyNine n = true ↔ n ≥ 2 ∧ n % 49 = 1 := by
  rw [isJubilee_fortyNine_eq]; simp

/-- 49-year reading: the sabbatical years are exactly the multiples of 7. -/
theorem sabbatical_fortyNine_iff (n : Nat) :
    isSabbatical .fortyNine n = true ↔ n ≥ 1 ∧ n % 7 = 0 := by
  rw [isSabbatical_fortyNine_eq]; simp

/-- In both readings the first Jubilee is the fiftieth year (Leviticus 25:10–11). -/
theorem first_jubilee_is_fiftieth (r : Reading) :
    isJubilee r 50 = true ∧ ∀ m, m < 50 → isJubilee r m = false := by
  cases r
  · refine ⟨(jubilee_fifty_iff 50).2 (by omega), fun m hm => ?_⟩
    cases e : isJubilee .fifty m
    · rfl
    · have := (jubilee_fifty_iff m).1 e; omega
  · refine ⟨(jubilee_fortyNine_iff 50).2 (by omega), fun m hm => ?_⟩
    cases e : isJubilee .fortyNine m
    · rfl
    · have := (jubilee_fortyNine_iff m).1 e; omega

/-- 50-year reading: after a Jubilee, the next is 50 years later, with none in between. -/
theorem jubilee_gap_fifty (j : Nat) (hj : isJubilee .fifty j = true) :
    isJubilee .fifty (j + 50) = true ∧ ∀ m, j < m → m < j + 50 → isJubilee .fifty m = false := by
  have := (jubilee_fifty_iff j).1 hj
  refine ⟨(jubilee_fifty_iff _).2 (by omega), fun m h1 h2 => ?_⟩
  cases e : isJubilee .fifty m
  · rfl
  · have := (jubilee_fifty_iff m).1 e; omega

/-- 49-year reading: after a Jubilee, the next is 49 years later, with none in between. -/
theorem jubilee_gap_fortyNine (j : Nat) (hj : isJubilee .fortyNine j = true) :
    isJubilee .fortyNine (j + 49) = true ∧
      ∀ m, j < m → m < j + 49 → isJubilee .fortyNine m = false := by
  have := (jubilee_fortyNine_iff j).1 hj
  refine ⟨(jubilee_fortyNine_iff _).2 (by omega), fun m h1 h2 => ?_⟩
  cases e : isJubilee .fortyNine m
  · rfl
  · have := (jubilee_fortyNine_iff m).1 e; omega

/-- A Jubilee year is never also a sabbatical year, in either reading. -/
theorem jubilee_not_sabbatical (r : Reading) (n : Nat) (h : isJubilee r n = true) :
    isSabbatical r n = false := by
  cases r
  · have := (jubilee_fifty_iff n).1 h
    cases e : isSabbatical .fifty n
    · rfl
    · have := (sabbatical_fifty_iff n).1 e; omega
  · have := (jubilee_fortyNine_iff n).1 h
    cases e : isSabbatical .fortyNine n
    · rfl
    · have := (sabbatical_fortyNine_iff n).1 e; omega

/-- In the 49 years before any Jubilee `j`, year `m` is a sabbatical year exactly when it lies
    1, 8, 15, 22, 29, 36 or 43 years before `j`: the 7 sabbaths of years of Leviticus 25:8. -/
theorem sabbaticals_before_jubilee (r : Reading) (j : Nat) (hj : isJubilee r j = true)
    (m : Nat) (h1 : j - 49 ≤ m) (h2 : m < j) : isSabbatical r m = true ↔ (j - m) % 7 = 1 := by
  cases r
  · have hj' := (jubilee_fifty_iff j).1 hj
    have hp : m % 50 = 50 - (j - m) := by omega
    rw [sabbatical_fifty_iff, hp, show m ≥ 1 ↔ True by simp; omega, true_and]
    have hd1 : j - m ≥ 1 := by omega
    have hd2 : j - m < 50 := by omega
    generalize j - m = d at *
    clear hp h1 h2 hj hj'
    revert hd1; revert hd2; revert d; decide
  · have := (jubilee_fortyNine_iff j).1 hj
    rw [sabbatical_fortyNine_iff]; omega

/-- Leviticus 25:8 in one line: exactly 7 sabbatical years fall in the 49 years before every
    Jubilee, in both readings. -/
theorem seven_sabbaticals_before_jubilee (r : Reading) (j : Nat) (hj : isJubilee r j = true) :
    ((List.range 49).filter fun i => isSabbatical r (j - 49 + i)).length = 7 := by
  have hj50 : j ≥ 50 := by
    cases r
    · have := (jubilee_fifty_iff j).1 hj; omega
    · have := (jubilee_fortyNine_iff j).1 hj; omega
  have key : ∀ i ∈ List.range 49,
      isSabbatical r (j - 49 + i) = decide ((49 - i) % 7 = 1) := by
    intro i hi
    have hi' : i < 49 := List.mem_range.1 hi
    have := sabbaticals_before_jubilee r j hj (j - 49 + i) (by omega) (by omega)
    rw [show j - (j - 49 + i) = 49 - i by omega] at this
    rw [Bool.eq_iff_iff, decide_eq_true_iff]; exact this
  rw [List.filter_congr key]
  decide

/-- The seventh sabbath of years is the year just before the Jubilee, so the land rests 2 years
    running (Leviticus 25:4, 25:11), the case Leviticus 25:20–22 answers. -/
theorem sabbatical_just_before_jubilee (r : Reading) (j : Nat) (hj : isJubilee r j = true) :
    isSabbatical r (j - 1) = true := by
  have := sabbaticals_before_jubilee r j hj (j - 1)
  cases r
  · have := (jubilee_fifty_iff j).1 hj
    rename_i h; exact (h (by omega) (by omega)).2 (by omega)
  · have := (jubilee_fortyNine_iff j).1 hj
    rename_i h; exact (h (by omega) (by omega)).2 (by omega)

/-- The 2 readings agree on every year up to the first Jubilee, then part: year 56 is a
    sabbatical year only in the 49-year reading, year 57 only in the 50-year reading. -/
theorem readings_agree_until_fifty_then_part :
    (∀ n, n ≤ 50 → isJubilee .fifty n = isJubilee .fortyNine n ∧
        isSabbatical .fifty n = isSabbatical .fortyNine n) ∧
      isSabbatical .fortyNine 56 = true ∧ isSabbatical .fifty 56 = false ∧
      isSabbatical .fifty 57 = true ∧ isSabbatical .fortyNine 57 = false := by
  simp only [isJubilee_fifty_eq, isJubilee_fortyNine_eq, isSabbatical_fifty_eq,
    isSabbatical_fortyNine_eq]
  decide

/-! ## The release of loans (Deuteronomy 15:1–2) -/

/-- Years from place `p` of a 50-year cycle to the next sabbatical year (0 inside one). -/
def waitFifty (p : Nat) : Nat := if p = 0 then 7 else (49 - p) % 7

/-- Years from a loan made in year `n` to the sabbatical year whose end releases it; 0 when the
    loan is made in a sabbatical year. The release falls at that year's end (Maimonides,
    Shemita veYovel 9:4). -/
def releaseWait (r : Reading) (n : Nat) : Nat :=
  match r with
  | .fifty => waitFifty (n % 50)
  | .fortyNine => (7 - n % 7) % 7

/-- The release year is a sabbatical year of the counter, and no sabbatical year comes before it. -/
theorem releaseWait_correct (r : Reading) (n : Nat) (h : n ≥ 1) :
    isSabbatical r (n + releaseWait r n) = true ∧
      ∀ i, i < releaseWait r n → isSabbatical r (n + i) = false := by
  cases r
  · have key : ∀ i, i ≤ 7 → isSabbatical .fifty (n + i) =
        ((n % 50 + i) % 50 != 0 && (n % 50 + i) % 50 % 7 == 0) := by
      intro i hi
      rw [isSabbatical_fifty_eq, decide_eq_true (show n + i ≥ 1 by omega), Nat.add_mod n i 50,
        Nat.mod_eq_of_lt (show i < 50 by omega), Bool.true_and]
    have fin : ∀ p, p < 50 → waitFifty p ≤ 7 ∧
        ((p + waitFifty p) % 50 != 0 && (p + waitFifty p) % 50 % 7 == 0) = true ∧
        ∀ i, i < waitFifty p → ((p + i) % 50 != 0 && (p + i) % 50 % 7 == 0) = false := by
      decide
    obtain ⟨hw, hs, hb⟩ := fin (n % 50) (Nat.mod_lt _ (by decide))
    simp only [releaseWait]
    exact ⟨(key _ hw).trans hs, fun i hi => (key i (by omega)).trans (hb i hi)⟩
  · simp only [releaseWait]
    refine ⟨(sabbatical_fortyNine_iff _).2 (by omega), fun i hi => ?_⟩
    cases e : isSabbatical .fortyNine (n + i)
    · rfl
    · have := (sabbatical_fortyNine_iff _).1 e; omega

/-- 49-year reading: every loan is released within 6 years of the year it was made. -/
theorem release_within_six_fortyNine (n : Nat) : releaseWait .fortyNine n ≤ 6 := by
  simp only [releaseWait]; omega

/-- 50-year reading: every loan is released within 7 years, and it takes 7 years only for a loan
    made in a Jubilee year, because the next sabbatical year is year 7 of the new cycle. -/
theorem release_within_seven_fifty (n : Nat) :
    releaseWait .fifty n ≤ 7 ∧ (releaseWait .fifty n = 7 ↔ n % 50 = 0) := by
  have fin : ∀ p, p < 50 → waitFifty p ≤ 7 ∧ (waitFifty p = 7 ↔ p = 0) := by decide
  exact fin (n % 50) (Nat.mod_lt _ (by decide))

end BibleLean.Calendar
