"""Check all signed seven-row prescriptions allowing one nonsquare branch."""
from collections import Counter
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'nested-square-obstruction'))
from check_outer import RANK_ZERO, always_good, complete_table, fixed_subtuple


def main(path):
    table=complete_table(Path(path))
    counts=Counter()
    for residue in (1,5,7,11,13,17,19,23):
        failed=sorted(a for r in (1,5,7,11,13,17,19) for a in (r,-r)
                      if not always_good(residue,a))
        for covered in failed:
            required=[a for a in failed if a!=covered]
            if fixed_subtuple(required,table):
                counts['GJX complete five-subset']+=1
            elif any(set(r)<=set(required) for r in RANK_ZERO):
                counts['rank-zero four-subset']+=1
            else:
                raise AssertionError((residue,covered,required))
    assert list(sorted(counts.values()))==[4,52]
    print(dict(counts))


if __name__=='__main__':
    main(sys.argv[1])
