# Welcome

Note:
- If you are using any of my code, please add a link to me/my website/ or **this** github repo. Thumbs up for the supporting devs 

# 1. Bash Project - Simple CSV reader

- A simple bash program to read content from a csv file and
  print the result on the terminal.

**The code**
```bash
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
```
**The output**
```terminal
Country: England
City:  London
Village:  Rye

Country: France
City:  Paris
Village:  Figeac

Country: Germany
City:  Berlin
Village:  Soltau

Country: Czech Republic
City:  Prague
Village:  Lipno nad Vltavou

```

# 2. Bash Project - Simple CSV reader and save content to arrays

- A simple bash program to read content from a csv file.
- Saves the read content in an array for later use.
- Prints the results on the terminal.

**The code**
```bash
#!/bin/bash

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
```
**The output**
```terminal
Printing the country array:
England
France
Germany
Czech Republic

Printing the city array:
London
Paris
Berlin
Prague

Printing the country array:
Rye
Figeac
Soltau
Lipno nad Vltavou

```
