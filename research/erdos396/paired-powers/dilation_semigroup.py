"""Compute the rational carry signatures, rare-mask degree and leading coefficient."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb, factorial


def signature_weights(centers):
    assert len(set(centers)) == len(centers) and min(centers) > 0
    endpoints = sorted({Fraction(j, 2*d) for d in centers for j in range(2*d+1)})
    weights = Counter()
    for left, right in zip(endpoints, endpoints[1:]):
        signature = tuple((2*d*left).__floor__() % 2 for d in centers)
        weights[signature] += right-left
    assert sum(weights.values()) == 1
    return weights


def rare_mask(centers, deficits, minima):
    """Exact counts on deficit coordinates, lower bounds on all remaining ones."""
    exact = tuple(deficits)
    assert exact and set(exact).isdisjoint(minima) and set(exact)|set(minima)==set(centers)
    chosen = [centers.index(d) for d in exact]
    others = [centers.index(d) for d in minima]
    weights = signature_weights(centers)
    all_low = {v:weight for v,weight in weights.items() if all(v[j]==0 for j in chosen)}
    base = sum(all_low.values())
    locked = [j for j in others if not any(v[j] for v in all_low)]
    active = Counter()
    for signature, weight in weights.items():
        if signature not in all_low:
            active[tuple(signature[j] for j in chosen+locked)] += weight/base
    target = tuple(deficits[d] for d in exact)
    bounds = tuple(minima[centers[j]] for j in locked)
    zero = (0,)*(len(chosen)+len(locked))
    states = {zero: Fraction(1)}
    possibilities = []
    for degree in range(1+sum(target)):
        coeff = sum(weight for state,weight in states.items()
                    if state[:len(chosen)] == target and state[len(chosen):] == bounds)
        if coeff:
            possibilities.append((degree,coeff/factorial(degree)))
        later = Counter()
        for state, weight in states.items():
            for signature, ratio in active.items():
                new = tuple(x+y for x,y in zip(state,signature))
                if any(x>y for x,y in zip(new,target)):
                    continue
                capped = new[:len(chosen)] + tuple(min(x,y) for x,y in zip(new[len(chosen):],bounds))
                later[capped] += weight*ratio
        states = later
    return base, tuple(centers[j] for j in locked), possibilities


def distribution(centers, levels):
    weights = signature_weights(centers)
    states = {(0,)*len(centers): Fraction(1)}
    for _ in range(levels):
        later = Counter()
        for state,prob in states.items():
            for signature,weight in weights.items():
                later[tuple(x+y for x,y in zip(state,signature))] += prob*weight
        states = later
    return states


def actual_supply(n,p):
    supply = 0
    modulus = p
    while modulus <= 2*n:
        supply += 2*(n%modulus) >= modulus
        modulus *= p
    return supply


def main():
    centers = (1,2,4,3,5)
    for deficit in (0,1,2):
        result = rare_mask(centers, {1:0,2:0,4:deficit}, {3:1,5:1})
        print('supply at 1,2,4:', (0,0,deficit), 'demand at both 3 and 5: 1',
              'zero mass, locked, degree coefficients:', result)
        if deficit==0:
            assert not result[-1]
        if deficit==1:
            assert result[-1]==[(1,Fraction(2,3))]
    checked = 0
    for count in range(2,5):
        for centers in combinations(range(1,6),count):
            for omitted in centers:
                deficits = {d: (d % 2) for d in centers if d!=omitted}
                minima = {omitted:1}
                base,locked,coeffs = rare_mask(centers,deficits,minima)
                # Remove free success constraints for the exact finite coefficient identity.
                full = distribution(centers,4)
                compare = sum(prob for state,prob in full.items()
                              if all(state[centers.index(d)]==n for d,n in deficits.items())
                              and all(state[centers.index(d)]>=minima[d] for d in locked))
                actual = sum(base**4*factorial(k)*comb(4,k)*c for k,c in coeffs)
                assert actual==compare, (centers,deficits,actual,compare)
                checked += 1
    print('finite multinomial comparisons',checked)
    residues = 0
    for K in range(6):
        for p in (2,3,5,7,11,13,17,19):
            for n in range(1,101):
                upper = sum(actual_supply((2**j)*n,p) for j in range(K+1))
                for d in range(1,2**K+1):
                    assert actual_supply(d*n,p) <= upper
                    residues+=1
    print('valuation cover checks',residues)


if __name__=='__main__':
    main()
