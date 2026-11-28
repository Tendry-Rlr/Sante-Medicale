package utils;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.util.Properties;
import tools.MapFile;

public class LoadProperties {

    private static final Properties properties = new Properties();

    static {
        try (InputStream input = LoadProperties.class
                .getClassLoader()
                .getResourceAsStream("application.properties")) {
            if (input == null) {
                throw new IllegalStateException(
                        "application.properties est introuvable dans le classpath");
            }
            // application.properties est un fichier texte, pas un fichier XML.
            properties.load(input);
        } catch (IOException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static String getProperty(String key) {
        return properties.getProperty(key);
    }

    public static Path saveFile(MapFile mapfile) throws IOException {
        if (mapfile == null || mapfile.getBytes() == null || mapfile.getBytes().length == 0) {
            throw new IllegalArgumentException("Aucun fichier valide n'a ete envoye");
        }

        String chemin = getProperty("cheminUpload");
        if (chemin == null || chemin.isBlank()) {
            throw new IllegalStateException("La propriete cheminUpload est obligatoire");
        }

        Path uploadDir = Paths.get(chemin).toAbsolutePath().normalize();
        Files.createDirectories(uploadDir);

        // getFileName() neutralise tout chemin eventuellement fourni par le navigateur.
        String fileName = Paths.get(mapfile.getFileNameExtension()).getFileName().toString();
        if (fileName.isBlank()) {
            throw new IllegalArgumentException("Le nom du fichier est invalide");
        }

        Path destinationPath = uploadDir.resolve(fileName);
        Files.write(
                destinationPath,
                mapfile.getBytes(),
                StandardOpenOption.CREATE,
                StandardOpenOption.TRUNCATE_EXISTING);
        return destinationPath;
    }
}
