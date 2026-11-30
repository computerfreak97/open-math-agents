"""Compare the monic polynomials up to their constant coefficients."""
from collections import defaultdict
from itertools import combinations_with_replacement

EXPECTED = {
    3: [((-3,0,0),(-2,-2,1)), ((-3,1,2),(-2,-1,3)),
        ((-2,1,1),(-1,-1,2)), ((-1,2,2),(0,0,3))],
    4: [((-4,2,2),(-2,-2,4)), ((-2,1,1),(-1,-1,2))],
    5: [((-2,1,1),(-1,-1,2))],
}

def coefficients(roots):
    terms = [1]
    for root in roots:
        terms = [terms[0]] + [y-root*x for x,y in zip(terms,terms[1:])] + [-root*terms[-1]]
    return terms

for trace in [3,4,5]:
    levels = sorted({-2,-1,0,1,2} | ({-trace,trace} if trace < 5 else set()))
    for degree in range(3,7):
        moments = defaultdict(list)
        polynomials = defaultdict(list)
        for roots in combinations_with_replacement(levels,degree):
            key = tuple(sum(x**k for x in roots) for k in range(1,degree))
            moments[key].append(roots)
            polynomials[tuple(coefficients(roots)[:-1])].append(roots)
        def collisions(groups):
            return sorted(tuple(matches) for matches in groups.values() if len(matches)>1)
        found = collisions(moments)
        assert found == collisions(polynomials)
        assert found == sorted(EXPECTED[trace] if degree==3 else [])
        print(f'trace class {trace} degree {degree}: {len(found)} collisions')
        for pair in found:
            print(' ', pair)
