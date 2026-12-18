

module verlet_mod
  implicit none

  !Vector type variable
  type :: vector
     real(kind=8)::x,y,z
  end type vector
  
!pi:
  real(kind=8), parameter :: pi = acos(-1.0d0)

contains
  
    !For force calculation
    function force(pos, component,index, mass, size) result(ff)
      implicit none
      
    character,intent(in)::component
    integer(kind=8),intent(in)::size, index
    type(vector),intent(in)::pos(size)
    real(kind=8),intent(in)::mass(size)
    real(kind=8)::G,r
    real(kind=8)::ff
    integer(kind=8)::j

    ff=0 !First set to 0
    G=4*pi**2 !Gravitional constant
    
       do j=1,size
          !Not to calculate self
          if (index/=j) then
             
             !total distance:
             r=sqrt((pos(index)%x-pos(j)%x)**2+(pos(index)%y-pos(j)%y)**2+(pos(index)%z-pos(j)%z)**2)
             
             !Force components
             if (component=='x') then
                ff=ff+(G*mass(index)*mass(j)*(pos(j)%x-pos(index)%x) / r**3)
                
             else if (component=='y') then
                ff=ff+(G*mass(index)*mass(j)*(pos(j)%y-pos(index)%y) / r**3)
                
             else if (component=='z') then
                ff=ff+(G*mass(index)*mass(j)*(pos(j)%z-pos(index)%z) / r**3)
                
             end if
             end if
          end do
       
     end function force


     !Velocity verlet calculation function:
     recursive function velocity_verlet(pos_i, vel_i, mass, N, steps, timestep)result(pos)
       
       integer(kind=8), intent(in)::N,steps
       real(kind=8),intent(in)::timestep
       type(vector),intent(in)::pos_i(N),vel_i(N)
       real(kind=8), intent(in)::mass(N)
       integer(kind=8)::k,j,i
       type(vector),allocatable::pos(:,:),vel(:,:),acc(:,:)

       !allocation:
       allocate(pos(N,steps+1))
       allocate(vel(N,steps+1))
       allocate(acc(N,steps+1))
       
       !Initial acceleration
       do k=1,N
          acc(k,1)%x=force(pos_i,'x',k,mass,N) / mass(k)
          acc(k,1)%y=force(pos_i,'y',k,mass,N) / mass(k)
          acc(k,1)%z=force(pos_i,'z',k,mass,N) / mass(k)
       end do

       !initial position
       do k=1,N
          pos(k,1)%x=pos_i(k)%x
          pos(k,1)%y=pos_i(k)%y
          pos(k,1)%z=pos_i(k)%z
       end do

       !Initial velocity

       do k=1,N
          vel(k,1)%x=vel_i(k)%x
          vel(k,1)%y=vel_i(k)%y
          vel(k,1)%z=vel_i(k)%z
       end do

       !Velocity verlet operation:

       do i=1,steps
          
             
          !position update
          do j=1,N
             pos(j,i+1)%x=pos(j,i)%x+vel(j,i)%x*timestep+0.5*acc(j,i)%x*timestep**2
             pos(j,i+1)%y=pos(j,i)%y+vel(j,i)%y*timestep+0.5*acc(j,i)%y*timestep**2
             pos(j,i+1)%z=pos(j,i)%z+vel(j,i)%z*timestep+0.5*acc(j,i)%z*timestep**2
          end do

          

          !Acceleration update
          do j=1,N
             acc(j,i+1)%x=force(pos(:,i+1),'x',j,mass,N)/mass(j)
             acc(j,i+1)%y=force(pos(:,i+1),'y',j,mass,N)/mass(j)
             acc(j,i+1)%z=force(pos(:,i+1),'z',j,mass,N)/mass(j)
          end do

          

          !Velocity update
          do j=1,N
             vel(j,i+1)%x=vel(j,i)%x+0.5*(acc(j,i)%x+acc(j,i+1)%x)*timestep
             vel(j,i+1)%y=vel(j,i)%y+0.5*(acc(j,i)%y+acc(j,i+1)%y)*timestep
             vel(j,i+1)%z=vel(j,i)%z+0.5*(acc(j,i)%z+acc(j,i+1)%z)*timestep
          end do

       end do

     end function velocity_verlet

   end module verlet_mod

   
   
