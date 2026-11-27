package leaf.ide.ui;

import static leaf.ide.ui.PerspectivasTest.acoplada;
import static leaf.ide.ui.PerspectivasTest.abrir;
import static leaf.ide.ui.PerspectivasTest.cerrar;
import static leaf.ide.ui.PerspectivasTest.enEdt;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.awt.Component;
import java.awt.GraphicsEnvironment;
import java.nio.file.Path;
import javax.swing.JMenu;
import javax.swing.JMenuItem;
import javax.swing.JTabbedPane;
import javax.swing.SwingUtilities;
import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * Al abrir el IDE por primera vez (perspectiva Análisis) el código intermedio, la optimización y el código objeto no
 * están acoplados. Cuando algo los muestra después (la demostración, Ver → Paneles) deben entrar como pestañas junto a
 * las demás fases, no como paneles sueltos abajo. Se omite sin pantalla.
 */
class FasesCerradasTest {

    private static PanelAcoplable panel(VentanaPrincipal v, String id) {
        return v.fases.acoplablePorId(id);
    }

    /** El grupo de pestañas que contiene al panel; {@code null} si está suelto (sin pestañas). */
    private static Component grupo(VentanaPrincipal v, String id) {
        return SwingUtilities.getAncestorOfClass(JTabbedPane.class, panel(v, id));
    }

    @Test
    void laDemostracionMuestraLasFasesCerradasComoPestanasJuntoALasDeAnalisis(@TempDir Path datos) throws Exception {
        Assumptions.assumeFalse(GraphicsEnvironment.isHeadless(), "sin pantalla");
        VentanaPrincipal v = abrir(datos); // sin ajustes: primera vez, perspectiva Análisis
        try {
            assertFalse(enEdt(() -> acoplada(v, "intermedio")), "Análisis no acopla el código intermedio");
            Component analisis = enEdt(() -> grupo(v, "semantico"));
            assertNotNull(analisis, "las fases de análisis van en pestañas");

            // Lo que hace la demostración al llegar a cada fase
            for (String id : new String[] {"intermedio", "optimizacion", "objeto"}) {
                SwingUtilities.invokeAndWait(() -> v.mostrar(panel(v, id)));
                assertTrue(enEdt(() -> acoplada(v, id)), id);
                assertSame(analisis, enEdt(() -> grupo(v, id)), id + " debe quedar como pestaña junto al análisis");
                assertTrue(enEdt(() -> panel(v, id).enVentanaPrincipal()), id);
            }
        } finally {
            cerrar(v);
        }
    }

    @Test
    void verPanelesAcoplaUnaFaseCerradaComoPestana(@TempDir Path datos) throws Exception {
        Assumptions.assumeFalse(GraphicsEnvironment.isHeadless(), "sin pantalla");
        VentanaPrincipal v = abrir(datos);
        try {
            Component analisis = enEdt(() -> grupo(v, "semantico"));
            JMenuItem item = enEdt(() -> itemDePaneles(v, "optimizacion")); // el proveedor falso nombra cada fase por su id
            assertNotNull(item, "Ver → Paneles → Optimización");
            SwingUtilities.invokeAndWait(item::doClick);
            assertSame(analisis, enEdt(() -> grupo(v, "optimizacion")));
        } finally {
            cerrar(v);
        }
    }

    private static JMenuItem itemDePaneles(VentanaPrincipal v, String inicio) {
        for (int i = 0; i < v.getJMenuBar().getMenuCount(); i++) {
            JMenu m = v.getJMenuBar().getMenu(i);
            for (int j = 0; j < m.getItemCount(); j++) {
                if (m.getItem(j) instanceof JMenu sub && sub.getText().equals("Paneles")) {
                    for (int k = 0; k < sub.getItemCount(); k++) {
                        if (sub.getItem(k).getText().startsWith(inicio)) return sub.getItem(k);
                    }
                }
            }
        }
        return null;
    }
}
