package leaf.ide.app;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.TimeUnit;

/** Para las pruebas que necesitan MinGW: si está instalado y cómo correr un .exe con una entrada fija. */
final class MinGW {

    /** Los mismos lugares donde lo busca CompiladorMinGW (además del PATH). */
    private static final List<String> CANDIDATOS = List.of(
            "C:\\msys64\\mingw32\\bin\\gcc.exe", "C:\\MinGW\\bin\\gcc.exe", "C:\\mingw32\\bin\\gcc.exe");

    private MinGW() {}

    static boolean disponible() {
        if (CANDIDATOS.stream().anyMatch(c -> Files.isRegularFile(Path.of(c)))) return true;
        try {
            Process p = new ProcessBuilder("gcc", "-dumpmachine").redirectErrorStream(true).start();
            p.getInputStream().readAllBytes();
            return p.waitFor(20, TimeUnit.SECONDS) && p.exitValue() == 0;
        } catch (IOException e) {
            return false;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        }
    }

    /** Corre el programa con esa entrada y devuelve lo que escribió (UTF-8). */
    static String ejecutar(Path exe, String entrada) throws IOException, InterruptedException {
        Process p = new ProcessBuilder(exe.toString()).redirectErrorStream(true).start();
        try (OutputStream in = p.getOutputStream()) {
            in.write(entrada.getBytes(StandardCharsets.UTF_8));
        }
        String salida = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (!p.waitFor(20, TimeUnit.SECONDS)) {
            p.destroyForcibly();
            throw new IOException("El programa no terminó: " + exe);
        }
        return salida;
    }
}
