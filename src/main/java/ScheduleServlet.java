
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.SCpackage.Schedule;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ScheduleServlet")
public class ScheduleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/userdb", "root", "123456");
        } catch (ClassNotFoundException | SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Schedule> schedules = getSchedulesFromDB();
            req.setAttribute("schedules", schedules);
            req.getRequestDispatcher("schedules.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        
        
            if ("add".equals(action)) {
                String routine = req.getParameter("routine");
                String time = req.getParameter("time");
                String activity1 = req.getParameter("activity1");
                String activity2 = req.getParameter("activity2");
                String activity3 = req.getParameter("activity3");
                try {
                    addScheduleToDB(routine, time, activity1, activity2, activity3);
                    resp.sendRedirect(req.getContextPath() + "/ScheduleServlet");
                return;
                } catch (SQLException e) {
                    throw new ServletException(e);
        }
            } else if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                String routine = req.getParameter("routine");
                String time = req.getParameter("time");
                String activity1 = req.getParameter("activity1");
                String activity2 = req.getParameter("activity2");
                String activity3 = req.getParameter("activity3");
                try {
                updateScheduleInDB(id, routine, time, activity1, activity2, activity3);
                resp.sendRedirect(req.getContextPath() + "/ScheduleServlet");
                return;
            } catch (SQLException e) {
                throw new ServletException(e);
            }
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                try {
                deleteScheduleFromDB(id);
                resp.sendRedirect(req.getContextPath() + "/ScheduleServlet");
                return;
            } catch (SQLException e) {
                throw new ServletException(e);
            }
            }  
            try {
                List<Schedule> schedules = getSchedulesFromDB();
                req.setAttribute("schedules", schedules);
                req.getRequestDispatcher("schedules.jsp").forward(req, resp);
            } catch (SQLException e) {
                throw new ServletException(e);
             }
    }
    
    private List<Schedule> getSchedulesFromDB() throws SQLException {
        List<Schedule> schedules = new ArrayList<>();
        PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM schedules");
        ResultSet rs = pstmt.executeQuery();

        while (rs.next()) {
            Schedule schedule = new Schedule();
            schedule.setId(rs.getInt("id"));
            schedule.setRoutine(rs.getString("routine"));
            schedule.setTime(rs.getString("time"));
            schedule.setActivity1(rs.getString("activity1"));
            schedule.setActivity2(rs.getString("activity2"));
            schedule.setActivity3(rs.getString("activity3"));
            schedules.add(schedule);
        }

        return schedules;
    }

    private void addScheduleToDB(String routine, String time, String activity1, String activity2, String activity3) throws SQLException {
        PreparedStatement pstmt = conn.prepareStatement("INSERT INTO schedules (routine, time, activity1, activity2, activity3) VALUES (?,?,?,?,?)");
        pstmt.setString(1, routine);
        pstmt.setString(2, time);
        pstmt.setString(3, activity1);
        pstmt.setString(4, activity2);
        pstmt.setString(5, activity3);
        pstmt.executeUpdate();
    }

    private void updateScheduleInDB(int id, String routine, String time, String activity1, String activity2, String activity3) throws SQLException {
        PreparedStatement pstmt = conn.prepareStatement("UPDATE schedules SET routine=?, time=?, activity1=?, activity2=?, activity3=? WHERE id=?");
        pstmt.setString(1, routine);
        pstmt.setString(2, time);
        pstmt.setString(3, activity1);
        pstmt.setString(4, activity2);
        pstmt.setString(5, activity3);
        pstmt.setInt(6, id);
        pstmt.executeUpdate();
    }

    private void deleteScheduleFromDB(int id) throws SQLException {
        PreparedStatement pstmt = conn.prepareStatement("DELETE FROM schedules WHERE id=?");
        pstmt.setInt(1, id);
        pstmt.executeUpdate();
    }

    @Override
    public void destroy() {
        try {
            conn.close();
        } catch (SQLException e) {
            // log the error
        }
    }
}
