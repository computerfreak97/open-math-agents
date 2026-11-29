\\ Independent rank and torsion checks for the two single rational fibers.
E=ellinit([0,-6,0,9*(1-22^2),0]);
R=ellrank(E); T=elltors(E); print("u=22 rank interval ",R[1..2],", torsion ",T[1..2]);
if(R[2]!=0||T[1]!=4,error("specialization failed"));
E=ellinit([0,-15,0,36,0]);R=ellrank(E);T=elltors(E);print("static ratio rank interval ",R[1..2],", torsion ",T[1..2]);
if(R[2]!=0||T[1]!=4,error("static exclusion failed"));
quit
