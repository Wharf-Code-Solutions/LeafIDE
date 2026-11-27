package leaf.adapter.v1;

import generado.ResultadoCompilacion;
import java.util.List;
import leaf.api.Artefacto;
import leaf.api.ArtefactoTexto;
import leaf.api.ContextoCompilacion;
import leaf.api.Diagnostico;
import leaf.api.Estado;
import leaf.api.FaseCompilacion;
import leaf.api.Rango;
import leaf.api.ResultadoFase;
import leaf.api.Severidad;

/**
 * Código objeto: el ensamblador x86 de 32 bits (sintaxis Intel) que el {@code GeneradorCodigoObjeto} del compilador
 * saca de los cuádruplos optimizados, como en {@code Leaf.main}. Es el texto del {@code .s}; aquí no se llama a MinGW
 * (eso ocurre solo al ejecutar, con {@code ServicioCompilacion.construirEjecutable}). Cada cuádruplo aparece como
 * comentario encima de sus instrucciones, así que el texto ya enlaza a simple vista con la tabla de la optimización.
 */
final class FaseObjeto implements FaseCompilacion {

    @Override public String id() { return ProveedorLeafV1.FASE_OBJETO; }
    @Override public String nombre() { return "Código objeto"; }
    @Override public List<String> dependeDe() { return List.of(ProveedorLeafV1.FASE_OPTIMIZACION); }

    @Override
    public ResultadoFase ejecutar(ContextoCompilacion ctx) {
        ResultadoCompilacion r = CompilacionCompartida.obtener(ctx).resultado();
        String ensamblador = r.codigoObjeto;
        if (ensamblador == null) {
            if (r.fallaObjeto == null) return new ResultadoFase(id(), Estado.OMITIDA, List.of(), List.of(), 0);
            Diagnostico d = new Diagnostico(id(), Severidad.ERROR, Rango.DESCONOCIDO,
                    "No se pudo generar el código objeto: " + r.fallaObjeto);
            return new ResultadoFase(id(), Estado.FALLO_INTERNO, List.of(d), List.of(), 0);
        }
        int cuadruplas = r.codigoOptimizado == null ? 0 : r.codigoOptimizado.size();
        List<Artefacto> artefactos = List.of(
                new ArtefactoTexto("Ensamblador (.s)", "asm", ensamblador, null),
                new ArtefactoTexto("Resumen", "texto", resumen(ensamblador, cuadruplas), null));
        return new ResultadoFase(id(), Estado.OK, List.of(), artefactos, 0);
    }

    /** Cifras del .s: líneas, instrucciones (sin comentarios, etiquetas ni directivas) y de cuántos cuádruplos sale. */
    static String resumen(String ensamblador, int cuadruplas) {
        String[] lineas = ensamblador.split("\n", -1);
        int total = ensamblador.endsWith("\n") ? lineas.length - 1 : lineas.length;
        int instrucciones = 0;
        for (String l : lineas) {
            String t = l.strip();
            if (t.isEmpty() || t.startsWith("#") || t.startsWith(".") || t.endsWith(":") || t.contains(": .")) continue;
            instrucciones++;
        }
        return "Ensamblador x86 de 32 bits (sintaxis Intel), a partir de " + cuadruplas + " cuádruplas optimizadas\n"
                + "Líneas: " + total + "\n"
                + "Instrucciones: " + instrucciones + "\n"
                + "El .s y el .exe (con MinGW) se escriben al ejecutar: comando 'ejecutar' o Compilar → Ejecutar.";
    }
}
