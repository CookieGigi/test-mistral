import pytest

from primes import is_prime, primes_up_to


@pytest.mark.parametrize("n", [-7, -1, 0, 1])
def test_less_than_two_is_not_prime(n):
    assert not is_prime(n)


@pytest.mark.parametrize("n", [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 97, 7919])
def test_small_primes(n):
    assert is_prime(n)


@pytest.mark.parametrize(
    "n", [4, 6, 8, 9, 10, 15, 21, 25, 27, 100, 7917, 7921]
)
def test_composites(n):
    assert not is_prime(n)


def test_two_is_the_only_even_prime():
    assert is_prime(2)
    for n in range(4, 100, 2):
        assert not is_prime(n)


def test_squares_of_primes_are_not_prime():
    for p in [2, 3, 5, 7, 11, 13]:
        assert not is_prime(p * p)


def test_primes_up_to_small_limits():
    assert primes_up_to(-1) == []
    assert primes_up_to(0) == []
    assert primes_up_to(1) == []
    assert primes_up_to(2) == [2]
    assert primes_up_to(10) == [2, 3, 5, 7]
    assert primes_up_to(20) == [2, 3, 5, 7, 11, 13, 17, 19]


def test_primes_up_to_100_count():
    assert len(primes_up_to(100)) == 25


def test_primes_up_to_matches_is_prime():
    limit = 200
    assert primes_up_to(limit) == [n for n in range(limit + 1) if is_prime(n)]


def test_largest_prime_below_limit_is_included():
    assert primes_up_to(97)[-1] == 97
    assert 97 not in primes_up_to(96)
