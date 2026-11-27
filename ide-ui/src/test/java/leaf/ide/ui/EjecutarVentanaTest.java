package leaf.ide.ui;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.awt.GraphicsEnvironment;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.function.Supplier;
import javax.swing.SwingUtilities;
import leaf.api.ArtefactoTexto;
import leaf.api.ContextoCompilacion;
import leaf.api.Estado;
import leaf.api.FaseCompilacion;
import leaf.api.LenguajeDef;
import leaf.api.ProveedorCompilador;
import leaf.api.ResultadoFase;
import leaf.ide.core.ConstructorEjecutable;
import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * El botón Ejecutar (Ctrl+F5): el comando {@code ejecutar} de la consola Leaf construye el programa y la terminal
 * Sistema lo corre. El «ejecutable» de la prueba es un .bat que escribe una línea, así no hace falta MinGW.
 */
class EjecutarVentanaTest {

    /** Una sola fase, el código objeto, siempre OK; y un constructor que devuelve el .bat de la prueba. */
    private static final class ProveedorConEjecutable implements ProveedorCompilador, ConstructorEjecutable {
        final List<String> pedidos = new ArrayList<>();
        final Path ejecutable;

        ProveedorConEjecutable(Path ejecutable) { this.ejecutable = ejecutable; }

        private final FaseCompilacion objeto = new FaseCompilacion() {
            @Override public String id() { return "objeto"; }
            @Override public String nombre() { return "Código objeto"; }
            @Override public List<String> dependeDe() { return List.of(); }
            @Override public ResultadoFase ejecutar(ContextoCompilacion ctx) {
                return new ResultadoFase("objeto", Estado.OK, List.of(),
                        List.of(new ArtefactoTexto("Ensamblador (.s)", "asm", "_main:\n    ret\n", null)), 0);
            }
        };

        @Override public String nombre() { return "Falso"; }
        @Override public String version() { return "abc1234"; }
        @Override public int apiVersion() { return API_VERSION; }
        @Override public List<FaseCompilacion> fases() { return List.of(objeto); }
        @Override public LenguajeDef lenguaje() { return new LenguajeDef("Falso", List.of("f")); }

        @Override
        public Resultado construirEjecutable(String codigo, Path fuente) {
            pedidos.add(codigo);
            return new Resultado(true, fuente.resolveSibling("programa.s"), ejecutable, "Ejecutable generado");
        }
    }

    private static <T> T enEdt(Supplier<T> s) throws Exception {
        List<T> r = new ArrayList<>();
        SwingUtilities.invokeAndWait(() -> r.add(s.get()));
        return r.get(0);
    }

    private static void esperarHasta(Supplier<Boolean> condicion, String que) throws Exception {
        long limite = System.currentTimeMillis() + 10_000;
        while (System.currentTimeMillis() < limite && !enEdt(condicion)) Thread.sleep(25);
        assertTrue(enEdt(condicion), "No ocurrió a tiempo: " + que);
    }

    @Test
    void ejecutarCorreElProgramaEnLaTerminalSistema(@TempDir Path datos, @TempDir Path programa) throws Exception {
        Assumptions.assumeFalse(GraphicsEnvironment.isHeadless(), "sin pantalla");
        Assumptions.assumeTrue(System.getProperty("os.name").startsWith("Windows"), "el .bat es de Windows");
        Path bat = Files.writeString(programa.resolve("hola leaf.bat"), "@echo Hola desde el programa\r\n");
        ProveedorConEjecutable proveedor = new ProveedorConEjecutable(bat);

        VentanaPrincipal v = enEdt(() -> new VentanaPrincipal(proveedor, 3_600_000, Map.of(), datos));
        try {
            SwingUtilities.invokeAndWait(() -> v.editor.cargar("mostrar(1)."));
            SwingUtilities.invokeAndWait(v::ejecutar);

            esperarHasta(() -> v.terminalSistema.texto().contains("Hola desde el programa"), "la salida del programa");
            assertEquals(List.of("mostrar(1)."), proveedor.pedidos, "se construye con el texto del editor");
            String leaf = enEdt(v.terminalLeaf::texto);
            assertTrue(leaf.contains("Ejecutable:  " + bat), leaf);
            assertTrue(enEdt(v.terminalSistema::texto).contains("\"" + bat + "\""), "la terminal muestra lo que corre");
        } finally {
            SwingUtilities.invokeAndWait(v::dispose);
        }
    }
}
