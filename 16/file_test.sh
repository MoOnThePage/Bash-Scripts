# test if the file exists or not

#!/bin/bash

echo "Give a file name to check to see if it exists"
read filename

if [[ -f "$filename" ]] ; then
    echo "The file $filename exists"
else
    echo "The file $filename does not exists"
fi


