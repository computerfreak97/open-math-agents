"""Enumerate the dyadic carry masks and check the independent exterior margins."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from eighth import prior


def main():
    checked=0
    for largest_bit in range(1,8):
        grid=1<<largest_bit
        for mask in range(1,grid):
            bits=[j for j in range(largest_bit) if mask>>j & 1]
            counts=Counter(tuple((2**j*(2*k+1)%(2*grid))>=grid for j in bits)
                           for k in range(grid))
            assert set(counts)==set(product([False,True],repeat=len(bits)))
            assert set(counts.values())=={grid//(1<<len(bits))}
            checked+=1
    print('dyadic finite mask tables',checked)
    for times,cutoff in [(1,F(1,4)),(2,F(1,5)),(3,F(19,100)),(4,F(9,50))]:
        loss=times*17*prior.intensity(cutoff)[1]
        print('tested dilations',times,'exterior cutoff',cutoff,'surviving fraction',float(1-loss))
        assert loss<1
    # For one exceptional site and one fully paid site, reserve is positive
    # even after the smooth site's first-power loss, for every listed example.
    for times,cutoff in [(1,F(1,4)),(2,F(1,5))]:
        assert times*(F(16,2**14)+17*prior.intensity(cutoff)[1])<1


if __name__=='__main__':main()
