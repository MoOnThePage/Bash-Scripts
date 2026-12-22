# This script takes exactly one argument, and print it back out to standard output.
# Make sure the script generates a usage message if it is run without givign and
# argument

#!/bin/bash
#
# check for an argument, print a usage message if none
#
if [ $# -eq 0 ] ; then
	echo "Usage: $0 argument"
	exit 1
fi

echo $1
exit 0
