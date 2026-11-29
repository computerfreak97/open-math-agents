"""Compute optimal rational integralizing factors for individual linear binomial sequences.

A supplied positive integer C must already clear the denominators. Positions start at n=first.
The sample runner uses tiny certified C's. All arithmetic after selecting the prime list is exact.
"""

from collections import deque
from fractions import Fraction
from math import comb


def read_primes(n):
    """Prime factors by trial division. Large examples can instead supply a certified prime list."""
    assert n > 0
    p = 2
    while p * p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        yield n


def valuation(n, p):
    assert n > 0
    z = 0
    while n % p == 0:
        z += 1
        n //= p
    return z


def kernel_value(n, p, summands, factors):
    a, b = (m * n + c for m, c in summands)
    carry = total = 0
    while a or b:
        a, x = divmod(a, p)
        b, y = divmod(b, p)
        carry = (x + y + carry) // p
        total -= carry
    return total + sum(k * valuation(m * n + c, p) for m, c, k in factors)


def ceil_div(a, b):
    return -((-a) // b)


class PrimeGraph:
    def __init__(self, p, summands, factors, first):
        self.p = p
        forms = list(summands) + [(m, c) for m, c, _ in factors]
        self.slopes = tuple(m for m, c in forms)
        self.exponents = tuple(k for m, c, k in factors)
        start = tuple(m * first + c for m, c in forms)
        assert (
            min(self.slopes) >= 0 and min(start) >= 0 and all(b > 0 for b in start[2:])
        )
        self.initial = (start, 0, (1 << len(factors)) - 1)
        self.states = [self.initial]
        self.index = {self.initial: 0}
        self.edges = []
        self.tails = []
        for state in self.states:
            transitions = []
            for digit in self.breakpoints(state):
                dest, w = self.step(state, digit)
                if dest not in self.index:
                    self.index[dest] = len(self.states)
                    self.states.append(dest)
                transitions.append((self.index[dest], w, digit))
            self.edges.append(transitions)
            self.tails.append(self.finish(state))

    def breakpoints(self, state):
        p = self.p
        carry, c, mask = state
        cuts = {0, p}
        # All affine quotients and the outgoing Kummer carry are constant on these intervals.
        forms = list(zip(self.slopes, carry)) + [
            (sum(self.slopes[:2]), sum(carry[:2]) + c)
        ]
        for slope, offset in forms:
            if slope == 0:
                continue
            low = offset // p
            high = (slope * (p - 1) + offset) // p
            for t in range(low + 1, high + 1):
                cuts.add(ceil_div(t * p - offset, slope))
        # A still active factor can switch off at every digit except its isolated zero residue.
        for i, (slope, offset) in enumerate(zip(self.slopes[2:], carry[2:])):
            if not (mask >> i) & 1 or slope % p == 0:
                continue
            z = -offset * pow(slope, -1, p) % p
            cuts.update([z, z + 1])
        return sorted(k for k in cuts if 0 <= k < p)

    def step(self, state, digit):
        carry, c, mask = state
        outputs = [divmod(m * digit + s, self.p) for m, s in zip(self.slopes, carry)]
        c = (outputs[0][1] + outputs[1][1] + c) // self.p
        w = -c
        for i, (_, x) in enumerate(outputs[2:]):
            if mask >> i & 1:
                if x:
                    mask &= ~(1 << i)
                else:
                    w += self.exponents[i]
        return (tuple(t for t, x in outputs), c, mask), w

    def finish(self, state):
        score = 0
        while any(state[0]) or state[1] or state[2]:
            before = state
            state, w = self.step(state, 0)
            assert state != before, "zero factor would have an infinite valuation"
            score += w
        return score

    def solve(self):
        # H[s] bounds all scores of finite digit continuations, including stopping at s.
        H = self.tails[:]
        for _ in range(len(H)):
            new = [
                max([terminal] + [w + H[t] for t, w, r in adj])
                for terminal, adj in zip(self.tails, self.edges)
            ]
            if new == H:
                break
            H = new
        else:
            raise ValueError("reachable positive cycle: no bound at this prime")
        for s, adj in enumerate(self.edges):
            assert H[s] >= self.tails[s] and all(H[s] >= w + H[t] for t, w, r in adj)
        # On tight edges a shortest path to a tight terminal gives an attaining integer.
        back = {0: None}
        q = deque([0])
        while q:
            s = q.popleft()
            if H[s] == self.tails[s]:
                break
            for t, w, digit in self.edges[s]:
                if t not in back and H[s] == w + H[t]:
                    back[t] = (s, digit)
                    q.append(t)
        else:
            raise AssertionError("upper potential has no attaining path")
        digits = []
        while back[s] is not None:
            s, digit = back[s]
            digits.append(digit)
        x = 0
        for digit in digits:
            x = x * self.p + digit
        return H[0], x, H


def optimum(summands, factors, first, clearing, prime_list=None):
    """summands give the two binomial lower parts. Positive factor exponents are denominators."""
    parts = [a * first + b for a, b in summands]
    value = Fraction(comb(sum(parts), parts[0]))
    for a, b, k in factors:
        value *= Fraction(a * first + b) ** (-k)
    scaled = value * clearing
    assert scaled.denominator == 1 and scaled > 0
    if prime_list is None:
        prime_list = read_primes(clearing * scaled.numerator)
    scale = Fraction(1)
    proof = []
    for p in prime_list:
        graph = PrimeGraph(p, summands, factors, first)
        exp, x, potential = graph.solve()
        n = x + first
        assert kernel_value(n, p, summands, factors) == exp
        scale *= Fraction(p) ** exp
        proof.append((p, exp, n, len(potential)))
    return scale, proof


def replay():
    cases = [
        ("Callan binom(5n,2n), n>=1", [(2, 0), (3, 0)], [], 1, 1, Fraction(1, 5)),
        ("Callan binom(4n,2n-1), n>=2", [(2, -1), (2, 1)], [], 2, 1, Fraction(1, 8)),
        ("same sequence including n=1", [(2, -1), (2, 1)], [], 1, 1, Fraction(1, 4)),
        (
            "two prescribed forward rows",
            [(1, 0), (1, 0)],
            [(1, 1, 1), (1, 2, 1)],
            0,
            6,
            Fraction(6),
        ),
        (
            "central binomial times (n+1)(2n-1) inverse",
            [(1, 0), (1, 0)],
            [(1, 1, 1), (2, -1, 1)],
            1,
            3,
            Fraction(3),
        ),
    ]
    for name, b, f, n, c, want in cases:
        answer, proof = optimum(b, f, n, c)
        assert answer == want, (name, answer, want)
        print(name, answer, proof)
        for p, e, witness, size in proof:
            assert all(kernel_value(i, p, b, f) <= e for i in range(n, n + 500))
    large = PrimeGraph(1000000007, [(2, 0), (3, 0)], [], 1)
    assert large.solve()[0] == 0
    print(
        "large prime: states",
        len(large.states),
        "digit intervals",
        sum(map(len, large.edges)),
    )
    try:
        PrimeGraph(5, [(1, 0), (1, 0)], [(1, 0, 1)], 1).solve()
    except ValueError:
        print("new downward endpoint n: unbounded at p=5")
    else:
        raise AssertionError("positive cycle missed")


if __name__ == "__main__":
    replay()
