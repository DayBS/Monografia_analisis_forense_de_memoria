#!/bin/bash
# Script para extraer IoCs de un volcado de memoria
# Uso: ./extract_iocs.sh memoria_infectada.elf

VOLCADO=$1

if [ -z "$VOLCADO" ]; then
    echo "Uso: ./extract_iocs.sh <archivo_volcado>"
    exit 1
fi

echo "=== Extrayendo IoCs del volcado: $VOLCADO ==="

# 1. Procesos (solo nombres relevantes)
echo "--- Procesos encontrados ---"
strings -n 8 "$VOLCADO" | grep -E "qemu|chroot|bash|sh|mem.elf|python|vol|avml" | sort -u > procesos.txt
echo "Procesos guardados en procesos.txt"

# 2. Comandos del sistema (los más comunes en ataques)
echo "--- Comandos del sistema ---"
strings -n 8 "$VOLCADO" | grep -E "wget|curl|chmod|chown|rm|mkdir|echo|nc|telnet|ssh|scp|base64|openssl" | sort -u > comandos.txt
echo "Comandos guardados en comandos.txt"

# 3. Direcciones IP y dominios
echo "--- Direcciones IP y dominios ---"
strings -n 8 "$VOLCADO" | grep -E "([0-9]{1,3}\.){3}[0-9]{1,3}|\.com|\.org|\.net|\.io|\.xyz|\.top" | sort -u > ips_dominios.txt
echo "IPs/Dominios guardados en ips_dominios.txt"

# 4. Mensajes de rescate (ransomware)
echo "--- Mensajes de rescate ---"
strings -n 8 "$VOLCADO" | grep -i "ransom\|decrypt\|pay\|bitcoin\|wallet\|restore\|recover\|rescue" | sort -u > mensajes_rescate.txt
echo "Mensajes de rescate guardados en mensajes_rescate.txt"

# 5. Extensiones de archivos (posibles víctimas)
echo "--- Extensiones de archivos ---"
strings -n 8 "$VOLCADO" | grep -E "\.doc|\.docx|\.xls|\.xlsx|\.pdf|\.jpg|\.jpeg|\.png|\.bmp|\.gif|\.txt|\.rtf|\.csv|\.ppt|\.pptx|\.mdb|\.sql|\.bak|\.zip|\.rar|\.7z|\.mp3|\.mp4|\.avi|\.mov|\.wav" | sort -u > extensiones.txt
echo "Extensiones guardadas en extensiones.txt"

# 6. Archivos clave (notas de rescate, claves)
echo "--- Archivos clave ---"
strings -n 8 "$VOLCADO" | grep -E "\.key|\.encrypt|\.decrypt|\.lock|\.crypted|\.enc|\.readme|\.txt" | sort -u > archivos_clave.txt
echo "Archivos clave guardados en archivos_clave.txt"

# 7. Usuarios y rutas
echo "--- Usuarios y rutas ---"
strings -n 8 "$VOLCADO" | grep -E "/home/|/root/|/tmp/|/etc/|/var/|/usr/|/bin/|/sbin/" | sort -u > rutas.txt
echo "Rutas guardadas en rutas.txt"

echo "=== Extracción completada ==="
echo "Archivos generados:"
ls -lh procesos.txt comandos.txt ips_dominios.txt mensajes_rescate.txt extensiones.txt archivos_clave.txt rutas.txt

