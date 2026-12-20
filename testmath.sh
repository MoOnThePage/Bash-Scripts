# A simple calculator for add, subtract, multiply, and divide.
# 1. Each operatrion should have its own function
# 2. The user should give 3 aeguments when executing the script
# 2.1 The firs should be: a, s, m, d, to specify the operation
# 2.2 The second and the third should be the numbers
# 3. The script should detect for bad or missing input values and
#    display the result when done.


#!/bin/bash

# FUNCTIONS
add() {
    answer=$(($1 + $2))
}

sub() {
    answer=$(($1 - $2))
}

mult() {
    answer=$(($1 * $2))
}

div() {
    answer=$(($1 / $2))
}
# END OF FUNCTIONSD

# need 3 arguments and pars to make sure they are valid types
op=$1 ; arg1=$2 ; arg2=$3
[[ $# -lt 3 ]] && echo "Usage: Provide an operation (a,s,m,d) and two numbers" && exit 1

[[ $op != a ]] && [[ $op != s ]] && [[ $op != d ]] && [[ $op != m ]] && echo operator must be a, s, m, or d, not $op as supplied

if [[ $op == a ]] ; then add $arg1 $arg2
elif [[ $op == s ]] ; then sub $arg1 $arg2
elif [[ $op == m ]] ; then mult $arg1 $arg2
elif [[ $op == d ]] ; then div $arg1 $arg2
else
    echo $op is not a, s, m, or d, aborting ; exit 2
fi

# Display the result
echo $arg1 $op $arg2 :
echo Answer is $answer
