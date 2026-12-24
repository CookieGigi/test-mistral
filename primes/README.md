# primes

A simple prime-number algorithm in Python, with a pytest test suite and a
Lean proof suite.

## Files

- `primes.py` — `is_prime(n)` (trial division up to √n) and
  `primes_up_to(limit)`.
- `test_primes.py` — pytest suite covering edge cases, primes, composites,
  and the listing function.
- `Primes.lean` — a specification-level mirror of the algorithm plus
  machine-checked proofs, including full correctness:
  `isPrime n = true ↔ Prime n`.

## Run the tests

```sh
python3 -m pytest test_primes.py -v
```

## Run the proofs

Requires the [Lean 4](https://lean-lang.org/) toolchain (any recent stable
version; no mathlib or other dependencies needed):

```sh
lean Primes.lean
```

A silent run means every theorem compiled successfully. The Lean `isPrime`
checks all candidate divisors `2 ≤ d < n` instead of stopping at √n, which
keeps the correctness proof simple; the Python version is the optimized one.
