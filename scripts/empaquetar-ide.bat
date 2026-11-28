@echo off
rem ============================================================
rem  Empaqueta LeafIDE como carpeta portable para Windows:
rem    dist\LeafIDE\LeafIDE.exe  (+ app\ y runtime\ a su lado)
rem  Lleva su propio Java recortado (jlink): no hace falta tener Java
rem  instalado para abrirlo. Usa jpackage y jdeps del JDK 26.
rem    scripts\empaquetar-ide.bat          compila (sin pruebas) y empaqueta
rem    scripts\empaquetar-ide.bat rapido   empaqueta lo ya compilado
rem  Cierra LeafIDE.exe antes: la carpeta dist\LeafIDE se reemplaza.
rem  La carpeta se puede mover o comprimir en .zip; el .exe necesita
rem  sus carpetas app\ y runtime\ al lado (para el escritorio, usa un
rem  acceso directo).
rem ============================================================
setlocal
chcp 65001 >nul
for %%I in ("%~dp0..") do set "RAIZ=%%~fI"
set "APP=%RAIZ%\ide-app\target"
set "TRABAJO=%APP%\empaquetado"
set "DIST=%RAIZ%\dist"
rem Version del .exe (la del release en GitHub) y nombre del jar que arma Maven
set "VERSION=1.0.0"
set "JAR=leaf-ide-app-0.1.0-SNAPSHOT.jar"

rem jpackage y jdeps: del JDK de JAVA_HOME, o del que tenga java en el PATH
set "JDK_BIN="
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\jpackage.exe" set "JDK_BIN=%JAVA_HOME%\bin"
if not defined JDK_BIN for /f "delims=" %%J in ('where java 2^>nul') do if not defined JDK_BIN if exist "%%~dpJjpackage.exe" set "JDK_BIN=%%~dpJ"
if not defined JDK_BIN if exist "C:\Program Files\Java\jdk-26.0.2.1\bin\jpackage.exe" set "JDK_BIN=C:\Program Files\Java\jdk-26.0.2.1\bin"
if not defined JDK_BIN (
    echo ERROR: no se encontro jpackage. Instala el JDK 26 o define JAVA_HOME.
    exit /b 1
)

if /i not "%~1"=="rapido" (
    echo [1/4] Compilando el IDE sin pruebas...
    call "%RAIZ%\mvnw.cmd" -q -f "%RAIZ%\pom.xml" package -DskipTests || exit /b 1
) else (
    echo [1/4] Sin compilar: se usa lo que hay en ide-app\target.
)
if not exist "%APP%\%JAR%" (
    echo ERROR: falta ide-app\target\%JAR%. Ejecutalo sin "rapido".
    exit /b 1
)

echo [2/4] Preparando los archivos de la aplicacion...
if exist "%TRABAJO%" rmdir /s /q "%TRABAJO%"
mkdir "%TRABAJO%\entrada\lib" || exit /b 1
copy /y "%APP%\%JAR%" "%TRABAJO%\entrada\" >nul || exit /b 1
copy /y "%APP%\lib\*.jar" "%TRABAJO%\entrada\lib\" >nul || exit /b 1

rem Modulos de Java que usa el IDE (jdeps) + jdk.charsets: la terminal Sistema
rem decodifica con la pagina de codigos de la consola (CP850...), que jdeps no ve.
set "MODULOS="
"%JDK_BIN%\jdeps.exe" --multi-release 26 --ignore-missing-deps --print-module-deps --recursive ^
    --class-path "%TRABAJO%\entrada\lib\*" "%TRABAJO%\entrada\%JAR%" ^
    > "%TRABAJO%\modulos.txt" 2>nul
for /f "usebackq delims=" %%M in ("%TRABAJO%\modulos.txt") do set "MODULOS=%%M"
if not defined MODULOS (
    echo ERROR: jdeps no pudo calcular los modulos de Java.
    exit /b 1
)
set "MODULOS=%MODULOS%,jdk.charsets"
echo       Modulos: %MODULOS%

echo [3/4] Creando dist\LeafIDE con jpackage (tarda un poco)...
if exist "%DIST%\LeafIDE" rmdir /s /q "%DIST%\LeafIDE"
if exist "%DIST%\LeafIDE" (
    echo ERROR: no se pudo reemplazar dist\LeafIDE. Cierra LeafIDE.exe y vuelve a intentarlo.
    exit /b 1
)
"%JDK_BIN%\jpackage.exe" --type app-image --name LeafIDE --app-version %VERSION% ^
    --vendor "Wharf Code Solutions" --description "IDE del compilador Leaf" ^
    --input "%TRABAJO%\entrada" --main-jar %JAR% --main-class leaf.ide.app.Main ^
    --add-modules %MODULOS% ^
    --java-options "-Dfile.encoding=UTF-8" --java-options "--enable-native-access=ALL-UNNAMED" ^
    --dest "%DIST%" || exit /b 1

echo [4/4] Listo.
echo.
echo   %DIST%\LeafIDE\LeafIDE.exe
echo.
echo Doble clic para abrir. Para el escritorio, crea un acceso directo al .exe
echo (el .exe necesita sus carpetas app\ y runtime\ al lado).
exit /b 0
