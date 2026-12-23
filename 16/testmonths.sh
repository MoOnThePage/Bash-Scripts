# Takes a monthe in a numerical value between 1 and 12 and display the name of that month
# if no argument is given or a bad number is givne the script report an error.

#!/bin/bash

# chek to see if the user passed a parameter
if [ #$ -eq 0 ]
then
    echo "Error. Please input a number between 1 and 12"
    exit 1
fi

month=$1

case $month in
     1) echo "January";;
     2) echo "February";;
     3) echo "March";;
     4) echo "April";;
     5) echo "May";;
     6) echo "April";;
     7) echo "May";;
     8) echo "June";;
     9) echo "September";;
    10) echo "October";;
    11) echo "November";;
    12) echo "December";;
    *)  echo "Error. No monthe matches: $month"
        echo "Please pass a number between 1 and 12."
        exit 2;;
esac

exit 0
