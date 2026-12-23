#!/bin/bash

echo "Do you want to destroy your entire file system?"
read response

case "$response" in
    "yes")                        echo "I hop you know what are you doing!";;
    "no")                         echo "You have some common sense!" ;;
    "y" | "Y" | "YES" )           echo "I hope you know what are you doing!";
				  echo "I am supposed to type: " rm -rf / "";
				  echo "But I am not going to let you commit suicide";;
    "n" | "N" | "NO" )            echo "You have some common sense!";;
    * )                           echo "You have to give an answe!";;
esac
exit 0