/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.calamotmail.dao;

import com.mycompany.calamotmail.exception.CalamotMailException;
import com.mycompany.calamotmail.model.Log;
import com.mycompany.calamotmail.model.Message;
import com.mycompany.calamotmail.model.RankingTO;
import com.mycompany.calamotmail.model.User;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author eric
 */
public class UserDAO {

    private static UserDAO instance;

    private UserDAO() {

    }

    public static UserDAO getInstance() {
        if (instance == null) {
            instance = new UserDAO();
        }
        return instance;
    }

    public void insertUser(User u) throws SQLException, ClassNotFoundException, CalamotMailException {
        if (existeUser(u.getNom_usuari())) {
            throw new CalamotMailException("error.user.exists");
        }
        Connection c = Conectar();

        String sql = "INSERT INTO user(nom_usuari, nom, pass, type) VALUES (?,?,?,?);";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, u.getNom_usuari());
            ps.setString(2, u.getNom());
            ps.setString(3, u.getPass());
            ps.setBoolean(4, u.isAdmin());
            ps.executeUpdate();
        } finally {
            desconectar(c);
        }
    }

    public boolean existeUser(String username) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();
        boolean existe;
        String sql = "SELECT * FROM user where nom_usuari = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                existe = rs.next();
            }
        } finally {
            desconectar(c);
        }
        return existe;
    }

    public User getUserByUsername(String username) throws SQLException, ClassNotFoundException, CalamotMailException {
        User u = null;
        Connection c = Conectar();

        String sql = "SELECT * FROM user where nom_usuari = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String nom = rs.getString("nom");
                    String passHash = rs.getString("pass");
                    boolean isAdmin = rs.getBoolean("type");

                    u = new User(username, nom, passHash, isAdmin);

                } else {
                    throw new CalamotMailException("error.user.notfound");
                }
            }
        } finally {
            desconectar(c);
        }
        return u;
    }

    public LocalDateTime getLoginAnterior(String username) throws SQLException, ClassNotFoundException {
        java.time.LocalDateTime ultimaFecha = null;
        Connection c = Conectar();
        String sql = "SELECT date_event FROM log WHERE user = ? AND type = 'I' ORDER BY date_event DESC LIMIT 1 OFFSET 1";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ultimaFecha = rs.getTimestamp("date_event").toLocalDateTime();
                }
            }
        } finally {
            desconectar(c);
        }
        return ultimaFecha;
    }

    public void insertLog(String username) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "INSERT INTO log (user, type, date_event) VALUES (?, 'I', NOW())";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.executeUpdate();
        } finally {
            desconectar(c);
        }
    }
    public void insertLogEntero(Log log) throws SQLException, ClassNotFoundException { //Este metodo es para poner el objeto entero y marcarlo en leído (R)
        Connection c = Conectar();

        String sql = "INSERT INTO log (user, type, date_event) VALUES (?, ?, NOW())";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, log.getUser());
            ps.setString(2, log.getType());
            
            ps.executeUpdate();
        } finally {
            desconectar(c);
        }
    }
    public void canviarNom(String nom, String newNom) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "UPDATE user SET nom = ? WHERE nom_usuari = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, newNom);
            ps.setString(2, nom);

            ps.executeUpdate();
        } finally {
            desconectar(c);
        }
    }

    public void updateUserPass(String username, String newPass) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "UPDATE user SET pass = ? WHERE nom_usuari = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, newPass);
            ps.setString(2, username);

            ps.executeUpdate();
        } finally {
            desconectar(c);
        }
    }

    public List<User> getAllUsers() throws SQLException, ClassNotFoundException {
        List<User> users = new ArrayList<>();
        Connection c = Conectar();

        String sql = "SELECT nom_usuari, nom, type FROM user ORDER BY nom ASC";

        try (PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String username = rs.getString("nom_usuari");
                String nombre = rs.getString("nom");
                Boolean type = rs.getBoolean("type");
                users.add(new User(username, nombre, "", type));
            }
        } finally {
            desconectar(c);
        }
        return users;
    }

    public void insertMissatge(Message m) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "INSERT into message(emisor, receptor, subject, content, date_sent, is_read) VALUES (?, ?, ?, ?, NOW(), ?)";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, m.getEmisor().getNom_usuari());
            ps.setString(2, m.getReceptor().getNom_usuari());
            ps.setString(3, m.getAssumpte());
            ps.setString(4, m.getCos());
            ps.setBoolean(5, false);

            ps.executeUpdate();
        } finally {
            desconectar(c);
        }

    }

    public void insertLogsMissatge(String username) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "INSERT into log (user, type, date_event) VALUES (?, 'C', NOW())";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.executeUpdate();
        } finally {
            desconectar(c);
        }
    }

    public List<Message> mostrarMissatgesEnviats(String username) throws SQLException, ClassNotFoundException {
        List<Message> messages = new ArrayList<>();
        Connection c = Conectar();

        String sql = "SELECT receptor, subject, content, date_sent FROM message WHERE emisor = ? ORDER BY date_sent DESC";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String idreceptor = rs.getString("receptor");
                    String assumpte = rs.getString("subject");
                    String cos = rs.getString("content");
                    LocalDateTime data = rs.getTimestamp("date_sent").toLocalDateTime();

                    User emisor = new User();
                    emisor.setNom_usuari(username);

                    User receptor = new User();
                    receptor.setNom_usuari(idreceptor);

                    messages.add(new Message(receptor, assumpte, cos, data));
                }
            }
        } finally {
            desconectar(c);
        }
        return messages;
    }

    public List<Message> mostarMissatgesRebuts(String username) throws SQLException, ClassNotFoundException {
        List<Message> messages = new ArrayList<>();
        Connection c = Conectar();

        String sql = "SELECT idmessage, emisor, subject, content, date_sent, is_read FROM message WHERE receptor = ? ORDER BY date_sent DESC";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int idmessage = rs.getInt("idmessage");
                    String idemisor = rs.getString("emisor");
                    String assumpte = rs.getString("subject");
                    String cos = rs.getString("content");

                    LocalDateTime data = rs.getTimestamp("date_sent").toLocalDateTime();
                    Boolean is_read = rs.getBoolean("is_read");

                    User receptor = new User();
                    receptor.setNom_usuari(username);

                    User emisor = new User();
                    emisor.setNom_usuari(idemisor);

                    messages.add(new Message(idmessage, emisor, receptor, assumpte, cos, data, is_read));
                }
            }
        } finally {
            desconectar(c);
        }
        return messages;
    }

    public void deleteMissatges(int idmessage) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "DELETE FROM message WHERE idmessage = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idmessage);

            ps.executeUpdate();

        } finally {
            desconectar(c);
        }
    }

    public void marcarMissatgeALlegit(int idmessage) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "UPDATE message SET is_read = true WHERE idmessage = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idmessage);

            ps.executeUpdate();

        } finally {
            desconectar(c);
        }
    }

    public Message getMessageById(int idmessage) throws SQLException, ClassNotFoundException {
        Message m = null;
        Connection c = Conectar();

        String sql = "SELECT m.idmessage, m.emisor, u.nom, m.subject, m.content, m.date_sent, m.is_read FROM message m INNER JOIN user u ON m.emisor = u.nom_usuari WHERE m.idmessage = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idmessage);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String usernameEmisor = rs.getString("emisor");
                    String nomRealEmisor = rs.getString("nom");
                    String assumpte = rs.getString("subject");
                    String cos = rs.getString("content");
                    LocalDateTime data = rs.getTimestamp("date_sent").toLocalDateTime();
                    boolean is_read = rs.getBoolean("is_read");

                    User emisor = new User();

                    emisor.setNom_usuari(usernameEmisor);
                    emisor.setNom(nomRealEmisor);

                    m = new Message(idmessage, emisor, assumpte, cos, data, is_read);
                }
            }
        }
        return m;
    }

    public boolean teMissatges(String username) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();
        Boolean teMissatges = false;

        String sql = "SELECT 1 FROM message WHERE emisor = ? OR receptor = ? LIMIT 1";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, username);

            try (ResultSet rs = ps.executeQuery()) {
                teMissatges = rs.next();
            }
        } finally {
            desconectar(c);
        }
        return teMissatges;
    }

    public void deleteUsers(String nom_usuari) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "DELETE FROM user WHERE nom_usuari = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, nom_usuari);
            ps.executeUpdate();

        } finally {
            desconectar(c);
        }
    }

    public void updateUserType(String nom_usuari, Boolean isAdmin) throws SQLException, ClassNotFoundException {
        Connection c = Conectar();

        String sql = "UPDATE user SET type = ? WHERE nom_usuari = ?";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setBoolean(1, isAdmin);
            ps.setString(2, nom_usuari);

            ps.executeUpdate();
        } finally {
            desconectar(c);
        }
    }

    public List<RankingTO> getTop10() throws SQLException, ClassNotFoundException {
        List<RankingTO> ranking = new ArrayList<>();
        Connection c = Conectar();

        String sql = "SELECT u.nom, l.user, COUNT(*) as total FROM log l INNER JOIN user u ON l.user = u.nom_usuari WHERE l.type = 'C' GROUP BY l.user, u.nom ORDER BY total DESC LIMIT 10";
        try (PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ranking.add(new RankingTO(
                        rs.getString("nom"),
                        rs.getString("user"),
                        rs.getInt("total")
                ));
            }
        } finally {
            desconectar(c);
        }
        return ranking;
    }

    private Connection Conectar() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/calamotmail";
        String user = "root";
        String pass = "root";
        return DriverManager.getConnection(url, user, pass);
    }

    private void desconectar(Connection c) throws SQLException {
        if (c != null && !c.isClosed()) {
            c.close();
        }
    }
}
