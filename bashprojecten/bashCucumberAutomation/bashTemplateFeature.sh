#!/bin/bash
set -euo pipefail

TEMPLATE="templates/api.feature.tpl"
INPUT="inputs/api.env"
OUTPUT="features/api.feature"

# --- 1. Load template into variable ---
content=$(<"$TEMPLATE")
content="${content//$'\r'/}" # remove any invisible spaces or extra lines

# --- 2. Retrieve variables from the input file ---
declare -A VARS=()

while IFS= read -r line || [[ -n "$line" ]]; do
  # Skip empty rules and comments
  line="${line%$'\r'}"
  [[ "$line" =~ ^[[:space:]]*$ ]] && continue
  [[ "$line" =~ ^[[:space:]]*# ]] && continue

  # Split KEY and VALUE on the first '='
  key="${line%%=*}"
  value="${line#*=}"

   # Trim whitespace around key
  key="${key#"${key%%[![:space:]]*}"}"
  key="${key%"${key##*[![:space:]]}"}"

  # Trim whitespace around value
  value="${value#"${value%%[![:space:]]*}"}"
  value="${value%"${value##*[![:space:]]}"}"

   # Remove quotes only if it starts or ends with it
  if [[ ${#value} -ge 2 ]]; then
    if [[ "$value" == \"*\" && "$value" == *\" ]]; then
      value="${value:1:${#value}-2}"
    elif [[ "$value" == \'*\' && "$value" == *\' ]]; then
      value="${value:1:${#value}-2}"
    fi
  fi

  VARS["$key"]="$value"
done < "$INPUT"

echo "✓ ${#VARS[@]} variables loaded" >&2

# --- 3. Substitutie ---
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

echo "✓ $substituted/$((${#VARS[@]})) variables substituted" >&2

# --- 4. Check: for unfilled placeholders? ---
if grep -qP '\$\{[A-Za-z_][A-Za-z0-9_]*\}' <<< "$content"; then
  echo "⚠ Onvervulde placeholders:" >&2
  grep -oP '\$\{[A-Za-z_][A-Za-z0-9_]*\}' <<< "$content" | sort -u >&2
fi

# --- 4. Writing to ouput ---
mkdir -p "$(dirname "$OUTPUT")"
printf '%s\n' "$content" > "$OUTPUT"

echo "✓ $OUTPUT generated (${#VARS[@]} variables substituted)"