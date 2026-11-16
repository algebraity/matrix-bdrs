#!/usr/bin/env python3
"""Reuse guarded five-q continuation to remove one of the twelve-row blocks.

Only model preparation changes: the source has two positive length-six
blocks and the endpoint retains one. The audited balance/chain-rule
evaluator and continuation driver are shared with the18-row search.
"""
from fractions import Fraction as Q

import mpmath as mp

import remove_six_row_blocks_unanchored as driver


def prepare(data, kept, controls):
    number = driver.previous.number
    seeds = [[Q(v) for v in row] for row in data["seed_centers"]]
    seeds = [[number(v/row[0]) for v in row] for row in seeds]
    masses = [number(Q(v)) for v in data["weight_centers"]]
    q = [number(Q(v)) for v in data["q"]]
    assert len(seeds) == len(masses) == 2
    assert all(len(row) == 6 and min(row)>0 for row in seeds)
    assert min(masses)>0 and len(q)==6 and min(q)>0 and q[4]==1
    assert kept in ([0],[1]) and controls==[0,1,2,3,5]
    z = [q[(j+1)%6]**2/q[(j+2)%6] for j in range(6)]
    raw = [z[j]/q[j] for j in range(6)]
    config = {"seeds":seeds,"masses":masses,"q":q,"kept":kept,
              "removed":[i for i in range(2) if i not in kept],
              "controls":controls,"seed_count":6,"scale":[v/sum(raw) for v in raw],"anchor":None}
    i = kept[0]
    values = [mp.log(v) for v in seeds[i][1:]]+[mp.log(masses[i])]
    values += [mp.log(q[j]) for j in controls]
    return config, values


if __name__=="__main__":driver.main(prepare)
