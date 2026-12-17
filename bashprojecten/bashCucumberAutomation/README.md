# Bash automation for Cucumber Feature

Note:
- If you are using any of my code, please add a link to me/my website/ or **this** github repo. Thumbs up for the supporting devs 


## General
- This Bash script takes the template from api.feature.tpl,
  takes the values filled in the api.env environment variable
  and reads the contents to the api.feature file.

## api.feature.tpl
- In the file below you can find the template used.
``` code

Feature: ${FEATURE}
    In order to ${PURPOSE}
    As a ${ROLE}
    I want to ${WANT}

    Scenario: ${SCENARIO_TITLE}
        Given ${GIVEN}
        When ${WHEN}
        Then ${THEN}
    
    Scenario: ${SCENARIO_TITLE_2}
        Given ${GIVEN_2}
        When ${WHEN_2}
        Then ${STATUS_CODE}
        And the respons has:
        | veld  |waarde           |
        | status|${STATUS_VALUE}  |
        | msg   |${MSG_VALUE}     |

```
## api.env
- The api.env file is where the actual key and value pairs
  reside.
- For demonstration purposes a dummy api key is included,
  but please don't ever add this to a public repo for security reasons.

```
# Project
FEATURE="Payments"
PURPOSE="paying safely"
ROLE="customer"
WANT="using a creditcard"

# Environment
BASE_URL="https://api.example.com/v1"
API_KEY="test-key-1234567890"

# Scenario 1
SCENARIO_TITLE="paying succesfully with a creditcard"
GIVEN="an active session with a valid creditcard"
WHEN="I click on 'Pay'"
THEN="the payment will be confirmed and a confirmation email is send"

# Scenario 2
SCENARIO_TITLE_2="payment with an invalid creditcard"
GIVEN_2="an active session with an expired creditcard"
WHEN_2="I click on 'Pay'"
STATUS_CODE="402"
STATUS_VALUE="error"
MSG_VALUE="card expired"

```

## Functionality  
1. The bashTemplateFeature.sh skips empty lines and comments

``` Bash code
 # Skip empty rules and comments
  line="${line%$'\r'}"
  [[ "$line" =~ ^[[:space:]]*$ ]] && continue
  [[ "$line" =~ ^[[:space:]]*# ]] && continue

```

2. Trimming
- Trims whitespace around keys and values

``` Bash code
   # Trim whitespace around key
  key="${key#"${key%%[![:space:]]*}"}"
  key="${key%"${key##*[![:space:]]}"}"

  # Trim whitespace around value
  value="${value#"${value%%[![:space:]]*}"}"
  value="${value%"${value##*[![:space:]]}"}"

```
3. Remove quotes only if it either starts or ends with it
``` Bash code
# Remove quotes only if it starts or ends with it
  if [[ ${#value} -ge 2 ]]; then
    if [[ "$value" == \"*\" && "$value" == *\" ]]; then
      value="${value:1:${#value}-2}"
    elif [[ "$value" == \'*\' && "$value" == *\' ]]; then
      value="${value:1:${#value}-2}"
    fi
  fi

```

4. Substituting the template values with the actual values from the enviroment file.
``` Bash code
# --- 3. Substitution ---
substituted=0
for key in "${!VARS[@]}"; do
  value="${VARS[$key]}"
  before="$content"
  content="${content//\$\{${key}\}/${value}}"
  content="${content//\$${key}/${value}}"
  if [[ "$content" != "$before" ]]; then
    substituted=$((substituted + 1))
  fi
done

```

5. Check for unfilled placeholders

``` Bash code
# --- 4. Check: for unfilled placeholders? ---
if grep -qP '\$\{[A-Za-z_][A-Za-z0-9_]*\}' <<< "$content"; then
  echo "⚠ Unfulfilled placeholders:" >&2
  grep -oP '\$\{[A-Za-z_][A-Za-z0-9_]*\}' <<< "$content" | sort -u >&2
fi

```

6. Writing to output file

``` Bash code
# --- 5. Writing to ouput ---
mkdir -p "$(dirname "$OUTPUT")"
printf '%s\n' "$content" > "$OUTPUT"

echo "✓ $OUTPUT generated (${#VARS[@]} variables substituted)"

```
