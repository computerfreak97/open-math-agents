E=ellinit([0,125,0,484,0]);
if(ellrank(E)[1..2]!=[0,0],error("rank"));
if(elltors(E)[1..2]!=[8,[4,2]],error("torsion"));
if(ellidentify(E)[1][1]!="3432g2",error("label"));
print("3432g2, rank 0, rational torsion C2 x C4");
