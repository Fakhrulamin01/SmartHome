
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author Fakhrul Amin
  
import java.sql.*;
import java.util.ArrayList;
import java.util.List;


public class ScheduleDAO {
    private String jdbcURL;
    private String jdbcUsername;
    private String jdbcPassword;
    private Connection jdbcConnection;

    public ScheduleDAO(String jdbcURL, String jdbcUsername, String jdbcPassword) {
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

    public void insertSchedule(Schedule schedule) throws SQLException {
        String sql = "INSERT INTO schedules (routine, time, activity1, activity2, activity3) VALUES (?, ?, ?, ?, ?)";
        connect();

        PreparedStatement statement = jdbcConnection.prepareStatement(sql);
        statement.setString(1, schedule.getRoutine());
        statement.setString(2, schedule.getTime());
        statement.setString(3, schedule.getActivity1());
        statement.setString(4, schedule.getActivity2());
        statement.setString(5, schedule.getActivity3());

        statement.executeUpdate();
        statement.close();
        disconnect();
    }

    public List<Schedule> selectAllSchedules() {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT * FROM schedules";

        connect();
        Statement statement = jdbcConnection.createStatement();
        ResultSet resultSet = statement.executeQuery(sql);

        while (resultSet.next()) {
        String routine = resultSet.getString("routine");
                String time = resultSet.getString("time");
                String activity1 = resultSet.getString("activity1");
                String activity2 = resultSet.getString("activity2");
                String activity3 = resultSet.getString("activity3");

                Schedule schedule = new Schedule();
                schedule.setRoutine(routine);
                schedule.setTime(time);
                schedule.setActivity1(activity1);
                schedule.setActivity1(activity2);
                schedule.setActivity1(activity3);


            schedules.add(schedule);
            }

            resultSet.close();
            statement.close();
            disconnect();
        

        return schedules;
}
}
  */

