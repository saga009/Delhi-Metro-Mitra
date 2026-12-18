#!/bin/bash
# Creates the Play Store upload key and android/key.properties in one step.
#
# Run in Terminal from anywhere:
#   bash ~/StudioProjects/delhi_metro_mitra/tool/create_upload_key.sh
#
# You choose the password; it is only written to ~/upload-keystore.jks and
# android/key.properties (git-ignored). Back both up — every app update must
# be signed with this key.
set -euo pipefail

KEYSTORE="$HOME/upload-keystore.jks"
PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
PROPS="$PROJECT/android/key.properties"

if [ -f "$KEYSTORE" ]; then
  echo "A keystore already exists at $KEYSTORE — not overwriting it."
  exit 1
fi

echo "Creating the Play Store upload key for Metro Mitra."
read -r -p "Your name or company [ITFOX Technology]: " OWNER
OWNER="${OWNER:-ITFOX Technology}"

while true; do
  read -r -s -p "Choose a password (at least 6 characters): " P1; echo
  read -r -s -p "Type the same password again: " P2; echo
  if [ "$P1" != "$P2" ]; then echo "Passwords don't match — try again."; continue; fi
  if [ ${#P1} -lt 6 ]; then echo "Too short — use at least 6 characters."; continue; fi
  if [[ "$P1" == *\\* ]]; then echo "Please avoid the \\ character."; continue; fi
  break
done

export UPLOAD_KEY_PASS="$P1"
keytool -genkeypair -v \
  -keystore "$KEYSTORE" -storetype PKCS12 \
  -alias upload -keyalg RSA -keysize 2048 -validity 10000 \
  -dname "CN=$OWNER, O=$OWNER, L=Delhi, C=IN" \
  -storepass:env UPLOAD_KEY_PASS -keypass:env UPLOAD_KEY_PASS
unset UPLOAD_KEY_PASS

umask 077
cat > "$PROPS" <<EOF
storePassword=$P1
keyPassword=$P1
keyAlias=upload
storeFile=$KEYSTORE
EOF
unset P1 P2

echo
echo "Done:"
echo "  Key:      $KEYSTORE"
echo "  Settings: $PROPS"
echo "Save your password in a password manager and back up the .jks file."
