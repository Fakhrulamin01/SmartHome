/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.google.gson.Gson;

@WebServlet("/DeviceServlet")
public class DeviceServlet extends HttpServlet {
    private DeviceDAO deviceDAO;

    public void init() {
        deviceDAO = new DeviceDAO(
            getServletContext().getInitParameter("jdbcURL"),
            getServletContext().getInitParameter("jdbcUsername"),
            getServletContext().getInitParameter("jdbcPassword")
        );
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Device> devices = deviceDAO.listAllDevices();
            String json = new Gson().toJson(devices);
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(json);
        } catch (SQLException e) {
            throw new ServletException("Database access error", e);
        }
    }
    
}
