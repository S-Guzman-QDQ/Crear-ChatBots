@echo off
REM Script para extraer la plantilla YAML de un bot en Copilot Studio

REM Valor por defecto para el entorno
SET ENVIRONMENT=42f6c2d1-4757-470b-a00c-df43f3e8c347

REM Inicializa variables
SET BOT_ID=
SET TEMPLATE_NAME=

REM Verifica si hay argumentos
IF "%~1"=="" (
    echo Uso: extract_template.bat --bot <BOT_ID> --templateFileName <NOMBRE.yaml> [--environment <ENV_ID>]
    exit /b 1
)

REM Procesa los argumentos
:parse_args
IF "%~1"=="" GOTO after_parse

IF "%~1"=="--bot" (
    SET BOT_ID=%~2
    SHIFT
    SHIFT
    GOTO parse_args
)

IF "%~1"=="--templateFileName" (
    SET TEMPLATE_NAME=%~2
    SHIFT
    SHIFT
    GOTO parse_args
)

IF "%~1"=="--environment" (
    SET ENVIRONMENT=%~2
    SHIFT
    SHIFT
    GOTO parse_args
)

SHIFT
GOTO parse_args

:after_parse

REM Validación de argumentos requeridos
IF "%BOT_ID%"=="" (
    echo Error: Falta el parámetro obligatorio --bot
    exit /b 1
)

IF "%TEMPLATE_NAME%"=="" (
    echo Error: Falta el parámetro obligatorio --templateFileName
    exit /b 1
)

REM Ejecuta el comando
echo Extrayendo plantilla del bot %BOT_ID% al archivo %TEMPLATE_NAME%...
pac copilot extract-template ^
  --environment %ENVIRONMENT% ^
  --bot %BOT_ID% ^
  --templateFileName %TEMPLATE_NAME%

REM Comprueba el resultado del comando
IF %ERRORLEVEL% EQU 0 (
    echo Plantilla creada con éxito en %TEMPLATE_NAME%.
) ELSE (
    echo Error: La creación de la plantilla ha fallado.
    exit /b %ERRORLEVEL%
)
