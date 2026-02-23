#!/bin/bash
#
# This is the script for testing the laplace-minimax library by running the
# test_laplace program and comparing the standard output to reference data.

CHECK_SCRIPT='laplace-minimax_6.check'
LOG_FILE='/tmp/laplace-minimax_6.log'
TEST_PROG='./test_laplace_6'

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
CRIT6=`$GREP "range or orbital energy denominator:\ *0.400E+01\ *0.520E+01" $log | wc -l`
TEST[1]=`expr $CRIT6`
CTRL[1]=1
ERROR[1]="INCORRECT ORBITAL ENERGY DENOMINATOR RANGE NOT CORRECT"

# max error:
CRIT6=`$GREP "maximum absolute error of distribution:\ *0.851E-11" $log | wc -l`
TEST[2]=`expr $CRIT6`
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

# Laplace points (6):
CRIT1=`$GREP "1\ *0.0704713670\ *0.1819758743" $log | wc -l`
CRIT2=`$GREP "2\ *0.3817540894\ *0.4483496516" $log | wc -l`
CRIT3=`$GREP "3\ *0.9937507505\ *0.7976273796" $log | wc -l`
CRIT4=`$GREP "4\ *2.0641524555\ *1.4334683939" $log | wc -l`
TEST[9]=`expr $CRIT1  \+ $CRIT2  \+ $CRIT3 \+ $CRIT4`
CTRL[9]=4
ERROR[9]="6TH SET OF QUADRATURE POINTS NOT CORRECT"

PASSED=1
for i in 1 2 9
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
