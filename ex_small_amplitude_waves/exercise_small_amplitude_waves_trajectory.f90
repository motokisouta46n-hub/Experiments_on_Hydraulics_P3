program exercise_small_amplitude_waves
!------------------
!   ---constant
    implicit none
    real(kind=8), parameter :: g = 9.8d0
    real(kind=8), parameter :: pi = 3.14159265d0
    real(8), parameter :: h = 3.0d0, Hwave = 0.4d0
    integer, parameter :: np = 3

!    --- variables
!     -- simulation
    integer :: i,j, nt ! loop counters
    real(8) :: a, L, k, omega
    real(8) :: period, dt, t
    real(8) :: x0(3), z0(3)
    real(8), allocatable :: A_x(:), A_z(:)
    real(8), allocatable :: x(:,:), z(:,:)
!---------------

! --- reference position
    x0 = (/0.0d0, 0.0d0, 0.0d0/)
    z0 = (/0.0d0, -0.5d0, -1.0d0/)
! ---

!--- wave length
    L = 60.0d0
!---

! --- Dispersion relation
    k = 2.0d0 * pi/L
    omega = sqrt(g* k *tanh(k*h))
    period = 2.0d0*pi/omega
!---

! --- Time settings
    nt = 1000
    dt = period/nt
!---

! --- Orbital amplitudes
    A_x = Hwave/2*cosh(k*(z0+h))/sinh(k*h)
    A_z = Hwave/2*sinh(k*(z0+h))/sinh(k*h)

! --- Allocate arrays
    allocate(x(np,0:nt))
    allocate(z(np,0:nt))

! --- Time loop
    do i = 0,nt
        t = i*dt

        do j = 1, np

            x(j,i) = x0(j) - A_x(j)*sin(k*x0(j) - omega*t)
            z(j,i) = z0(j) - A_z(j)*cos(k*x0(j) - omega*t)

        end do

    end do

! -- output

 open(unit=10, file="trajectory.dat", status="replace")
 write(10,'(A)') "# t, x1, z1, x2, z2, x3, z3"

    do i = 0, nt

        t = i*dt

        write(10,*) t, (x(j,i), z(j,i), j=1,np)

    end do

 close(10)

 deallocate(x,z)

end program exercise_small_amplitude_waves