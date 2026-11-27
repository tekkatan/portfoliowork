#!/bin/bash

# Find all lines starting with 'iba'
# and print them to the terminal
resultIBAN_1=$(grep -E '^iba' profile.txt)

if [ $? -eq 0 ];
then
    echo -e "Lines starting with iba are \n$resultIBAN_1"
else
    echo "No iban number found"
fi

# Extract text after iban when there is a : after it
resultIBAN_2=$(grep -P 'iban(?=:)' profile.txt)

if [ $? -eq 0 ];
then
    echo "Line with iban: is $resultIBAN_2"
else
    echo "No ibannumber found"
fi

# Find ip address in file, extract it
# and print the value to the terminal
resultIP=$(grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' profile.txt)

if [ $? -eq 0 ];
then
    echo "IP address found: $resultIP"
else
    echo "No ipnumber found"
fi