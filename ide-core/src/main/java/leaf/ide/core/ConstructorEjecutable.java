package leaf.ide.core;

import java.nio.file.Path;

/**
 * Convierte un programa de Leaf en un {@code .exe} con el compilador en uso: escribe {@code <fuente>.s} (el código
 * objeto) y {@code <fuente>.exe} (con MinGW) junto a {@code fuente}, igual que {@code java generado.Leaf <fuente>}. No
 * ejecuta el programa. Lo implementa el proveedor que arma {@code ide-app}; el comando {@code ejecutar} lo usa sin
 * saber nada del compilador.
 */
public interface ConstructorEjecutable {

    /**
     * @param exito       {@code true} si quedó el {@code .exe}
     * @param ensamblador el {@code .s} escrito; {@code null} si no se llegó a escribir
     * @param ejecutable  el {@code .exe}; {@code null} si no se llegó a escribir el {@code .s}
     * @param mensaje     lo que dijo el compilador (por ejemplo, que no encontró MinGW)
     */
    record Resultado(boolean exito, Path ensamblador, Path ejecutable, String mensaje) {}

    /** Se llama fuera del hilo de la ventana: compila y llama a MinGW, así que tarda (alrededor de un segundo). */
    Resultado construirEjecutable(String codigo, Path fuente);
}
