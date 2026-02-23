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
! test 6
! ------
 eig(1) = -1.3d0; eig(2) = -1.d0; eig(3) = +1.0d0; eig(4) = +1.3d0

 ymin = 2.d0*(eig(3)-eig(2))
 ymax = 2.d0*(eig(4)-eig(1))

 call laplace_minimax(errmax,xpnts,wghts,nlap,ymin,ymax,&
                      tolerr=1.d-9,iprint=11,do_rmsd=.true.,do_nlap=.true.)

end program test_laplace
!==============================================================================!
