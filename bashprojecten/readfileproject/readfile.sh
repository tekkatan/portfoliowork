#!/bin/bash

# A small program that reads lines from a csv file
while IFS="," read -r src_column1 src_column2 src_column3
do
    echo "Country: $src_column1"
    echo "City: $src_column2"
    echo "Village: $src_column3"
    echo ""
    # ignore the header
done < <(tail -n +2 countrydata.csv)

# A small program that reads lines from a csv file
# saves the content in arrays
# prints the arrays in the terminal
while IFS="," read -ra array; 
do
    arr_countries+=("${array[0]}")
    arr_cities+=("${array[1]}")
    arr_villages+=("${array[2]}")
done < <(tail -n +2 countrydata.csv)

echo -e "\nPrinting the country array:"
for i in "${arr_countries[@]}";
do
    echo $i
done

echo -e "\nPrinting the city array:"
for i in "${arr_cities[@]}";
do
    echo $i
done

echo -e "\nPrinting the country array:"
for i in "${arr_villages[@]}";
do
    echo $i
done

