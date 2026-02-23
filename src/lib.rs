/// maximum number of Laplace quadrature points
const MXLAP: i32 = 53;

struct LaplaceMinimaxInput {
    // TODO undocumented output variable
    // errmax: ...,
    /// double precision array with Laplace exponents (a_k)
    // xpnts: ...,
    /// double presicion array with Laplace weights (w_k)
    // wghts: ...,
    /// number of quadrature (Laplace) points
    nlap: i32,
    /// lower bound of orbital energy denominator
    ymin: f64,
    /// upper bound of orbital energy denominator
    ymax: f64,
    /// maximum number of iterations. Used for each of the iterative
    /// prodecures (Remez + Newton(-Maehly))
    mxiter: i32,
    /// print level
    iprint: i32,
    /// maximum step length used for each of the Newton type procedures
    stepmx: f64,
    /// tolerance threshold for the Newton-Maehly procedure that determines
    /// the extremum points
    tolrng: f64,
    /// tolerance threshold for the Newton procedure that computes the Laplace
    /// parameters at each extremum point
    tolpar: f64,
    /// tolerance threshold for the maximum quadrature error obtained by the
    /// minimax algorithm
    tolerr: f64,
    /// shift parameter for initializing the next extremum point to be
    /// determined by Newton-Maehly
    delta: f64,
    /// factor for the line search algorithm used in combination with the
    /// Newton algorithm to determine the Laplace parameters
    afact: f64,
    /// compute an RMS error after the optimization of the Laplace parameters
    do_rmsd: bool,
    /// initialize Laplace parameters with pre-tabulated values. Otherwise
    /// start with what is available on xpnts and wghts
    do_init: bool,
    /// obtain the number of quadrature points by comparing tabulated errors
    /// to threshold
    do_nlap: bool,
}

impl LaplaceMinimaxInput {
    fn new(
        nlap: i32,
        ymin: f64,
        ymax: f64,
        mxiter: Option<i32>,
        iprint: Option<i32>,
        stepmx: Option<f64>,
        tolrng: Option<f64>,
        tolpar: Option<f64>,
        tolerr: Option<f64>,
        delta: Option<f64>,
        afact: Option<f64>,
        do_rmsd: Option<bool>,
        do_init: Option<bool>,
        do_nlap: Option<bool>,
    ) -> Self {
        // TODO
        // if (present(do_nlap)) then
        //  do_nlap0 = do_nlap
        //  if (do_nlap .and. (.not.(present(tolerr)))) then
        //   write(istdout,"(/a/)") "To determine the number quadrature points, we need accuracy threshold."
        //   stop "Bye bye !"
        //  end if
        //  if (do_nlap0) then
        //   tlerr0 = tolerr
        //  else
        //   tlerr0 = -9.D+99
        //  end if
        // else
        //  do_nlap0 = .false.
        // end if
        LaplaceMinimaxInput {
            nlap,
            ymin,
            ymax,
            mxiter: mxiter.unwrap_or(50),
            iprint: iprint.unwrap_or(0),
            stepmx: stepmx.unwrap_or(0.3),
            tolrng: tolrng.unwrap_or(1.0e-10),
            tolpar: tolpar.unwrap_or(1.0e-15),
            tolerr: tolerr.unwrap_or(-9.0e+99),
            delta: delta.unwrap_or(1.0e-6),
            afact: afact.unwrap_or(1.0e-4),
            do_rmsd: do_rmsd.unwrap_or(false),
            do_init: do_rmsd.unwrap_or(true),
            do_nlap: do_nlap.unwrap_or(false),
        }
    }
}

/// Routine computes the numerical Laplace transformation of the orbital energy
/// denominator:
///
///   1 / x = \sum_k  w_k * exp( -a_k * x )
///
/// The Remez algorithm is employed to compute the minimax solution.
/// The Newton-Maehly algorithm is used to find all extremum points. Please
/// cite the following paper if you use the library:
///
/// (1) A. Takatsuka et al.,
///      The Journal of Chemical Physics 129, 044112 (2008);
///       doi: 10.1063/1.2958921
///
/// (2) B. Helmich-Paris and L. Visscher,
///      Journal of Computational Physics 321, 927 - 931 (2016);
///       doi: 10.1016/j.jcp.2016.06.011
fn laplace_minimax(input: &LaplaceMinimaxInput) {}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_laplace_1() {}

    #[test]
    fn test_laplace_2() {}

    #[test]
    fn test_laplace_3() {}

    #[test]
    fn test_laplace_4() {}

    #[test]
    fn test_laplace_5() {}

    #[test]
    fn test_laplace_6() {}
}
