program exercise_small_amplitude_waves_x_speed
!------------------
!   ---constant
    implicit none
    real(kind=8), parameter :: g = 9.8d0
    real(kind=8), parameter :: pi = 3.14159265d0
    real(8), parameter :: h = 3.0d0, Hwave = 0.4d0
    integer, parameter :: nz = 100
    integer, parameter :: nw = 3

!    --- variables
!     -- simulation
    integer :: i,j, nt ! loop counters
    real(8) :: a, k, omega, dz
    real(8) :: period, dt, t
    real(8) :: L(nw)
    real(8) :: A_x(nw, 0:nz), z(0:nz)

!---------------


! --- Wavelength
    L = (/5.0d0, 15.0d0, 50.0d0/)
!---

! --- Vertical grid
    dz = h/nz

    do i = 0, nz
        z(i) = -h + i*dz
    end do


! --- Time loop
    do i = 1,nw
        ! --- Dispersion relation
        k = 2.0d0 * pi/L(i)
        omega = sqrt(g* k *tanh(k*h))
        do j = 0,nz
        
            A_x(i,j) = Hwave*omega/2*cosh(k*(z(j)+h))/sinh(k*h)

        end do

    end do

! -- output
    open(10, file="velocity.dat", status="replace")

    write(10, '(A)') "# z, U1, U2, U3"

    do i = 0, nz
        write(10, *) z(i), (A_x(j,i), j=1,nw)
    end do

    close(10)

end program exercise_small_amplitude_waves_x_speed