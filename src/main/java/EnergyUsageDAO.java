/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author Fakhrul Amin
 */
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class EnergyUsageDAO {
    private String jdbcURL;
    private String jdbcUsername;
    private String jdbcPassword;
    private Connection jdbcConnection;

    public EnergyUsageDAO(String jdbcURL, String jdbcUsername, String jdbcPassword) {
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

    // Method to fetch daily usage data
    public List<Double> getDailyUsage() {
        String sql = "SELECT daily_usage FROM dailyusage";
        List<Double> dailyUsageList = new ArrayList<>();

        try {
            connect();
            PreparedStatement statement = jdbcConnection.prepareStatement(sql);
            ResultSet resultSet = statement.executeQuery();

            while (resultSet.next()) {
                double usage = resultSet.getDouble("daily_usage");
                dailyUsageList.add(usage);
            }

            resultSet.close();
            statement.close();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                disconnect();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return dailyUsageList;
    }
    public List<String> getDailyDates() {
        String sql = "SELECT date FROM dailyusage"; // Adjust SQL query as per your database schema
        List<String> dailyDates = new ArrayList<>();

        try {
            connect();
            PreparedStatement statement = jdbcConnection.prepareStatement(sql);
            ResultSet resultSet = statement.executeQuery();

            while (resultSet.next()) {
                String date = resultSet.getString("date");
                dailyDates.add(date);
            }

            resultSet.close();
            statement.close();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                disconnect();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return dailyDates;
    }
    
    // Method to fetch monthly usage data
    public List<Double> getMonthlyUsage() {
        String sql = "SELECT monthly_usage FROM monthlyusage";
        List<Double> monthlyUsageList = new ArrayList<>();

        try {
            connect();
            PreparedStatement statement = jdbcConnection.prepareStatement(sql);
            ResultSet resultSet = statement.executeQuery();

            while (resultSet.next()) {
                double usage = resultSet.getDouble("monthly_usage");
                monthlyUsageList.add(usage);
            }

            resultSet.close();
            statement.close();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                disconnect();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return monthlyUsageList;
    }
}
