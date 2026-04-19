package com.staffsphere.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.staffsphere.entity.Faculty;
import com.staffsphere.exception.InvalidContactException;
import com.staffsphere.exception.InvalidSalaryException;
import com.staffsphere.exception.StaffNotFoundException;
import com.staffsphere.service.FacultyService;
import com.staffsphere.service.FacultyServiceImpl;

@WebServlet("/UpdateFacultyServlet")
public class UpdateFacultyServlet extends HttpServlet {

    private FacultyService service = new FacultyServiceImpl();

    // Load existing data into update form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("staffId").trim());
            Faculty f = service.find(id);
            if (f == null) {
                throw new StaffNotFoundException("No staff found with ID: " + id);
            }
            request.setAttribute("faculty", f);
            request.getRequestDispatcher("updateFaculty.jsp").forward(request, response);

        } catch (StaffNotFoundException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid Staff ID format.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    // Process update form submission
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id         = Integer.parseInt(request.getParameter("staffId").trim());
            String name    = request.getParameter("staffName").trim();
            String dept    = request.getParameter("department").trim();
            String desig   = request.getParameter("designation").trim();
            double salary  = Double.parseDouble(request.getParameter("salary").trim());
            String contact = request.getParameter("contactNo").trim();

            // Validations
            if (salary <= 0) {
                throw new InvalidSalaryException("Salary must be greater than zero.");
            }
            if (!contact.matches("\\d{10}")) {
                throw new InvalidContactException("Contact number must be exactly 10 digits.");
            }

            Faculty f = new Faculty(id, name, dept, desig, salary, contact);
            service.updateFaculty(f);

            response.sendRedirect("ViewAllServlet");

        } catch (InvalidSalaryException | InvalidContactException e) {
            request.setAttribute("error", e.getMessage());
            // Reload faculty for the form
            try {
                int id = Integer.parseInt(request.getParameter("staffId").trim());
                request.setAttribute("faculty", service.find(id));
            } catch (Exception ignored) {}
            request.getRequestDispatcher("updateFaculty.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid numeric value. Please check Salary.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
