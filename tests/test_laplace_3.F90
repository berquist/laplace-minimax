!==============================================================================!
program test_laplace
!------------------------------------------------------------------------------!
!
!  test the static library that does the numerical Laplace transformation
!  following the minimax approximation algorithm by Tatsuka et al.
!
! BHP
!------------------------------------------------------------------------------!

 implicit none

#include "consts.h"
#include "laplace_minimax.h"

! local scalars:
 integer :: nlap
 real(8) :: errmax

! local arrays:
 real(8) :: xpnts(mxlap), wghts(mxlap), eig(4), ymin, ymax

! ------
! test 3
! ------
 nlap = 25
 eig(1) = -2.3d3; eig(2) = -0.8d-1; eig(3) = +0.8d-1; eig(4) = +2.3d3

 ymin = 2.d0*(eig(3)-eig(2))
 ymax = 2.d0*(eig(4)-eig(1))

 call laplace_minimax(errmax,xpnts,wghts,nlap,ymin,ymax,&
                      iprint=11,do_rmsd=.true.)

end program test_laplace
!==============================================================================!
