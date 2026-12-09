package service;

import java.io.IOException;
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

    public String sourceQRCode(Long id) {
        // a mettre dans app.properties
        String path = "http://localhost:77/patients/" + id + "/qrcode/" + id + "_qrcode.jpeg";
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
