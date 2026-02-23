#!/bin/bash
#
# This is the script for testing the laplace-minimax library by running the
# test_laplace program and comparing the standard output to reference data.

CHECK_SCRIPT='laplace-minimax_1.check'
LOG_FILE='/tmp/laplace-minimax_1.log'
TEST_PROG='./test_laplace_1'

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
CRIT1=`$GREP "range or orbital energy denominator:\ *0.400E+01\ *0.800E+01" $log | wc -l`
TEST[1]=`expr $CRIT1`
CTRL[1]=1
ERROR[1]="INCORRECT ORBITAL ENERGY DENOMINATOR RANGE NOT CORRECT"

# max error:
CRIT1=`$GREP "maximum absolute error of distribution:\ *0.183E-05" $log | wc -l`
TEST[2]=`expr $CRIT1`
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

# Laplace points (1):
CRIT1=`$GREP "1\ *0.0718733276\ *0.1867648544" $log | wc -l`
CRIT2=`$GREP "2\ *0.4011592651\ *0.4897225836" $log | wc -l`
CRIT3=`$GREP "3\ *1.1266216172\ *1.0404470994" $log | wc -l`
TEST[4]=`expr $CRIT1  \+ $CRIT2  \+ $CRIT3  \+ $CRIT4`
CTRL[4]=4
ERROR[4]="1ST SET OF QUADRATURE POINTS NOT CORRECT"

PASSED=1
for i in 1 2 4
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
