#!/bin/bash
#
# This is the script for testing the laplace-minimax library by running the
# test_laplace program and comparing the standard output to reference data.

CHECK_SCRIPT='laplace-minimax_2.check'
LOG_FILE='/tmp/laplace-minimax_2.log'
TEST_PROG='./test_laplace_2'

set -eu -o pipefail

#######################################################################
# run the test
#######################################################################
printf "\nTest convergence of the minimax algorithm ...\n"
${TEST_PROG} | tee ${LOG_FILE}

#######################################################################
#  CHECK SCRIPT
#######################################################################
echo "" >"${CHECK_SCRIPT}"
cat >>"${CHECK_SCRIPT}" <<'%EOF%'
log=$1

if [ `uname` = Linux ]; then
   GREP="grep -i -a"
else
   GREP="grep -i"
fi

# OED range
# Wave function:
CRIT2=`$GREP "range or orbital energy denominator:\ *0.680E+01\ *0.920E+02" $log | wc -l`
TEST[1]=`expr $CRIT2`
CTRL[1]=1
ERROR[1]="INCORRECT ORBITAL ENERGY DENOMINATOR RANGE NOT CORRECT"

# max error:
CRIT2=`$GREP "maximum absolute error of distribution:\ *0.754E-08" $log | wc -l`
TEST[2]=`expr $CRIT2`
CTRL[2]=1
ERROR[2]="MAXIMUM ABSOLUTE ERROR NOT CORRECT"

# RMSD error:
#CRIT1=`$GREP "RMSD error of distribution:\ *0.372E-07" $log | wc -l`
#CRIT2=`$GREP "RMSD error of distribution:\ *0.116E-09" $log | wc -l`
#CRIT3=`$GREP "RMSD error of distribution:\ *0.388E-10" $log | wc -l`
#CRIT4=`$GREP "RMSD error of distribution:\ *0.974E-14" $log | wc -l`
#TEST[3]=`expr $CRIT1  \+ $CRIT2  \+ $CRIT3  \+ $CRIT4`
#CTRL[3]=4
#ERROR[3]="RMSD ERROR NOT CORRECT"

# Laplace points (2):
CRIT1=`$GREP "1\ *0.0048668703\ *0.0125691396" $log | wc -l`
CRIT2=`$GREP "2\ *0.0263616711\ *0.0309289959" $log | wc -l`
CRIT3=`$GREP "3\ *0.0682809545\ *0.0540252512" $log | wc -l`
CRIT4=`$GREP "4\ *0.1375783219\ *0.0867298102" $log | wc -l`
CRIT5=`$GREP "5\ *0.2476309385\ *0.1372836182" $log | wc -l`
CRIT6=`$GREP "6\ *0.4226716810\ *0.2198332379" $log | wc -l`
CRIT7=`$GREP "7\ *0.7073431760\ *0.3641556991" $log | wc -l`
CRIT8=`$GREP "8\ *1.2030465340\ *0.6778500284" $log | wc -l`
TEST[5]=`expr $CRIT1  \+ $CRIT2  \+ $CRIT3  \+ $CRIT4  \+ $CRIT5  \
           \+ $CRIT6  \+ $CRIT7  \+ $CRIT8`
CTRL[5]=8
ERROR[5]="2ND SET OF QUADRATURE POINTS NOT CORRECT"

PASSED=1
for i in 1 2 5
do
   if [ ${TEST[i]} -ne ${CTRL[i]} ]; then
     echo "${ERROR[i]} ( test = ${TEST[i]}; control = ${CTRL[i]} ); "
     PASSED=0
   fi
done

if [ $PASSED -eq 1 ]
then
  echo TEST ENDED PROPERLY
  exit 0
else
  echo THERE IS A PROBLEM
  exit 2
fi

%EOF%

#######################################################################
# do the check
#######################################################################
bash ${CHECK_SCRIPT} ${LOG_FILE}

#######################################################################
# clean up
#######################################################################

/bin/rm -f ${CHECK_SCRIPT} ${LOG_FILE}
