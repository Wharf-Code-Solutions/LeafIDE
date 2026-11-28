# LeafIDE

IDE de escritorio para el compilador del lenguaje **Leaf**, hecho con JavaCC. Es un proyecto escolar de la materia Autómatas 2.

Muestra a la vez el código, una consola de comandos y las fases de compilación: **léxico, sintáctico, semántico, código intermedio (cuádruplos), optimización y código objeto** (ensamblador x86 de 32 bits). Con **▷ Ejecutar** (Ctrl+F5) genera el `.exe` con MinGW y lo corre en la terminal del IDE.

## Qué incluye
- **Editor** con resaltado de Leaf, subrayado de errores y análisis en vivo.
- **Una vista por fase**: tabla de tokens, árbol sintáctico, tabla de símbolos por ámbito, cuádruplos (con la forma de tres direcciones y los temporales), cuádruplos optimizados y el ensamblador del código objeto. Al hacer clic en una fila o nodo se marca su tramo en el código.
- **Ejecutar**: *Compilar → Ejecutar* (Ctrl+F5) o el comando `ejecutar` escriben el `.s` y el `.exe` junto al archivo (con MinGW) y corren el programa en la terminal *Sistema*, donde se escribe lo que pida `ingresar`.
- **Carpeta de trabajo y explorador:** *Archivo → Abrir carpeta…* elige la carpeta (por ejemplo, la del compilador); el IDE la recuerda y las dos consolas arrancan ahí. Un panel *Explorador* muestra sus carpetas y los archivos `.txt` y `.leaf`.
- **Consolas**: *Leaf* (comandos como `compilar`, `tokens`, `ast`, `simbolos`, `cuadruplos`, `errores`, `ejecutar`; escribe `ayuda`) y *Sistema* (terminal `cmd`). Si en la terminal *Sistema* escribes `java generado.Leaf archivo.txt`, el IDE abre ese archivo y muestra sus fases (se puede apagar en *Compilar → Sincronizar la terminal Sistema con el IDE*).
- **Paneles acoplables** y **perspectivas** (Escritura, Análisis, Síntesis y Evaluación de 3 pantallas); la disposición y los ajustes se guardan en `%USERPROFILE%\.leafide`.
- **Modo demostración** (opcional): reproduce la compilación paso a paso, fase por fase.

## Manual de usuario
Todo lo que hace el IDE y cómo usarlo está en **[MANUAL.md](MANUAL.md)**.

## Descargar LeafIDE.exe
En **[Releases](https://github.com/Wharf-Code-Solutions/LeafIDE/releases)** está `LeafIDE-1.0.0-windows.zip`: descomprímelo y abre `LeafIDE\LeafIDE.exe`. No necesita Java (lo trae dentro). Para ejecutar programas hace falta MinGW de 32 bits.

## Requisitos
- Windows 11
- JDK 26 (`java -version` debe mostrar la versión 26)
- Conexión a internet la primera vez (Maven descarga las dependencias)
- MinGW de 32 bits (por ejemplo en `C:\MinGW`, con su `bin` en el PATH), solo para ejecutar programas

## Compilar y abrir
```bat
scripts\ejecutar-ide.bat
```
Compila sin pruebas y abre la ventana. Con `scripts\ejecutar-ide.bat rapido` abre lo ya compilado.

Para tener un **`LeafIDE.exe`** que funcione sin Java instalado:
```bat
scripts\empaquetar-ide.bat
```
Crea la carpeta portable `dist\LeafIDE` (con su propio Java recortado, unos 80 MB). Se copia o se comprime en `.zip` y se abre con doble clic en `LeafIDE.exe`; para el escritorio, usa un acceso directo.

Para compilar y correr todas las pruebas:
```bat
mvnw.cmd verify
```

## Estructura
| Carpeta | Contenido |
|---|---|
| `compiler/` | El compilador de Leaf (gramática JavaCC y código generado) |
| `api/` | Contratos entre el compilador y el IDE |
| `adapter-v1/` | Adaptador que conecta el compilador con la API |
| `ide-core/` | Lógica del IDE sin interfaz (pipeline, consola de comandos, demostración, ajustes) |
| `ide-ui/` | Interfaz Swing (FlatLaf, RSyntaxTextArea, ModernDocking) |
| `ide-app/` | Ensamblado y arranque |
| `ejemplos/` | Programas Leaf válidos y con errores, usados también por las pruebas |
| `scripts/` | Scripts `.bat` para compilar, abrir, actualizar la copia del compilador y restaurar un compilador dañado (`restaurar-compilador.bat`) |

## Usar el compilador sin el IDE
Tras compilar, el compilador queda en `ide-app\target\lib`. Por ejemplo:
```bat
java -cp "ide-app\target\lib\*" generado.Leaf ejemplos\validos\Fibonacci.txt
```
Como el compilador original, escribe además `Fibonacci.s` y `Fibonacci.exe` junto al programa (con `--sin-objeto` se detiene en los cuádruplos y con `--ejecutar` corre el `.exe`).

## Versión del compilador
Por defecto el IDE compila con el compilador base que esté en `C:\Leaf` (sus `.class` de `src\generado`, el repositorio [Leaf](https://github.com/Wharf-Code-Solutions/Leaf)), y lleva dentro una copia de respaldo que se elige en *Compilar → Compilador*. La barra de estado dice cuál se usa (por ejemplo, `bafd7a6 · C:\Leaf\src`). `scripts\actualizar-compilador.bat <carpeta-del-clon>` actualiza la copia de respaldo desde un clon de ese repositorio.

## Dependencias
FlatLaf, RSyntaxTextArea, Gson y ModernDocking (todas de Maven Central).
