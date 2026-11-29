"""Evaluate discretized upper/lower integral sums for the powered-row density.

Floating-point FFT and special functions are used for numerical checks, not
interval arithmetic. The bin widths bound the exact nonnegative integrals
before the numerical evaluation.
"""
from argparse import ArgumentParser
from math import ceil, floor, log
from scipy.signal import fftconvolve
from scipy.special import bdtr
import numpy as np


def evaluate(power, surplus, bins, orders):
    s = power * surplus
    weights = np.zeros(bins)
    for j in range(4*s+160):
        mass = 1.0 if j < s else bdtr(s-1, j, 0.5)
        lo = power/(power+j+1)
        hi = power/(power+j)
        for i in range(floor(bins*lo), min(bins,ceil(bins*hi))):
            left = max(lo, i/bins)
            right = min(hi,(i+1)/bins)
            if right > left:
                weights[i] += mass*log(right/left)
    convolution = np.array([1.0])
    lower = upper = 1.0
    for k in range(1,orders+2):
        convolution = fftconvolve(convolution,weights)[:bins+1]/k
        under = sum(convolution[:bins-k+1])
        over = sum(convolution)
        if k % 2:
            lower -= over
            if k <= orders:
                upper -= under
        else:
            lower += under
            upper += over
    return lower,upper


parser=ArgumentParser()
parser.add_argument("--powers", nargs="+", type=int, default=[1,10,100,1000])
parser.add_argument("--surplus",type=int,default=1)
parser.add_argument("--bins",type=int,default=65536)
parser.add_argument("--orders",type=int,default=16)
args=parser.parse_args()
assert args.orders%2==0 and args.surplus>=1 and all(d>=1 for d in args.powers)
for power in args.powers:
    low,high=evaluate(power,args.surplus,args.bins,args.orders)
    print(f"D={power}: approximate integral bracket {low:.9f} to {high:.9f}")
