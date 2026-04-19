package com.staffsphere.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.staffsphere.exception.StaffNotFoundException;
import com.staffsphere.service.FacultyService;
import com.staffsphere.service.FacultyServiceImpl;

@WebServlet("/DeleteFacultyServlet")
public class DeleteFacultyServlet extends HttpServlet {

    private FacultyService service = new FacultyServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("staffId").trim());
            if (service.find(id) == null) {
                throw new StaffNotFoundException("No staff found with ID: " + id);
            }
            service.delete(id);
            response.sendRedirect("ViewAllServlet");

        } catch (StaffNotFoundException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid Staff ID format.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
