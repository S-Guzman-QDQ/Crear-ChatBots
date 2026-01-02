@echo off
setlocal enabledelayedexpansion

REM === CONFIGURACIÓN FIJA ===
set "scriptdir=%~dp0"
set "template=%scriptdir%MasterTemplate.yaml"
set "solution=duda_chatbots"
set "environment=42f6c2d1-4757-470b-a00c-df43f3e8c347"

REM === PEDIR ID DEL SERVICIO ===
echo ==============================
echo Crear bot a partir de ID de servicio
echo ==============================
set /p serviceId=Introduce el ID del servicio:

REM === GENERAR VARIABLES DERIVADAS ===
set "displayname=%serviceId%"
set "schemaname=crecb_!displayname!"

REM === VALIDACIÓN DE CAMPOS ===
if "!environment!"=="" (
    echo.
    echo ❌ [ERROR] Debes configurar el valor de "environment" dentro del script.
    goto waitexit
)

REM === MOSTRAR RESUMEN ===
echo ==============================
echo Crear bot con los siguientes valores:
echo ID Servicio   : %serviceId%
echo Display Name  : %displayname%
echo Schema Name   : %schemaname%
echo Solution      : %solution%
echo Template      : %template%
echo ==============================

REM === EJECUTAR COMANDO PAC Y CAPTURAR ERRORES ===
echo Ejecutando comando...
pac copilot create ^
  --displayname "!displayname!" ^
  --schemaname "!schemaname!" ^
  --solution "!solution!" ^
  --templateFileName "!template!" ^
  --environment "!environment!"

set exitcode=%ERRORLEVEL%
echo.

if not "%exitcode%"=="0" (
    echo ❌ [ERROR] El comando falló. Código: %exitcode%
    echo Revisa si el entorno, plantilla o autenticación están mal.
) else (
    echo ✅ Bot creado correctamente.
)
