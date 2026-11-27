package leaf.adapter.v1;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import leaf.api.ArtefactoTexto;
import leaf.api.ContextoCompilacion;
import leaf.api.Estado;
import leaf.api.EventoFase;
import leaf.api.FaseCompilacion;
import leaf.api.ResultadoFase;
import org.junit.jupiter.api.Test;

class FaseObjetoTest {

    private static final class ContextoFalso implements ContextoCompilacion {
        private final String codigo;
        private final Map<String, Object> internos = new HashMap<>();

        ContextoFalso(String codigo) { this.codigo = codigo; }

        @Override public String codigo() { return codigo; }
        @Override public Optional<ResultadoFase> resultado(String faseId) { return Optional.empty(); }
        @Override public <T> T dato(String clave, Class<T> tipo) {
            Object o = internos.get(clave);
            return tipo.isInstance(o) ? tipo.cast(o) : null;
        }
        @Override public void guardar(String clave, Object valor) { internos.put(clave, valor); }
        @Override public void publicar(EventoFase evento) {}
    }

    private static ResultadoFase ejecutar(String codigo) {
        return new FaseObjeto().ejecutar(new ContextoFalso(codigo));
    }

    private static String ensamblador(ResultadoFase r) {
        return ((ArtefactoTexto) r.artefactos().get(0)).contenido();
    }

    @Test
    void estaRegistradaDespuesDeLaOptimizacion() {
        FaseCompilacion f = new ProveedorLeafV1().fases().stream()
                .filter(x -> x.id().equals("objeto")).findFirst().orElseThrow();
        assertTrue(f.implementada());
        assertEquals("Código objeto", f.nombre());
        assertEquals(List.of("optimizacion"), f.dependeDe());
    }

    @Test
    void unProgramaValidoDaElEnsambladorX86() {
        ResultadoFase r = ejecutar("definir $a como entero con valor de 2.\nmostrar($a).");

        assertEquals(Estado.OK, r.estado());
        assertEquals(List.of("Ensamblador (.s)", "Resumen"), r.artefactos().stream().map(a -> a.titulo()).toList());
        String s = ensamblador(r);
        assertTrue(s.contains(".intel_syntax noprefix"), s);
        assertTrue(s.contains("_main:"), s);
        assertTrue(s.contains("V_a"), "la variable $a vive en .bss: " + s);
        assertEquals("asm", ((ArtefactoTexto) r.artefactos().get(0)).lenguaje());
    }

    @Test
    void cadaCuadruploApareceComoComentarioEncimaDeSusInstrucciones() {
        String s = ensamblador(ejecutar("definir $a como entero con valor de 2.\nmostrar($a)."));
        assertTrue(s.contains("    # $a = 2"), s);
    }

    @Test
    void elEnsambladorSaleDeLaListaOptimizada() {
        // 2 + 3 se pliega en la optimización: en el .s ya no hay suma
        String s = ensamblador(ejecutar("definir $a como entero con valor de 2 + 3.\nmostrar($a)."));
        assertTrue(s.contains("# $a = 5"), s);
        assertTrue(!s.contains("add eax"), s);
    }

    @Test
    void elResumenCuentaLineasEInstrucciones() {
        String resumen = FaseObjeto.resumen("    .text\n_main:\n    # x = 1\n    mov eax, 1\n    ret\n", 3);
        assertTrue(resumen.contains("a partir de 3 cuádruplas"), resumen);
        assertTrue(resumen.contains("Líneas: 5"), resumen);
        assertTrue(resumen.contains("Instrucciones: 2"), resumen);
    }

    @Test
    void conErroresSeOmite() {
        ResultadoFase r = ejecutar("definir $a como entero con valor de \"hola\".");
        assertEquals(Estado.OMITIDA, r.estado());
        assertTrue(r.artefactos().isEmpty());
    }
}
