# Welcome

Note:
- If you are using any of my code, please add a link to me/my website/ or **this** github repo. Thumbs up for the supporting devs 

# 1. Bash Project - Simple IBAN searcher in file

- A simple Bash program to read content from a txt file 
  and extract it in a result.
- The result is printed to the terminal.

**The code**
```bash
#!/bin/bash

# Find all lines starting with 'iba'
# and print them to the terminal
resultIBAN_1=$(grep -E '^iba' profile.txt)

if [ $? -eq 0 ];
then
    echo "Lines starting with iba are $resultIBAN_1"
else
    echo "No iban number found"
fi
```
**The output**
```terminal
Lines starting with iba are 
iban: NL32RABO0123456789
iban= NL32RABO0123456710

```

# 2. Bash Project - Simple IBAN searcher for pattern iban:

- A simple Bash program to read content from a txt file 
  where it finds a pattern of iban: exactly
  and extract it in a result.
- The result is printed to the terminal.

**The code**
```bash
#!/bin/bash
# Extract text after iban when there is a : after it
resultIBAN_2=$(grep -P 'iban(?=:)' profile.txt)

if [ $? -eq 0 ];
then
    echo "Line with iban: is $resultIBAN_2"
else
    echo "No ibannumber found"
fi

```
**The output**
```terminal
Line with iban: is iban: NL32RABO0123456789

```
# 3. Bash Project - Simple pattern searcher for IP address

- A simple Bash program to read content from a txt file 
  where it finds a pattern of an IP address
  and extract it in a result.
- The result is printed to the terminal.

**The code**
```bash
#!/bin/bash
# Find ip address in file, extract it
# and print the value to the terminal
resultIP=$(grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' profile.txt)

if [ $? -eq 0 ];
then
    echo "IP address found: $resultIP"
else
    echo "No ipnumber found"
fi

```
**The output**
```terminal
IP address found: 1.118.32.0

```

