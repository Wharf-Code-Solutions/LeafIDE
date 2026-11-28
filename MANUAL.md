# Manual de usuario de LeafIDE

LeafIDE es un programa de escritorio para escribir programas en el lenguaje **Leaf** y **ver cómo los compila el compilador, fase por fase**: léxico, sintáctico, semántico, código intermedio (cuádruplos), su optimización y el código objeto (ensamblador x86). Está pensado para estudiar y exponer el funcionamiento del compilador; además, con **▷ Ejecutar** genera el `.exe` (con MinGW) y lo corre.

Este manual explica el **IDE**. La sintaxis del lenguaje Leaf no se explica aquí; en la carpeta `ejemplos/` hay programas de muestra.

## Contenido
1. [Instalación y arranque](#1-instalación-y-arranque)
2. [Un recorrido por la pantalla](#2-un-recorrido-por-la-pantalla)
3. [Escribir, abrir y guardar programas](#3-escribir-abrir-y-guardar-programas)
4. [Compilar y ver las fases](#4-compilar-y-ver-las-fases)
5. [Errores: el panel Problemas](#5-errores-el-panel-problemas)
6. [Carpeta de trabajo y Explorador](#6-carpeta-de-trabajo-y-explorador)
7. [Las consolas](#7-las-consolas)
8. [Terminal sincronizada con el IDE](#8-terminal-sincronizada-con-el-ide)
9. [Paneles y perspectivas](#9-paneles-y-perspectivas)
10. [Modo demostración](#10-modo-demostración)
11. [Tema, ajustes y archivos que guarda el IDE](#11-tema-ajustes-y-archivos-que-guarda-el-ide)
12. [Atajos de teclado](#12-atajos-de-teclado)
13. [Problemas frecuentes](#13-problemas-frecuentes)
14. [Lo que el IDE todavía no hace](#14-lo-que-el-ide-todavía-no-hace)

---

## 1. Instalación y arranque

### Requisitos
- **Windows** (los scripts son `.bat`).
- **JDK 26** (el kit completo, no solo el JRE). Comprueba con `java -version` que la versión sea 26 y que `java` esté en el PATH.
- **Internet** la primera vez: Maven descarga lo que falta. Después ya no hace falta.
- **MinGW** (solo para **ejecutar** programas): un `gcc` de 32 bits, por ejemplo MinGW.org en `C:\MinGW`, con `C:\MinGW\bin` en el PATH. El compilador también lo busca en `C:\msys64\mingw32` y `C:\mingw32`. Sin MinGW el IDE funciona igual y muestra el código objeto; solo avisa al ejecutar.

No necesitas instalar Git, Maven ni JavaCC.

### Descargar
- **Solo para usarlo (sin Java ni compilar):** en GitHub, sección **Releases**, descarga `LeafIDE-1.0.0-windows.zip`, descomprímelo y abre `LeafIDE\LeafIDE.exe` (ver [«LeafIDE.exe»](#leafideexe-carpeta-portable)).
- Con Git: `git clone https://github.com/Wharf-Code-Solutions/LeafIDE.git C:\LeafIDE`
- O con el botón **Code → Download ZIP** de GitHub y descomprimiendo.

> **Recomendación:** pon la carpeta en una ruta corta y fuera de OneDrive (por ejemplo `C:\LeafIDE`). OneDrive puede dejar archivos a medias y la compilación falla con errores de «cannot find symbol».

### Abrir el IDE
Abre la carpeta `scripts` y ejecuta **`ejecutar-ide.bat`** (doble clic, o desde una terminal: `scripts\ejecutar-ide.bat`).

- La primera vez compila todo y puede tardar unos minutos.
- Con **`scripts\ejecutar-ide.bat rapido`** abre el IDE sin volver a compilar (usa lo ya compilado).
- Si algo falla, mira la sección [Problemas frecuentes](#13-problemas-frecuentes).

### LeafIDE.exe (carpeta portable)
Con **`scripts\empaquetar-ide.bat`** se crea la carpeta **`dist\LeafIDE`**, con `LeafIDE.exe` y un Java recortado adentro (unos 80 MB). Esa carpeta **funciona en cualquier PC con Windows sin instalar Java**: se copia o se comprime en `.zip`, y se abre con doble clic en `LeafIDE.exe`.

- Es como `ejecutar-ide.bat rapido`, pero sin necesitar Java, Maven ni el proyecto. Es una «foto» del IDE: si el IDE cambia, hay que volver a correr el script (con `rapido` empaqueta lo ya compilado). El compilador de `C:\Leaf` se sigue tomando en vivo, como siempre.
- El `.exe` **necesita sus carpetas `app` y `runtime` al lado**: mueve la carpeta `LeafIDE` completa. Para tenerlo en el escritorio, crea un **acceso directo**: clic derecho en `LeafIDE.exe` → *Mostrar más opciones → Enviar a → Escritorio (crear acceso directo)*.
- También se abre desde una consola (`C:\ruta\LeafIDE\LeafIDE.exe`), pero no es un programa de consola: los comandos siguen siendo los de las consolas del IDE.
- **Ejecutar** sigue necesitando MinGW en esa PC. Y escribir `java generado.Leaf …` en la terminal Sistema necesita Java instalado, porque el Java de dentro del IDE no queda en el PATH; los botones Compilar y Ejecutar no lo necesitan.
- Cierra `LeafIDE.exe` antes de volver a empaquetar: la carpeta `dist\LeafIDE` se reemplaza.

### Scripts de la carpeta `scripts`
| Script | Para qué |
|---|---|
| `ejecutar-ide.bat` | Compila y abre el IDE (`rapido`: abre sin compilar). |
| `empaquetar-ide.bat` | Crea la carpeta portable `dist\LeafIDE` con `LeafIDE.exe` (`rapido`: sin compilar). Ver [«LeafIDE.exe»](#leafideexe-carpeta-portable). |
| `restaurar-compilador.bat <carpeta> [--regenerar]` | Reconstruye un compilador al que le borraron archivos, desde la copia del IDE (ver [«Restaurar el compilador»](#restaurar-el-compilador-desde-la-copia-del-ide)). |
| `actualizar-compilador.bat <clon-de-Leaf>` | Actualiza la copia de respaldo del IDE desde un clon del repositorio Leaf (para quien mantiene el IDE). |

### Primera vez
Al abrir el IDE sin haberlo usado antes, aparece un selector para **elegir la carpeta de trabajo** (ver [sección 6](#6-carpeta-de-trabajo-y-explorador)). Puedes elegir la carpeta `ejemplos` del proyecto o la de tus propios programas. Si cancelas, el IDE abre igual.

---

## 2. Un recorrido por la pantalla

La ventana se organiza en **paneles** que puedes mover:

| Zona | Qué hay |
|---|---|
| Arriba | Menús **Archivo · Compilar · Ver**, y la barra con los botones **▶ Compilar** y **▷ Ejecutar**, los interruptores *Análisis en vivo* y *Resaltado*, y el botón *Demostración*. |
| Izquierda | **Explorador** de archivos de la carpeta de trabajo. |
| Centro | **Editor** donde escribes tu programa. |
| Derecha | Las **fases** de la compilación, en pestañas. |
| Abajo | **Problemas**, la consola **Leaf** y la terminal **Sistema**, en pestañas. |
| Barra inferior | Posición del cursor, archivo, estado, y a la derecha `UTF-8 · Leaf <versión> · API 1`. |

El texto que acompaña a «Leaf» en la barra inferior dice **qué compilador se está usando**: por ejemplo `bafd7a6 · C:\Leaf\src` (el compilador base de esa carpeta, en ese commit de Git) o `bafd7a6 · copia del IDE` (la copia de respaldo que lleva el IDE, en la versión que tenga). Ver [«Qué compilador usa el IDE»](#qué-compilador-usa-el-ide).

---

## 3. Escribir, abrir y guardar programas

- **Editor:** tiene números de línea y **resaltado de colores** del lenguaje. El interruptor **Resaltado** de la barra lo apaga si prefieres texto plano.
- **Análisis en vivo:** mientras escribes, el IDE compila solo medio segundo después de que dejes de teclear y subraya los errores. El interruptor **Análisis en vivo** lo apaga.
- **Un documento a la vez.** Al abrir otro archivo, si hay cambios sin guardar, el IDE pregunta qué hacer.

Menú **Archivo**:

| Opción | Atajo | Qué hace |
|---|---|---|
| Nuevo | Ctrl+N | Documento en blanco. |
| Abrir… | Ctrl+O | Abre un archivo (`.leaf` o `.txt`). |
| Abrir carpeta… | Ctrl+Mayús+O | Elige la carpeta de trabajo. |
| Guardar | Ctrl+S | Guarda el archivo actual. |
| Guardar como… | Ctrl+Mayús+S | Guarda con otro nombre. Si no escribes extensión, añade `.leaf`; `.txt` también es válido. |
| Salir | — | Cierra el IDE (pregunta si hay cambios sin guardar). |

El compilador no distingue por la extensión: un programa en `.txt` y otro en `.leaf` se compilan igual.

---

## 4. Compilar y ver las fases

Pulsa **▶ Compilar** o **F5** (también el menú *Compilar → Compilar*). El IDE compila lo que hay en el editor, **aunque no lo hayas guardado**.

A la derecha aparece una pestaña por fase, con el estado en su título (`· OK`, `· con errores`, `· omitida`, `· próximamente`):

| Fase | Qué muestra |
|---|---|
| **Análisis léxico** | Tabla de **tokens** (número, línea, columna, tipo, lexema, categoría) y un conteo por categoría. Tiene un cuadro de **filtro**. |
| **Análisis sintáctico** | El **árbol sintáctico** (AST) del programa y un volcado en texto. |
| **Análisis semántico** | La **tabla de símbolos** agrupada por ámbito (nombre, tipo, categoría, ámbito, offset…) y la **traza de ámbitos** (entrar, salir, insertar, buscar). |
| **Código intermedio (cuádruplos)** | Tres pestañas: **Cuádruplos** (operación, arg 1, arg 2, resultado, agrupadas en «Programa principal» y «Función X»), **Tres direcciones** (el mismo código escrito como `t1 = $a + $b`) y **Temporales** (el tipo de cada `t1`, `t2`…). |
| **Optimización** | Lo que hace el **optimizador del compilador** con el código intermedio. Tres pestañas: **Cuádruplos optimizados** (la lista definitiva, con las mismas 4 columnas y grupos), **Tres direcciones** (el código optimizado en texto) y **Resumen** (cuántas cuádruplas tenía el código intermedio y cuántas quedan, por ejemplo «8 → 6 (2 menos)»). La lista original se ve en la fase de código intermedio. El IDE no muestra qué transformación produjo cada cuádrupla, porque el compilador no lo anota. |
| **Código objeto** | El **ensamblador x86 de 32 bits** (sintaxis Intel) que genera el compilador a partir de los cuádruplos optimizados: es el texto del archivo `.s`. Cada cuádruplo aparece como comentario (`# t2 = $n <= 1`) encima de sus instrucciones, así que se puede seguir la tabla de la optimización línea por línea. Dos pestañas: **Ensamblador (.s)** y **Resumen** (líneas, instrucciones y de cuántas cuádruplas sale). Aquí no se llama a MinGW: el `.s` y el `.exe` se escriben al **ejecutar**. |

**Si una fase tiene errores**, las siguientes se marcan como *omitidas*: por ejemplo, si hay un error sintáctico no se hace el análisis semántico, y el código intermedio (y con él la optimización y el código objeto) solo existe cuando el programa **no tiene ningún error**.

### Ejecutar el programa
Pulsa **▷ Ejecutar** o **Ctrl+F5** (también *Compilar → Ejecutar*, o el comando `ejecutar` de la consola Leaf). El IDE:
1. Compila lo que hay en el editor (aunque no lo hayas guardado) y actualiza las pestañas, como F5. Si hay errores, los muestra en la consola Leaf y no ejecuta nada.
2. Escribe **`<archivo>.s`** (ensamblador) y **`<archivo>.exe`** junto al archivo del editor, con MinGW, igual que `java generado.Leaf <archivo>`. Se sobrescriben cada vez. Si el documento es nuevo y nunca se guardó, van a la carpeta temporal `%TEMP%\leafide` (`programa.s` y `programa.exe`).
3. Corre el `.exe` en la **terminal Sistema**, que se pone al frente: ahí se ve lo que imprime y se escribe lo que pida `ingresar`. **Ctrl+C** lo detiene.

La consola Leaf dice dónde quedaron el `.s` y el `.exe`. El `.exe` funciona solo (sin Java ni MinGW), en cualquier Windows.

- Si no hay MinGW, la consola Leaf lo avisa («no se encontró gcc (MinGW)…») y no se ejecuta nada; el código objeto se sigue viendo en su pestaña.
- Si la terminal Sistema ya tiene un programa en marcha (por ejemplo, esperando un `ingresar`), el IDE pide terminarlo primero. Mientras el `.exe` está abierto, Windows no deja reemplazarlo.
- El `.exe` se genera con el **mismo compilador** que usan las pestañas (el de `C:\Leaf` o la copia del IDE) y con su biblioteca de apoyo `leaf_runtime.c`.

### Qué compilador usa el IDE
Por defecto, el IDE compila con **el compilador base de la carpeta `C:\Leaf`**: usa los `.class` que hay en `C:\Leaf\src\generado`, exactamente los mismos que ejecuta `java generado.Leaf` desde `C:\Leaf\src`. Así, lo que ves en las pestañas es lo que hace tu compilador real.

- Si cambias el compilador y lo vuelves a compilar con `javac`, el IDE lo nota solo en la siguiente compilación (no hace falta reiniciarlo).
- **Si faltan archivos** (por ejemplo, porque se borró `src\generado` o `Leaf.class`, o porque aún no compilaste con `javac`), la fase léxica termina en «fallo interno» con el motivo, por ejemplo «No está `C:\Leaf\src\generado\Leaf.class` (¿se borró o falta compilar con javac?)», y las demás fases se omiten. El IDE **no esconde el problema** usando su copia por su cuenta.
- El IDE lleva dentro una **copia de respaldo** del compilador. Para usarla: **Compilar → Compilador → Copia del IDE (respaldo)**. Para volver: **Compilar → Compilador → Compilador base de C:\Leaf**.
- Si tu compilador está en otra carpeta: **Compilar → Compilador → Elegir carpeta del compilador…** (la que contiene `src\generado`, o directamente su `src`).
- La elección se recuerda al cerrar el IDE.
- **La primera vez** que se abre el IDE en un equipo, si la carpeta `C:\Leaf` no existe (por ejemplo, alguien que solo descargó el IDE), arranca con la copia del IDE para que funcione de inmediato. Después se respeta lo que elijas.

### Restaurar el compilador desde la copia del IDE
Si a una carpeta del compilador le borraron archivos (todo `src\generado`, o incluso el `.jj`/`.jjt`), puedes reconstruirla con la copia de respaldo del IDE:
```
scripts\restaurar-compilador.bat C:\LeafPrueba
scripts\restaurar-compilador.bat C:\LeafPrueba --regenerar
```
- La carpeta es **obligatoria**: el script nunca elige una por su cuenta. Antes de copiar, dice qué va a hacer y pregunta «¿Continuar? (S/N)» (con `--si` no pregunta).
- Copia `src\Leaf.jjt` y los `.java` de `src\generado` (sin los dos archivos propios del IDE) y compila con `javac`. Los archivos que ya existan se sobrescriben; **no borra nada** ni toca `src\pruebas`.
- Sin opciones, copia también los `.java` que generó JavaCC. Con **`--regenerar`** copia solo el `.jjt` y los `.java` hechos a mano, y vuelve a generar el parser con `jjtree` y `javacc` (deben estar en el PATH), como se hace en clase.
- Restaura la **versión de la copia del IDE** (la que dice la barra de estado con «copia del IDE»). Si tu compilador tiene cambios más nuevos que no se pasaron al IDE con `scripts\actualizar-compilador.bat`, esos no estarán.

### Enlace entre las vistas y el código
- Haz **clic en una fila** de tokens (o en un nodo del árbol, o en una fila de la tabla de símbolos): el IDE **marca ese tramo en el editor**.
- Al revés, al mover el cursor por el editor se **seleccionan** el token o el nodo que están bajo él.
- Las tablas permiten **filtrar** (cuadro de texto) y **agrupar** (casilla *Agrupar*).
- Las filas de la tabla de cuádruplos todavía no enlazan con el código: el compilador no guarda de qué línea viene cada cuádrupla.

---

## 5. Errores: el panel Problemas

La pestaña **Problemas** (abajo) lista todos los errores con su fase, línea, columna y mensaje; su título muestra el total, por ejemplo `Problemas (3)`. Los errores también se **subrayan en el editor**.

- **Clic en un problema** lleva el cursor a esa línea y columna.
- El estado de la barra inferior resume el resultado: «Compilación sin errores» o «✖ N diagnósticos».

---

## 6. Carpeta de trabajo y Explorador

La **carpeta de trabajo** es el «proyecto» sobre el que trabaja el IDE (por ejemplo, la carpeta donde guardas tus programas o la del compilador).

- **Archivo → Abrir carpeta…** (Ctrl+Mayús+O) la elige. El IDE **la recuerda** y la abre sola la próxima vez.
- Las dos consolas (Leaf y Sistema) **arrancan en esa carpeta** y se mueven a ella cuando abres otra. Los diálogos de abrir y guardar también parten de ahí.
- Si la terminal Sistema tiene un programa en marcha, no se mueve y el estado te avisa.

El panel **Explorador** muestra el árbol de la carpeta:
- Solo carpetas y archivos **`.txt` y `.leaf`**. Se ocultan las carpetas que empiezan con punto y las de compilación (`target`, `out`).
- **Doble clic** (o Enter) sobre un archivo lo abre en el editor; si había cambios sin guardar, pregunta.
- El botón **↻** vuelve a leer la carpeta (útil si creaste un archivo desde fuera).

---

## 7. Las consolas

Abajo hay dos consolas en pestañas. La que queda al frente al abrir es **Sistema**; al pulsar F5, el IDE muestra **Leaf** con el resultado.

En ambas: **↑ ↓** recorren el historial y **Ctrl+L** limpia la pantalla. Solo en la consola **Leaf**: **Tab** completa nombres de comandos, fases y valores, y con **doble clic** sobre una línea que diga «Línea N, Columna M» el cursor del editor salta ahí.

### Consola Leaf
Es una consola propia del IDE con comandos para trabajar con el compilador. Escribe `ayuda` para ver la lista, o `ayuda <comando>` para el detalle.

| Comando | Qué hace |
|---|---|
| `compilar [archivo] [--hasta=fase]` | Compila el editor (o un archivo) y muestra los errores. Sin archivo, actualiza las pestañas igual que el botón. |
| `leafc <archivo> [--hasta=fase]` | Compila un archivo del disco sin tocar el editor. |
| `lexico`, `sintactico`, `semantico`, `intermedio`, `optimizar`, `objeto` | Compilan hasta esa fase. |
| `tokens [archivo]` | Imprime la tabla de tokens. |
| `ast [archivo]` | Imprime el árbol sintáctico. |
| `simbolos [archivo]` | Imprime la tabla de símbolos. |
| `cuadruplos [archivo]` | Imprime la tabla de cuádruplos. |
| `optimizado [archivo]` | Imprime la tabla de cuádruplos optimizados. |
| `errores [archivo]` | Muestra solo el informe de errores. |
| `fases` | Lista las fases y cuáles están implementadas. |
| `version` | Versión del IDE, del compilador y de Java. |
| `abrir <ruta>`, `guardar [ruta]`, `nuevo` | Manejan el archivo del editor. |
| `ls [ruta]`, `cd [ruta]` | Listan y cambian la carpeta de esta consola. |
| `tema claro` / `tema oscuro` | Cambia el tema. |
| `perspectiva [nombre]` | Sin nombre, lista las perspectivas; con nombre, la aplica. |
| `limpiar` (o `cls`) | Borra la pantalla. |
| `ejecutar [archivo]` | Compila, genera el `.s` y el `.exe` con MinGW y corre el programa en la terminal Sistema (ver [«Ejecutar el programa»](#ejecutar-el-programa)). Sin archivo usa el editor. |

Las rutas pueden ser relativas a la carpeta de la consola. Los valores de `--hasta` son `lexico`, `sintactico`, `semantico`, `intermedio`, `optimizacion` y `objeto`.

### Terminal Sistema
Es un `cmd` de Windows dentro del IDE. Cada línea se ejecuta como comando, en la carpeta de trabajo; `cd` cambia de carpeta y `cd C:\otra` o `D:` cambian de unidad. Si un programa pide datos, lo que escribas va a su entrada. **Ctrl+C** detiene el programa en marcha. No es una terminal completa: sirve para comandos y programas de línea de comandos, no para programas de pantalla completa ni colores ANSI.

La terminal se comporta **igual que un `cmd` normal**: el IDE no le añade nada. Para ejecutar el compilador base, ve a su carpeta y escribe el comando del manual:
```
cd C:\Leaf\src
java generado.Leaf pruebas\SumaBasica.txt
```
Esa línea ejecuta los `.class` de esa carpeta e imprime la salida completa del compilador (informe de errores y, si no hay errores, el código intermedio, el código intermedio optimizado y dónde quedaron el `.s` y el `.exe`, que el compilador genera siempre junto al programa). Si faltan archivos del compilador, verás el mismo error que en cualquier `cmd`. Con `--guardar` el compilador escribe además un archivo `.cuad` junto al programa, con `--tres-dir` agrega la forma de tres direcciones, con `--ejecutar` corre además el `.exe` y con `--sin-objeto` se detiene en los cuádruplos.

---

## 8. Terminal sincronizada con el IDE

Cuando escribes en la terminal **Sistema** del IDE `java generado.Leaf <archivo>`, además de ejecutarse el comando de verdad, **el IDE abre ese archivo en el editor y muestra todas sus fases**. Así lo que ves en la terminal y en las pestañas es del mismo programa.

- La ruta relativa se resuelve contra la carpeta que muestra el prompt de la terminal.
- Si el editor tenía cambios sin guardar, el IDE pregunta antes de abrir el archivo.
- Si el archivo no existe, la terminal muestra su propio error y el IDE no cambia nada.
- Con el **modo demostración** activo, la demostración se reinicia con ese archivo.
- Se activa y desactiva en **Compilar → Sincronizar la terminal Sistema con el IDE** (viene activado y se recuerda).
- Solo funciona con la terminal Sistema **del IDE**; un `cmd` abierto aparte no avisa al IDE.

---

## 9. Paneles y perspectivas

Todos los paneles se pueden **arrastrar**: suelta la cabecera de un panel sobre otro para formar pestañas, junto a un borde para dividir, o fuera de la ventana para convertirlo en una **ventana aparte** (útil con un segundo monitor).

- El menú **⋮** de cada panel permite **separarlo a una ventana** o devolverlo.
- Un panel cerrado con la **×** vuelve desde **Ver → Paneles**. Una **fase** cerrada vuelve como pestaña junto a las demás fases que se vean (lo mismo cuando la muestra el modo demostración).
- El Editor no se puede cerrar.

### Perspectivas
Una *perspectiva* es una disposición predefinida de los paneles. Se eligen en **Ver → Perspectiva** o con el comando `perspectiva`:

| Perspectiva | Disposición |
|---|---|
| **Escritura** | Explorador, editor y consolas. Las fases ocultas. |
| **Análisis** | Explorador, editor y las fases léxica, sintáctica y semántica en pestañas. (La que abre la primera vez.) Si después se muestran el código intermedio, la optimización o el código objeto (por ejemplo, con la demostración), entran como pestañas en ese mismo grupo. |
| **Síntesis** | Editor y, en columnas, código intermedio y optimización (para compararlos lado a lado) y código objeto. |
| **Evaluación (3 pantallas)** | Pantalla 1: explorador, editor, consolas y las cuatro primeras fases (léxico, sintáctico, semántico e intermedio) en pestañas. Pantalla 2: Optimización. Pantalla 3: Código objeto. Con varios monitores, las ventanas 2 y 3 se abren en el segundo y tercer monitor; con uno solo, se abren encima del principal. |

### Guardar tu propia disposición
- **Ver → Restaurar diseño:** vuelve a armar la última perspectiva elegida.
- **Ver → Guardar disposición actual como…:** guarda cómo tienes los paneles con un nombre.
- **Ver → Disposiciones guardadas:** lista y recupera las que guardaste.
- Al cerrar, el IDE guarda la disposición y **la restaura al abrir**, incluidas las ventanas separadas.

---

## 10. Modo demostración

Sirve para **explicar una compilación paso a paso**. Es **opcional**: siempre está apagado al abrir el IDE y no cambia nada mientras no lo actives.

**Activar:** botón **Demostración** de la barra, o *Compilar → Modo demostración*. Aparece una barra de controles y una línea de narración.

El IDE compila el programa del editor y lo «reproduce» fase por fase: los tokens van apareciendo en la tabla, el árbol crece nodo por nodo, aparecen los símbolos, luego las cuádruplas, las cuádruplas optimizadas y por último el código objeto, línea por línea. La fase en curso lleva **▶** en su título, se pone al frente, y cada elemento marca su tramo en el editor.

| Control | Atajo | Qué hace |
|---|---|---|
| ⏮ Reiniciar | — | Vuelve al principio. |
| ▶ Paso | F6 | Muestra un elemento más. |
| ⏭ Siguiente fase | F7 | Completa la fase actual y pasa a la siguiente. |
| ▶▶ Automático / ⏸ Pausa | F8 | Avanza solo; el deslizador **Velocidad** ajusta el ritmo. |

La línea de narración usa datos reales, por ejemplo: «Léxico: 4 de 14 → 4 · 1 · 17 · ENTERO_T · entero · Tipo de dato». Si una fase tiene errores, la demostración llega hasta ahí y los errores se anuncian al final.

Mientras está activo: F5 y el comando `compilar` reinician la demostración, el análisis en vivo no pisa lo mostrado, y si editas el código la demostración se vuelve a compilar desde cero. Se apaga volviendo a pulsar el botón.

---

## 11. Tema, ajustes y archivos que guarda el IDE

- **Tema:** *Ver → Tema claro / Tema oscuro* (o el comando `tema`).
- **Limpiar consola:** *Ver → Limpiar consola* limpia la consola que tengas en uso.

El IDE guarda todo en la carpeta **`%USERPROFILE%\.leafide`**:

| Archivo | Contenido |
|---|---|
| `ajustes.properties` | Tema, análisis en vivo, resaltado, última perspectiva, carpeta de trabajo, la sincronización de la terminal y qué compilador usar (el de una carpeta, por defecto `C:\Leaf`, o la copia del IDE). |
| `layouts\ultima.xml` | La disposición de los paneles al cerrar (se restaura al abrir). |
| `layouts\<nombre>.xml` | Las disposiciones que guardaste con nombre. |

Para **empezar de cero**, cierra el IDE y borra esa carpeta (o solo el archivo que quieras reiniciar). No contiene tus programas.

---

## 12. Atajos de teclado

| Atajo | Acción |
|---|---|
| F5 | Compilar |
| Ctrl+F5 | Ejecutar (genera el `.exe` y lo corre en la terminal Sistema) |
| Ctrl+N / Ctrl+O / Ctrl+S | Nuevo / Abrir / Guardar |
| Ctrl+Mayús+S | Guardar como |
| Ctrl+Mayús+O | Abrir carpeta |
| F6 / F7 / F8 | Demostración: paso / siguiente fase / automático o pausa |
| ↑ ↓ (en una consola) | Historial |
| Tab (en la consola Leaf) | Completar |
| Ctrl+L (en una consola) | Limpiar pantalla |
| Ctrl+C (en la terminal Sistema) | Detener el programa en marcha (con texto seleccionado, copia) |

---

## 13. Problemas frecuentes

| Síntoma | Causa probable y solución |
|---|---|
| `ejecutar-ide.bat` falla con muchos errores `cannot find symbol` en `generado` | Carpeta incompleta o sincronizada por OneDrive. Mueve el proyecto a una ruta como `C:\LeafIDE` y vuelve a clonar con Git (no copies a mano). Si ya había un intento fallido, ejecuta `mvnw.cmd clean package -DskipTests`. |
| Error de versión de Java | Instala el **JDK 26** (no el JRE) y comprueba `java -version`. Si hay otro Java antes en el PATH, quítalo o ajusta `JAVA_HOME`. |
| No descarga nada / se queda esperando | La primera vez hace falta internet. Revisa proxy, firewall o antivirus que bloqueen `repo.maven.apache.org`. |
| `ejecutar-ide.bat rapido` dice que no puede acceder al archivo jar | Aún no se ha compilado: ejecútalo sin `rapido`. |
| `empaquetar-ide.bat` dice que no pudo reemplazar `dist\LeafIDE` | `LeafIDE.exe` está abierto. Ciérralo y vuelve a ejecutar el script. |
| No puedo recompilar y aparece un error de acceso al `.jar` | Hay una ventana de LeafIDE abierta (Windows bloquea el archivo). Ciérrala y vuelve a ejecutar. |
| El comando `java generado.Leaf …` de la terminal Sistema dice «Could not find or load main class generado.Leaf» | Como en cualquier `cmd`: ejecútalo desde la carpeta que contiene `generado` (por ejemplo `C:\Leaf\src`) y comprueba que el compilador esté compilado con `javac`. |
| La fase léxica dice «No se encuentra el compilador» o «No está …\Leaf.class» | Faltan archivos del compilador base en la carpeta elegida, o no está compilado. Regenera/compila el compilador en `C:\Leaf`, o usa **Compilar → Compilador → Copia del IDE (respaldo)**. |
| La fase léxica dice que el compilador «no es compatible con el IDE» | El compilador de la carpeta cambió algo que el IDE usa (un nombre o un método). Usa la copia del IDE mientras tanto y avisa para adaptar el IDE. |
| El explorador dice «Sin carpeta» | Usa *Archivo → Abrir carpeta…*. Si la carpeta guardada ya no existe, el IDE vuelve a pedirla. |
| Al ejecutar, la consola Leaf dice «no se encontró gcc (MinGW)» | Instala MinGW (32 bits) y agrega su carpeta `bin` al PATH, o indica la ruta con la variable de entorno `LEAF_GCC` (por ejemplo `C:\MinGW\bin\gcc.exe`). Reinicia el IDE para que vea el PATH nuevo. |
| Al ejecutar, MinGW dice «Permission denied» | El `.exe` anterior sigue abierto (por ejemplo, esperando un `ingresar` en la terminal Sistema o en otra ventana). Termínalo (Ctrl+C) y vuelve a ejecutar. |
| Al arrancar sale un aviso de FlatLaf sobre «restricted method» | Es un aviso de Java sobre una biblioteca; no afecta al funcionamiento. |
| Quiero volver a como estaba al principio | *Ver → Restaurar diseño*, o borra `%USERPROFILE%\.leafide\layouts\ultima.xml`. |

---

## 14. Lo que el IDE todavía no hace
- El código objeto no enlaza sus líneas con la tabla de cuádruplos ni con el editor (cada cuádruplo se ve como comentario en el `.s`).
- La optimización no indica qué transformación produjo cada cuádrupla (el compilador no lo anota).
- Edita **un archivo a la vez** (sin pestañas de documentos), y el explorador no crea, borra ni renombra archivos.
- El explorador solo lista `.txt` y `.leaf`.
- Las filas de la tabla de cuádruplos no enlazan con la línea del código.
- No hay autocompletado de código.

Versión del IDE: ver `version` en la consola Leaf. Código y ejemplos: <https://github.com/Wharf-Code-Solutions/LeafIDE>.
