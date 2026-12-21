# Reads two strings as arguments and then:
# 1. Test to see if the strings of zero length, and if the other is of non-zero length, telling the user fo both results
# 2. Determine the length of of each string, report which one is longer or if they are of equal length
# 3. Compare the strings to see if they are identical or different

#!/bin/bash

# check two strings arguments were given
[[ $# -lt 2 ]] && echo "Usage: Give two strings as arguments" && exit 1

str1=$1
str2=$2

#---------------------------------
## test command

echo "Is string 1 zero length? Value of 1 means FALSE"
[ -z "$str1" ]
echo $?

echo "Is string 2 nonezero? value of 0 mean TRUE"
[ -n $str2 ]
echo $?

## comparing the length of the two strings
len1=${#str1}
len2=${#str2}
echo length of string1 = $len1, length of string2 = $len2

if [ $len1  -gt $len2 ]
then
    echo "string 1 is longer than string 2"
else
    if [ $len2 -gt $len1 ]
    then
	echo "string 2 is longer than string 1"
    else
	echo "string 1 and string 2 are the same length"
    fi
fi

## comprae the two strings to see if they are the same
if [[ $str1 == $str2 ]]
then
    echo "string 1 and string 2 are the same"
else
    if [[ $str1 != $str2 ]]
    then
	echo "String 1 is not the same as string 2"
    fi
fi
