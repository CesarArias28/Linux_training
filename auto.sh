#!/bin/bash
echo "Iniciando proceso de automatización..."
cp notas.txt copia_seguridad.txt
echo "Copia de seguridad creada con éxito."
echo "Revisando qué opina Git de este nuevo archivo:"
git status

