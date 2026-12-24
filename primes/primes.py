"""Simple prime-number algorithms."""


def is_prime(n: int) -> bool:
    """Return True if n is a prime number, using trial division."""
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    divisor = 3
    while divisor * divisor <= n:
        if n % divisor == 0:
            return False
        divisor += 2
    return True


def primes_up_to(limit: int) -> list[int]:
    """Return the list of prime numbers less than or equal to limit."""
    return [n for n in range(limit + 1) if is_prime(n)]
