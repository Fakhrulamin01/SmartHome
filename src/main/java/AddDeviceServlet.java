/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addDevice")
public class AddDeviceServlet extends HttpServlet {
    private DeviceDAO deviceDAO;

    public void init() {
        deviceDAO = new DeviceDAO(
            getServletContext().getInitParameter("jdbcURL"),
            getServletContext().getInitParameter("jdbcUsername"),
            getServletContext().getInitParameter("jdbcPassword")
        );
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String brand = request.getParameter("brand");
        String productKey = request.getParameter("productKey");

        Device device = new Device();
        device.setBrand(brand);
        device.setProductKey(productKey);
        device.setState("Off");

        try {
            deviceDAO.addDevice(device);
            response.sendRedirect("devices.jsp");
        } catch (Exception e) {
            throw new ServletException("Database access error", e);
        }
    }
}
