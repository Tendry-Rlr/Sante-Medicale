package service;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.net.HttpURLConnection;
import java.net.URI;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeoutException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.rabbitmq.client.Channel;
import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;

import modele.Patient;
import repository.PatientRepository;

@Service
public class PatientService {
    @Autowired
    private PatientRepository patientRepository;

    public List<Patient> findAll() {
        return patientRepository.findAll();
    }

    public Patient save(Patient p) {
        return this.patientRepository.save(p);
    }

    public void remove(Long id) {
        if (id != null && patientRepository.existsById(id)) {
            patientRepository.deleteById(id);
        }
    }

    public Patient find(Long id) {
        return this.patientRepository.findById(id).orElse(null);
    }

    public String pathQrCodeByPatient(Long id) {
        String path = sourceQRCode(id);
        HttpURLConnection connection = null;
        try {
            connection = (HttpURLConnection) URI.create(path).toURL().openConnection();
            connection.setRequestMethod("HEAD");
            connection.setConnectTimeout(3000);
            connection.setReadTimeout(3000);

            int status = connection.getResponseCode();
            if (status == HttpURLConnection.HTTP_NOT_FOUND) {
                return "non genere";
            }
            if (status >= HttpURLConnection.HTTP_OK && status < HttpURLConnection.HTTP_MULT_CHOICE) {
                return path;
            }
            throw new IOException("Le CDN a répondu avec le statut HTTP " + status + " pour " + path);
        } catch (IOException e) {
            throw new UncheckedIOException("Impossible de vérifier le QR code auprès du CDN", e);
        } finally {
            if (connection != null) {
                connection.disconnect();
            }
        }
    }

    public String sourceQRCode(Long id) {
        String cdn = PropertiesService.getProperty("cdn");
        System.out.println(" Patient cdn : " + cdn);
        String path = cdn + id + "/qrcode/" + id + "_qrcode.jpeg";
        System.out.println("Path : " + path);
        return path;
    }

    public void sendMessage(String adresse, String queueName, String message) throws IOException, TimeoutException {
        ConnectionFactory factory = new ConnectionFactory();
        factory.setHost(adresse);
        try (Connection connection = factory.newConnection();
                Channel channel = connection.createChannel()) {
            Map<String, Object> args = Map.of("x-queue-type", "quorum");
            channel.queueDeclare(queueName, true, false, false, args);
            channel.basicPublish("", queueName, null, message.getBytes());
            System.out.println(" [x] Sent '" + message + "'");
        }
    }
}
