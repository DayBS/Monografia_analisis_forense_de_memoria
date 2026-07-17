#!/bin/bash
# Script para analizar el binario MIPS (mem.elf)
# Uso: ./analyze_mips.sh mem.elf

BINARIO=$1

if [ -z "$BINARIO" ]; then
    echo "Uso: ./analyze_mips.sh <binario>"
    exit 1
fi

echo "=== Analizando binario: $BINARIO ==="

# 1. Información básica
echo "--- Información del binario ---"
file "$BINARIO" > file_info.txt
readelf -h "$BINARIO" > elf_header.txt
echo "Info guardada en file_info.txt y elf_header.txt"

# 2. Cadenas relevantes
echo "--- Cadenas relevantes ---"
strings -n 8 "$BINARIO" | grep -E "http|https|\.com|\.org|\.net|192\.168|10\.0|172\." > urls_ips.txt
strings -n 8 "$BINARIO" | grep -i "ransom\|decrypt\|pay\|bitcoin\|wallet" > mensajes_ransom.txt
strings -n 8 "$BINARIO" | grep -E "rm |chmod |mkdir |wget |curl |echo |cat |grep " > comandos_binario.txt
echo "URLs/IPs guardadas en urls_ips.txt"
echo "Mensajes de rescate guardados en mensajes_ransom.txt"
echo "Comandos guardados en comandos_binario.txt"

# 3. Secciones del binario
echo "--- Secciones del binario ---"
readelf -S "$BINARIO" > secciones.txt
echo "Secciones guardadas en secciones.txt"

# 4. Tamaño de secciones
echo "--- Tamaño de secciones ---"
size "$BINARIO" > tamaño_secciones.txt
echo "Tamaño guardado en tamaño_secciones.txt"

echo "=== Análisis completado ==="
echo "Archivos generados:"
ls -lh file_info.txt elf_header.txt urls_ips.txt mensajes_ransom.txt comandos_binario.txt secciones.txt tamaño_secciones.txt
