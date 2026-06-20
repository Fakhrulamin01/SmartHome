/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/DailyUsageServlet")
public class DailyUsageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EnergyUsageDAO energyUsageDAO;

    public void init() {
        String jdbcURL = getServletContext().getInitParameter("jdbcURL");
        String jdbcUsername = getServletContext().getInitParameter("jdbcUsername");
        String jdbcPassword = getServletContext().getInitParameter("jdbcPassword");

        energyUsageDAO = new EnergyUsageDAO(jdbcURL, jdbcUsername, jdbcPassword);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        List<Double> dailyUsage = energyUsageDAO.getDailyUsage();
        List<String> dates = energyUsageDAO.getDailyDates(); // Fetch dates from DAO

        JSONArray valuesArray = new JSONArray(dailyUsage);
        JSONArray datesArray = new JSONArray(dates); // Convert dates list to JSON array
        JSONObject jsonResponse = new JSONObject();
        jsonResponse.put("values", valuesArray);
        jsonResponse.put("dates", datesArray); // Include dates in response

        out.print(jsonResponse.toString());
    }
}
