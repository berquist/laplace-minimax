#!/bin/bash
#
# This is the script for testing the laplace-minimax library by running the
# test_laplace program and comparing the standard output to reference data.

CHECK_SCRIPT='laplace-minimax_5.check'
LOG_FILE='/tmp/laplace-minimax_5.log'
TEST_PROG='./test_laplace_5'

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
CRIT5=`$GREP "range or orbital energy denominator:\ *0.360E+01\ *0.860E+01" $log | wc -l`
TEST[1]=`expr $CRIT5`
CTRL[1]=1
ERROR[1]="INCORRECT ORBITAL ENERGY DENOMINATOR RANGE NOT CORRECT"

# max error:
CRIT5=`$GREP "maximum absolute error of distribution:\ *0.844E-07" $log | wc -l`
TEST[2]=`expr $CRIT5`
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

# Laplace points (5):
CRIT1=`$GREP "1\ *0.0557756372\ *0.1443139699" $log | wc -l`
CRIT2=`$GREP "2\ *0.3048285366\ *0.3619075837" $log | wc -l`
CRIT3=`$GREP "3\ *0.8075314691\ *0.6665573902" $log | wc -l`
CRIT4=`$GREP "4\ *1.7280901336\ *1.2665223550" $log | wc -l`
TEST[8]=`expr $CRIT1  \+ $CRIT2  \+ $CRIT3 \+ $CRIT4`
CTRL[8]=4
ERROR[8]="5TH SET OF QUADRATURE POINTS NOT CORRECT"

PASSED=1
for i in 1 2 8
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
