@echo off
title Reparador de Conexion a Internet by Jules
cls
setlocal

:check_admin
fltMC >nul 2>nul
if %errorlevel% neq 0 (
    echo.
    echo ====================================================================
    echo ==                       ERROR DE PERMISOS                        ==
    echo ====================================================================
    echo.
    echo Este script necesita privilegios de Administrador para funcionar.
    echo.
    echo Por favor, haz clic derecho sobre el archivo "Reparar-Conexion.bat"
    echo y selecciona la opcion "Ejecutar como administrador".
    echo.
    pause
    exit /b
)

:start
cls
echo.
echo ====================================================================
echo ==         SCRIPT PARA REPARAR LA CONEXION A INTERNET             ==
echo ====================================================================
echo.
echo Este script intentara solucionar problemas comunes de conexion,
echo como caidas frecuentes, desconfiguraciones o perdida de paquetes.
echo.
echo Se ejecutaran los siguientes pasos:
echo  1. Limpiar la cache de DNS.
echo  2. Liberar y renovar la direccion IP.
echo  3. Restablecer la configuracion de red de Windows (Winsock y TCP/IP).
echo  4. Comprobar la conexion final.
echo.
echo Presiona cualquier tecla para comenzar...
pause >nul
cls

echo --- PASO 1 de 4: Limpiando la cache de resolucion de DNS ---
echo Esto soluciona problemas si no puedes acceder a algunas paginas web.
echo.
ipconfig /flushdns
echo.
echo -> Cache DNS limpiada correctamente.
echo.
pause
cls

echo --- PASO 2 de 4: Liberando y renovando la direccion IP ---
echo Esto solicita una nueva configuracion de red al router (DHCP).
echo Es normal perder la conexion por unos segundos.
echo.
echo Liberando la concesion IP actual...
ipconfig /release
echo.
echo Solicitando una nueva direccion IP...
ipconfig /renew
echo.
echo -> Direccion IP renovada correctamente.
echo.
pause
cls

echo --- PASO 3 de 4: Restableciendo el catalogo Winsock y la pila TCP/IP ---
echo Esta es una reparacion mas profunda del sistema de red de Windows.
echo.
netsh winsock reset
echo.
netsh int ip reset
echo.
echo.
echo [!] IMPORTANTE: Para que estos cambios se apliquen por completo,
echo     es NECESARIO REINICIAR EL EQUIPO al finalizar este script.
echo.
echo -> Configuracion de red restablecida.
echo.
pause
cls

echo --- PASO 4 de 4: Comprobando la conexion basica ---
echo Se enviaran 4 paquetes a los servidores de Google (8.8.8.8) para
echo verificar si hay conectividad basica a Internet.
echo.
ping 8.8.8.8
echo.
echo.
echo Si ves lineas que dicen "Respuesta desde 8.8.8.8...", ¡tienes conexion!
echo Si ves "Tiempo de espera agotado" o "Host de destino inaccesible",
echo el problema puede ser externo (router, cable, proveedor de internet).
echo.
pause
cls

echo ====================================================================
echo ==                      PROCESO FINALIZADO                        ==
echo ====================================================================
echo.
echo El script ha finalizado sus tareas.
echo.
echo RECUERDA: REINICIA TU ORDENADOR AHORA MISMO para asegurar que
echo todos los cambios se han aplicado correctamente.
echo.
echo Presiona cualquier tecla para salir.
pause >nul
endlocal
exit /b