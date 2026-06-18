#!/bin/bash

echo "🚀 Iniciando sistema de Backup Masivo..."
echo "----------------------------------------"

# 1. Crear una carpeta dedicada para los respaldos (si no existe)
# La opción -p evita que dé error si la carpeta ya está creada
mkdir -p mis_respaldos

# 2. El Bucle: "Por cada archivo que termine en .txt en esta carpeta, haz lo siguiente:"
for ARCHIVO in *.txt; do
    
    # Comprobamos que realmente sea un archivo
    if [ -f "$ARCHIVO" ]; then
        FECHA=$(date +%Y-%m-%d_%H-%M)
        DESTINO="mis_respaldos/copia_${FECHA}_${ARCHIVO}"
        
        # Copiamos el archivo a la nueva carpeta
        cp "$ARCHIVO" "$DESTINO"
        
        echo "✅ Respaldado: $ARCHIVO"
    fi

done

echo "----------------------------------------"
echo "🎉 ¡Todos los archivos han sido respaldados con éxito!"

