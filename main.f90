
program planetary_motion_simulator
  use verlet_mod
  implicit none

  !Variable declarations:
  type(vector),allocatable::pos(:),vel(:),result(:,:)
  integer(kind=8)::N,m,k,i,steps,j
  real(kind=8), allocatable::mass(:)
  real(kind=8)::G,t, timestep,time
  character(20) :: fm='(3ES20.10)'

  !!!!!!Initial conditions and constants
  G=4*pi**2 !gravitational constant
  t= 12 !Total lenght of the simulation in yrs (Jupiter period = 12 yr)
  steps=12000 !Number of steps
  timestep = t/steps !Lenght of timestep (in yrs)

  !input data read and save 
  open(unit=10, file='inputdata_solarsystem.txt', status='old', action='read')

  read(10,*) N
  read(10,*) m
  read(10,*) k

  !Let's allocate the arrays
  allocate(mass(N))
  allocate(pos(N))
  allocate(vel(N))

  !Mass read
  do i=1,N
     read(10,*)mass(i)
  end do

  !initial position read
 do i=1,N
     read(10,*) pos(i)%x, pos(i)%y, pos(i)%z
  end do

  !Initial velocity read

  do i = 1,N
     read(10,*) vel(i)%x, vel(i)%y, vel(i)%z
  end do

  close(10)

  !Sun velocity calculation
  do i=2,N
     vel(1)%x = vel(1)%x+(mass(i)*vel(i)%x / mass(1))
     vel(1)%y = vel(1)%y+(mass(i)*vel(i)%y / mass(1))
     vel(1)%z = vel(1)%z+(mass(i)*vel(i)%z / mass(1))
  end do

  !Angular momentum concervation: Sun rotates to the other direction than all the other planets:

 vel(1)%y = -vel(1)%y


!!!Main program:

  !Allocate result array:
  allocate(result(N,steps))

  !Simulation:
  result =  velocity_verlet(pos, vel, mass, N, steps, timestep)

  !We need to save the results for relocation to Python to get plots
  open(unit=20, file='outputdata_solarsystem.txt', status='replace', action='write')

  do i=1,N
     do j=1,steps,k
        write(20,fm) result(i,j) 
     end do
   write(20,*)
end do

  close(20)


!!!Information print:

  print*,"The number of objects:",N
  print*

  print*,"Situation at the beginning of the simulation:"

  time=0

  do j = 1,steps,m
     print*,"Time:",time, "yrs"
     print*,"Steps from the beginning simulation:",j-1
     do i = 1,N
        print*,"Object number:",i
        print*,"Current position:"
        print fm, result(i,j)
     end do
     time = time+m*timestep
     print*
  end do

  !Final positions:

  print*, "Final positions:"
  do i = 1,N
     print*,"Object number:",i
     print*,result(i,steps)
  end do

  print*
  print*,"Number of iteration steps written to output file:", steps / k
  print*
  print*, "The object number is the number in which order the objects are written to input file."
          
end program planetary_motion_simulator



  

  
