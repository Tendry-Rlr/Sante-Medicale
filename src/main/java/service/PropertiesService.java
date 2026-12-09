package service;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

import utils.LoadProperties;

public class PropertiesService {
    private static final Properties properties = new Properties();

    static {
        try (InputStream input = LoadProperties.class
                .getClassLoader()
                .getResourceAsStream("application.properties")) {
            if (input == null) {
                throw new IllegalStateException(
                        "application.properties est introuvable dans le classpath");
            }

            properties.load(input);
        } catch (IOException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static String getProperty(String key) {
        return properties.getProperty(key);
    }
}