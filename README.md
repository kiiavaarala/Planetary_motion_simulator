bash:

gfortran verlet_mod.f90 main.f90 -o a.out

./a.out



inputfile:

1. N : integer (number of objects)

2. m : integer (screen info)

3. k : integer (how often to save data)

4. masses in Solar masses (each in their own row)

5. positions in AU: x y z (each in their own row)

6. velocities in AU/yr: x y z (each in their own row) (first object must be at 0 0 0 )
