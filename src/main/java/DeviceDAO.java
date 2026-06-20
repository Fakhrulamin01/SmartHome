/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author Fakhrul Amin
 */
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DeviceDAO {
    private String jdbcURL;
    private String jdbcUsername;
    private String jdbcPassword;
    private Connection jdbcConnection;

    public DeviceDAO(String jdbcURL, String jdbcUsername, String jdbcPassword) {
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

    public boolean addDevice(Device device) throws SQLException {
        String sql = "INSERT INTO devices (brand, productKey, state) VALUES (?, ?, ?)";
        connect();

        PreparedStatement statement = jdbcConnection.prepareStatement(sql);
        statement.setString(1, device.getBrand());
        statement.setString(2, device.getProductKey());
        statement.setString(3, device.getState());

        boolean rowInserted = statement.executeUpdate() > 0;
        statement.close();
        disconnect();
        return rowInserted;
    }

    public List<Device> listAllDevices() throws SQLException {
        List<Device> listDevice = new ArrayList<>();
        String sql = "SELECT * FROM devices";

        connect();

        Statement statement = jdbcConnection.createStatement();
        ResultSet resultSet = statement.executeQuery(sql);

        while (resultSet.next()) {
            int id = resultSet.getInt("id");
            String brand = resultSet.getString("brand");
            String productKey = resultSet.getString("productKey");
            String state = resultSet.getString("state");

            Device device = new Device();
            device.setId(id);
            device.setBrand(brand);
            device.setProductKey(productKey);
            device.setState(state);

            listDevice.add(device);
        }

        resultSet.close();
        statement.close();

        disconnect();

        return listDevice;
    }
}
