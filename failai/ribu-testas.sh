#!/usr/bin/env bash

KLAIDA=0

# 15 °C – paskutinis vėsus laipsnis
GAUTA=$(./oras.sh 15)
if [[ "$GAUTA" == "Vėsu" ]]; then
  echo "✅ 15: $GAUTA"
else
  echo "❌ 15: laukta Vėsu, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
  exit 1
fi

# 16 °C – pirmas šiltas laipsnis
GAUTA=$(./oras.sh 16)
if [[ "$GAUTA" == "Šilta" ]]; then
  echo "✅ 16: $GAUTA"
else
  echo "❌ 16: laukta Šilta, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
 exit 1
fi

# Tecia patikra be argumentu ./oras.sh
GAUTA=$(./oras.sh 2>&1)
if [[ "$GAUTA" == "Naudojimas: ./oras.sh TEMPERATURA" ]]; then
  echo "✅ Patikra be argumento pavyko: $GAUTA"
else
  echo "❌ Patikra be argumeno nepavyko: $GAUTA"
  KLAIDA=$((KLAIDA + 1))
  exit 1
fi


echo "Ribų patikros pavyko"
