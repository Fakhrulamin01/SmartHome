/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import com.Au.Automation;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.logging.Logger;

@WebServlet("/AutomationServlet")
public class AutomationServlet extends HttpServlet {
    private AutomationDAO automationDAO;
    private static final Logger logger = Logger.getLogger(AutomationServlet.class.getName());

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        String jdbcURL = config.getServletContext().getInitParameter("jdbcURL");
        String jdbcUsername = config.getServletContext().getInitParameter("jdbcUsername");
        String jdbcPassword = config.getServletContext().getInitParameter("jdbcPassword");

        logger.info("JDBC URL: " + jdbcURL);
        logger.info("JDBC Username: " + jdbcUsername);

        if (jdbcURL == null || jdbcURL.isEmpty()) {
            throw new ServletException("Database URL is not configured");
        }
        if (jdbcUsername == null || jdbcUsername.isEmpty()) {
            throw new ServletException("Database Username is not configured");
        }
        if (jdbcPassword == null || jdbcPassword.isEmpty()) {
            throw new ServletException("Database Password is not configured");
        }

        automationDAO = new AutomationDAO(jdbcURL, jdbcUsername, jdbcPassword);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String automationName = request.getParameter("automation-name");
        String trigger = request.getParameter("trigger");
        String device = request.getParameter("device");
        String action = request.getParameter("action");
        String date = request.getParameter("date");
        String interval = request.getParameter("interval");
        String time = request.getParameter("time");

        Automation automation = new Automation();
        automation.setAutomationName(automationName);
        automation.setTrigger(trigger);
        automation.setDevice(device);
        automation.setAction(action);
        automation.setDate(date);
        automation.setInterval(interval);
        automation.setTime(time);

        try {
            automationDAO.saveAutomation(automation);
            logger.info("Automation saved: " + automationName);
        } catch (Exception e) {
            logger.severe("Error saving automation: " + e.getMessage());
            throw new ServletException(e);
        }

        response.sendRedirect("AutomationServlet");
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<Automation> automations = automationDAO.getAllAutomations();
            request.setAttribute("automations", automations);
            request.getRequestDispatcher("automation.jsp").forward(request, response);
            logger.info("Automations listed: " + automations.size());

        } catch (SQLException e) {
            logger.severe("Error retrieving automations: " + e.getMessage());
            throw new ServletException(e);
        }
    }
}
