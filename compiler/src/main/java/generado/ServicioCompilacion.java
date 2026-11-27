package generado;

import java.io.File;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Punto de entrada para compilar texto en memoria (lo usará el IDE).
 * Va en el paquete "generado" porque el estado de Leaf es package-private.
 */
public final class ServicioCompilacion {

    private ServicioCompilacion() {}

    /** synchronized: el estado de Leaf es static, así que solo una compilación a la vez. */
    public static synchronized ResultadoCompilacion compilar(String codigo) {
        // --- Hallazgo 2: reiniciar el estado estático de Leaf ---
        Leaf.errores.clear();
        Leaf.totalErrores = 0;
        Leaf.pilaAberturas.clear();

        // --- Hallazgo 1: compilar texto en vez de un archivo ---
        Leaf parser = new Leaf(new StringReader(codigo));
        Token tokenInicial = parser.token;   // cabeza ficticia; .next recorre todos los tokens
        SimpleNode raiz = null;

        try {
            raiz = parser.programa();
        } catch (ParseException e) {
            Leaf.registrarErrorSintactico(Leaf.tokenParaError(e), Leaf.mensajeReporteError(e));
        } catch (TokenMgrError e) {
            Leaf.totalErrores++;
            Leaf.errores.add("Tipo de Error: Léxico : Colapso fatal del motor al leer caracteres.");
        }

        TablaSimbolos tabla = null;
        VisitanteSemantico visitante = null;
        if (raiz != null) {
            visitante = new VisitanteSemantico();
            try {
                raiz.jjtAccept(visitante, null);
            } catch (RuntimeException e) {
                // Un AST parcial (por errores sintácticos) no debe tumbar al IDE
                Leaf.totalErrores++;
                Leaf.errores.add("Tipo de Error: Interno : El análisis semántico se interrumpió (" + e + ").");
            }
            tabla = visitante.tabla;
        }

        // Igual que Leaf.main: el código intermedio solo se genera si el programa no tiene errores
        GeneradorCodigoIntermedio generador = null;
        String falla = null;
        if (raiz != null && visitante != null && Leaf.errores.isEmpty()) {
            try {
                generador = new GeneradorCodigoIntermedio(visitante);
                generador.generar(raiz);
            } catch (RuntimeException e) {
                generador = null;
                falla = String.valueOf(e.getMessage() != null ? e.getMessage() : e);
            }
        }

        // Igual que Leaf.main: la lista optimizada sale del código intermedio y es la definitiva
        List<Cuadrupla> optimizado = null;
        Optimizador optimizador = null;
        String fallaOptimizacion = null;
        if (generador != null) {
            try {
                optimizador = new Optimizador(generador);
                optimizado = optimizador.optimizar(generador.getCuadruplas());
            } catch (RuntimeException | LinkageError e) {
                // LinkageError: el compilador cargado (por ejemplo, el de C:\Leaf) no trae optimizador o es distinto
                optimizado = null;
                fallaOptimizacion = motivo(e);
            }
        }

        // Igual que Leaf.main: el código objeto (ensamblador x86) sale de la lista optimizada. Aquí solo se genera el
        // texto, en memoria; el .s y el .exe (con MinGW) se escriben con construirEjecutable, cuando se pide ejecutar.
        String objeto = null;
        String fallaObjeto = null;
        if (optimizado != null) {
            try {
                objeto = new GeneradorCodigoObjeto(optimizado, optimizador.getTiposTemporales(),
                        generador.getSimbolosIR()).generar();
            } catch (RuntimeException | LinkageError e) {
                // LinkageError: un compilador sin generador de código objeto (o distinto al que conoce el IDE)
                fallaObjeto = motivo(e);
            }
        }

        // Copia ordenada por línea: el IDE no debe depender de la lista estática
        ArrayList<String> ordenados = new ArrayList<>(Leaf.errores);
        ordenados.sort(Comparator.comparingInt(Leaf::extraerLinea));
        return new ResultadoCompilacion(ordenados, raiz, tabla, tokenInicial, generador, falla, optimizado, fallaOptimizacion,
                objeto, fallaObjeto);
    }

    /**
     * Compila el código y, si no tiene errores, escribe {@code <fuente>.s} y {@code <fuente>.exe} junto a {@code fuente}
     * con {@code CompiladorMinGW}, igual que {@code java generado.Leaf <fuente>}. No ejecuta el programa.
     * <p>
     * Devuelve solo tipos de Java porque el IDE lo llama por reflexión (el compilador puede venir de otra carpeta):
     * {@code exito} ("true"/"false"), {@code mensaje}, y {@code ensamblador} y {@code ejecutable} (rutas) si se llegó
     * a escribir el .s.
     */
    public static Map<String, String> construirEjecutable(String codigo, File fuente) {
        Map<String, String> r = new LinkedHashMap<>();
        r.put("exito", "false");
        ResultadoCompilacion c = compilar(codigo);
        if (c.hayErrores()) {
            r.put("mensaje", "El programa tiene " + c.errores.size() + " error(es): corrígelos antes de ejecutarlo.");
            return r;
        }
        String falla = c.fallaCodigoIntermedio != null ? "No se pudo generar el código intermedio: " + c.fallaCodigoIntermedio
                : c.fallaOptimizacion != null ? "No se pudo optimizar el código intermedio: " + c.fallaOptimizacion
                : c.fallaObjeto != null ? "No se pudo generar el código objeto: " + c.fallaObjeto
                : c.codigoObjeto == null ? "No hay código objeto." : null;
        if (falla != null) {
            r.put("mensaje", falla);
            return r;
        }
        try {
            CompiladorMinGW.Resultado b = CompiladorMinGW.construir(fuente, c.codigoObjeto);
            r.put("exito", String.valueOf(b.exito));
            r.put("ensamblador", b.ensamblador.getAbsolutePath());
            r.put("ejecutable", b.ejecutable.getAbsolutePath());
            r.put("mensaje", b.mensaje);
        } catch (RuntimeException | LinkageError e) {
            r.put("mensaje", "No se pudo generar el ejecutable: " + motivo(e));
        }
        return r;
    }

    private static String motivo(Throwable e) {
        return String.valueOf(e.getMessage() != null ? e.getMessage() : e);
    }
}
