/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author Fakhrul Amin
 */
import com.Au.Automation;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AutomationDAO {
    private String jdbcURL;
    private String jdbcUsername;
    private String jdbcPassword;
    private Connection jdbcConnection;

    public AutomationDAO(String jdbcURL, String jdbcUsername, String jdbcPassword) {
        this.jdbcURL = jdbcURL;
        this.jdbcUsername = jdbcUsername;
        this.jdbcPassword = jdbcPassword;
    }

    protected void connect() throws SQLException {
        if (jdbcConnection == null || jdbcConnection.isClosed()) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
            } catch (ClassNotFoundException e) {
                throw new SQLException(e);
            }
            jdbcConnection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        }
    }

    protected void disconnect() throws SQLException {
        if (jdbcConnection != null && !jdbcConnection.isClosed()) {
            jdbcConnection.close();
        }
    }

    public void saveAutomation(Automation automation) throws SQLException {
        String sql = "INSERT INTO automations (automation_name, trigger_au, device, action, date, interval_au, time) VALUES (?, ?, ?, ?, ?, ?, ?)";
        connect();
        
        PreparedStatement statement = jdbcConnection.prepareStatement(sql);
        statement.setString(1, automation.getAutomationName());
        statement.setString(2, automation.getTrigger());
        statement.setString(3, automation.getDevice());
        statement.setString(4, automation.getAction());
        statement.setString(5, automation.getDate());
        statement.setString(6, automation.getInterval());
        statement.setString(7, automation.getTime());
        
        statement.executeUpdate();
        
        statement.close();
        disconnect();
    }

    public List<Automation> getAllAutomations() throws SQLException {
        List<Automation> listAutomations = new ArrayList<>();
        String sql = "SELECT * FROM automations";
        
        connect();
        
        PreparedStatement statement = jdbcConnection.prepareStatement(sql);
        ResultSet resultSet = statement.executeQuery();
        
        while (resultSet.next()) {
            int id = resultSet.getInt("id");
            String automationName = resultSet.getString("automation_name");
            String trigger = resultSet.getString("trigger_au");
            String device = resultSet.getString("device");
            String action = resultSet.getString("action");
            String date = resultSet.getString("date");
            String interval = resultSet.getString("interval_au");
            String time = resultSet.getString("time");
            
            Automation automation = new Automation();
            automation.setId(id);
            automation.setAutomationName(automationName);
            automation.setTrigger(trigger);
            automation.setDevice(device);
            automation.setAction(action);
            automation.setDate(date);
            automation.setInterval(interval);
            automation.setTime(time);
            
            listAutomations.add(automation);
        }
        
        resultSet.close();
        statement.close();
        
        disconnect();
        
        return listAutomations;
    }
}

