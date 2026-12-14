#!/usr/bin/env bash
# Falla si los headers de libobs contra los que se va a compilar no son de la OBS que se pidió.
#
# Uso: verificar-version-libobs.sh <ruta/a/obs-config.h> <versión, p. ej. 30.2.3>
#
# Compara solo major.minor, que es lo que OBS mira al cargar un plugin: desde OBS 32 rechaza uno
# compilado contra un libobs de major.minor más nuevo que el suyo. Así que la versión de estos
# headers es el OBS mínimo que le pedimos a la iglesia, y no puede cambiar sin que nadie lo decida
# (por ejemplo, porque el runner pasó a otro Ubuntu y el PPA trae otra OBS).
set -euo pipefail

config="$1"
pedida="$2"

leer() { grep -m1 -oP "#define LIBOBS_API_$1_VER \K[0-9]+" "$config"; }
encontrada="$(leer MAJOR).$(leer MINOR)"
esperada="$(cut -d. -f1-2 <<<"$pedida")"

echo "Headers de libobs: $encontrada · OBS_VERSION: $pedida"
if [ "$encontrada" != "$esperada" ]; then
  echo "::error::Los headers de libobs son de OBS $encontrada y OBS_VERSION pide $pedida." \
       "El plugin exigiría esa OBS como mínimo."
  exit 1
fi
