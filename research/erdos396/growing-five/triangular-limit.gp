E=ellinit([0,53,0,196,0]);
if (ellrank(E)[1..2]!=[0,0],error("rank bound"));
if (elltors(E)[1..2]!=[8,[4,2]],error("torsion"));
print(ellidentify(E)[1][1]," rank 0, rational torsion [4,2]");
