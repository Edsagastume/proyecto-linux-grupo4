# Proyecto Linux - Introducción al Software Libre (Grupo 4)

Este repositorio contiene la implementación de un entorno servidor Linux según los requisitos del módulo de Introducción al Software Libre.

## 1. PREPARACIÓN DEL ENTORNO SERVIDOR

Se configuró la administración básica del sistema y la estructura de directorios inicial.

### Pasos de Configuración Inicial:

1.  **Host y Usuarios:** Asignación del nombre de host (`servidor-grupoX`) y creación de usuarios (`adminsys`, `tecnico`, `visitante`) y grupos (`soporte`, `web`).
    * **Permisos:** El usuario `adminsys` tiene privilegios de `sudo`.
    * **Asignación:** `tecnico` pertenece a `soporte`, y `visitante` pertenece a `web`.
2.  **Estructura y Permisos:** Se crearon los directorios `/proyecto/{datos,web,scripts,capturas}`.
    * **Herencia:** Los directorios `datos/` (grupo `soporte`) y `web/` (grupo `web`) se configuraron con el bit **SGID** (`chmod g+s`) para asegurar la herencia de grupo.

## 2. AUTOMATIZACIÓN Y MONITOREO

Se desarrolló un script para monitorear métricas clave del sistema y se automatizó su ejecución.

### Pasos de Automatización:

1.  **Script de Monitoreo:** Creado en `/proyecto/scripts/reporte_sistema.sh`, con permisos de ejecución (`chmod +x`), que reporta Fecha, Host, Usuarios, Disco, RAM y Contenedores Docker.
2.  **Cron:** Se configuró una tarea programada (`crontab`) para ejecutar `reporte_sistema.sh` cada **30 minutos**, redirigiendo la salida al archivo de registro `/var/log/proyecto/reporte_sistema.log`.
