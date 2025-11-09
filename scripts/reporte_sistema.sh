#!/bin/bash

# ===============================================
# Script: reporte_sistema.sh
# Información de monitoreo clave del sistema.
# ===============================================

echo "--- Reporte del Sistema ---"
echo "Fecha y Hora Actual: $(date +'%Y-%m-%d %H:%M:%S')"
echo "Nombre del Host: $(hostname)"
echo "Número de Usuarios Conectados: $(who | wc -l)"

# Espacio libre en el disco principal
echo "Espacio Libre en Disco Principal (/): $(df -h / | tail -n 1 | awk '{print $4}')"

# Memoria RAM disponible (en MB)
echo "Memoria RAM Disponible (MB): $(free -m | grep Mem: | awk '{print $7}')"

# Número de contenedores Docker activos
# Para evitar mostrar errores si Docker no está instalado.Se configuro '2>/dev/null'
echo "Contenedores Docker Activos: $(docker ps -q 2>/dev/null | wc -l)"
echo "---------------------------"
