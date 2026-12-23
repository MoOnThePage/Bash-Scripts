# 1. prompts the user for a directory name and then create it with mkdir
# 2. chnages the new directory and prints out where it is using pwd.
# 3. using touch create severl empty files and run ls on them to verify they are empty.
# 4. puts some content in them using echo aand redirection
# 5. Display their content using cat.
# 6. says goodbye to the user and cleans up after itself.

#!/bin/bash

# prompt the user for a directory name then creates it
echo 'Give a directory name to create: '
read NEW_DIR

# Save original directory to return to it
ORIG_DIR=$(pwd)

# check to make sure it doesn't already exist
[[ -d $NEW_DIR ]] && echo $NEW_DIR already exists, aborting && exit
mkdir $NEW_DIR
cd $NEW_DIR
pwd

# Using touch to create several empty files and run ls on them to verify they are empty
for n in 1 2 3 4
do
    touch file$n
done

ls file?

# Puts some content in them using echo redirection
for names in file?
do
    echo This file is named $names > $names
done

# Display their content using cat
cat file?

# says goodbye to the user and cleans up after itself
cd $ORIG_DIR
rm -rf $NEW_DIR
echo "Goodbye My Friend"

