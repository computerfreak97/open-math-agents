"""Exhaust the alternating forest bounds on all simple graphs on five vertices."""
from itertools import combinations

n = 5
edges = list(combinations(range(n),2))
number = 1 << len(edges)
forest_data = []
for selected in range(number):
    if selected.bit_count() >= n:
        continue
    components = list(range(n))
    blocked = 0
    cycle = False
    for e in reversed(range(len(edges))):
        u,v = edges[e]
        if components[u] == components[v]:
            if selected & (1 << e):
                cycle = True
                break
            blocked |= 1 << e
        elif selected & (1 << e):
            source,target = components[u],components[v]
            components = [target if x == source else x for x in components]
    if not cycle:
        forest_data.append((selected,blocked,selected.bit_count()))

checks = 0
for graph in range(number):
    nbc = [0]*n
    for selected,blocked,size in forest_data:
        if selected & ~graph == 0 and blocked & graph == 0:
            nbc[size] += 1
    actual = int(graph==0)
    partial = 0
    for h,count in enumerate(nbc):
        partial += (-1)**h * count
        assert (partial-actual)*(-1)**h >= 0
        checks += 1
    assert partial == actual
print(f'{number} graphs; {len(forest_data)} candidate forests; {checks} alternating truncation checks')
