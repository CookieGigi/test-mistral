/-!
# Prime numbers: specification and proofs

`isPrime` mirrors the Python `is_prime` function in `primes.py` at the
specification level: rather than trial division up to √n, it checks every
candidate divisor `d` with `2 ≤ d < n`. The theorems below prove that this
boolean predicate is equivalent to the mathematical definition of
primality, and compute concrete examples with `native_decide`.

Run with: `lean Primes.lean` (no dependencies beyond Lean itself).
-/

/-- The mathematical definition of primality. -/
def Prime (n : Nat) : Prop :=
  2 ≤ n ∧ ∀ m, m ∣ n → m = 1 ∨ m = n

/-- True when `n` has a divisor `d` with `2 ≤ d < n`. -/
def hasDivisor (n : Nat) : Bool :=
  (List.range n).any fun d => decide (2 ≤ d) && (n % d == 0)

/-- Boolean prime predicate, mirroring `is_prime` in `primes.py`. -/
def isPrime (n : Nat) : Bool :=
  decide (2 ≤ n) && !hasDivisor n

/-- Prime numbers up to `limit`, mirroring `primes_up_to` in `primes.py`. -/
def primesUpTo (limit : Nat) : List Nat :=
  (List.range (limit + 1)).filter isPrime

theorem hasDivisor_eq_true_iff (n : Nat) :
    hasDivisor n = true ↔ ∃ d, d < n ∧ 2 ≤ d ∧ n % d = 0 := by
  unfold hasDivisor
  rw [List.any_eq_true]
  constructor
  · rintro ⟨d, hd, h⟩
    rw [Bool.and_eq_true] at h
    rcases h with ⟨hd2, hmod⟩
    rw [decide_eq_true_eq] at hd2
    rw [Nat.beq_eq_true_eq] at hmod
    exact ⟨d, List.mem_range.mp hd, hd2, hmod⟩
  · rintro ⟨d, hdn, hd2, hmod⟩
    refine ⟨d, List.mem_range.mpr hdn, ?_⟩
    rw [Bool.and_eq_true]
    exact ⟨decide_eq_true_eq.mpr hd2, (Nat.beq_eq_true_eq _ _).mpr hmod⟩

/-- Correctness: `isPrime` decides exactly the `Prime` predicate. -/
theorem isPrime_iff_prime (n : Nat) : isPrime n = true ↔ Prime n := by
  unfold isPrime Prime
  rw [Bool.and_eq_true]
  constructor
  · rintro ⟨hn2, hnd⟩
    rw [Bool.not_eq_true'] at hnd
    have hn2' : 2 ≤ n := of_decide_eq_true hn2
    refine ⟨hn2', ?_⟩
    intro m hm
    have hmod : n % m = 0 := Nat.mod_eq_zero_of_dvd hm
    by_cases hm1 : m = 1
    · exact Or.inl hm1
    by_cases hmn : m = n
    · exact Or.inr hmn
    by_cases hm0 : m = 0
    · subst m
      rw [Nat.zero_dvd] at hm
      subst n
      omega
    have hnpos : 0 < n := by omega
    have hm_le : m ≤ n := Nat.le_of_dvd hnpos hm
    have hm_lt : m < n := by omega
    have hm2 : 2 ≤ m := by omega
    have hdiv : hasDivisor n = true :=
      (hasDivisor_eq_true_iff n).mpr ⟨m, hm_lt, hm2, hmod⟩
    simp [hdiv] at hnd
  · rintro ⟨hn2, hdiv⟩
    refine ⟨decide_eq_true_eq.mpr hn2, ?_⟩
    rw [Bool.not_eq_true']
    unfold hasDivisor
    rw [List.any_eq_false]
    intro d hd h
    rw [List.mem_range] at hd
    rw [Bool.and_eq_true] at h
    rcases h with ⟨hd2, hmod⟩
    rw [decide_eq_true_eq] at hd2
    rw [Nat.beq_eq_true_eq] at hmod
    have hdvd : d ∣ n := Nat.dvd_of_mod_eq_zero hmod
    rcases hdiv d hdvd with (hd1 | hdn)
    · subst d
      omega
    · subst d
      omega

theorem zero_not_prime : isPrime 0 = false := by native_decide
theorem one_not_prime : isPrime 1 = false := by native_decide
theorem two_prime : isPrime 2 = true := by native_decide
theorem seven_prime : isPrime 7 = true := by native_decide
theorem nine_not_prime : isPrime 9 = false := by native_decide
theorem ninetySeven_prime : isPrime 97 = true := by native_decide
theorem ninetyNine_not_prime : isPrime 99 = false := by native_decide

theorem primesUpTo_zero : primesUpTo 0 = [] := by native_decide
theorem primesUpTo_two : primesUpTo 2 = [2] := by native_decide
theorem primesUpTo_twenty : primesUpTo 20 = [2, 3, 5, 7, 11, 13, 17, 19] := by
  native_decide

/-- The proven-correct predicate confirms the concrete computations. -/
theorem prime_two : Prime 2 := (isPrime_iff_prime 2).mp two_prime
theorem prime_seven : Prime 7 := (isPrime_iff_prime 7).mp seven_prime
theorem not_prime_nine : ¬ Prime 9 := by
  rw [← isPrime_iff_prime, nine_not_prime]
  exact Bool.false_ne_true
