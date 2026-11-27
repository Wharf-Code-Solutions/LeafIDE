package generado;

import java.util.List;

/** Resultado de una compilación completa (léxico, sintáctico, semántico, código intermedio, optimización y código objeto). */
public final class ResultadoCompilacion {
    /** Mensajes con el formato original, ya ordenados por línea. */
    public final List<String> errores;
    /** Raíz del AST; null si el parser colapsó antes de producirlo. */
    public final SimpleNode raiz;
    /** Tabla tras el análisis semántico; null si no llegó a correr. */
    public final TablaSimbolos tabla;
    /** Cabeza ficticia de la lista de tokens; los tokens reales empiezan en .next */
    public final Token tokenInicial;
    /** Código intermedio (cuádruplos); null si hubo errores o si la generación falló (ver {@link #fallaCodigoIntermedio}). */
    public final GeneradorCodigoIntermedio codigoIntermedio;
    /** Motivo por el que no se pudo generar el código intermedio de un programa sin errores; null si no hubo falla. */
    public final String fallaCodigoIntermedio;
    /** Cuádruplos optimizados (la lista definitiva, como en {@code Leaf.main}); null si no hubo código intermedio o falló. */
    public final List<Cuadrupla> codigoOptimizado;
    /** Motivo por el que no se pudo optimizar (por ejemplo, un compilador sin optimizador); null si no hubo falla. */
    public final String fallaOptimizacion;
    /** Código objeto: el ensamblador x86 (texto del .s) de la lista optimizada; null si no hubo optimización o falló. */
    public final String codigoObjeto;
    /** Motivo por el que no se pudo generar el código objeto (por ejemplo, un compilador sin generador); null si no hubo falla. */
    public final String fallaObjeto;

    ResultadoCompilacion(List<String> errores, SimpleNode raiz, TablaSimbolos tabla, Token tokenInicial,
            GeneradorCodigoIntermedio codigoIntermedio, String fallaCodigoIntermedio,
            List<Cuadrupla> codigoOptimizado, String fallaOptimizacion, String codigoObjeto, String fallaObjeto) {
        this.codigoObjeto = codigoObjeto;
        this.fallaObjeto = fallaObjeto;
        this.codigoOptimizado = codigoOptimizado;
        this.fallaOptimizacion = fallaOptimizacion;
        this.errores = errores;
        this.raiz = raiz;
        this.tabla = tabla;
        this.tokenInicial = tokenInicial;
        this.codigoIntermedio = codigoIntermedio;
        this.fallaCodigoIntermedio = fallaCodigoIntermedio;
    }

    public boolean hayErrores() {
        return !errores.isEmpty();
    }
}
