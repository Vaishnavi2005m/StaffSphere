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
import com.staffsphere.service.FacultyService;
import com.staffsphere.service.FacultyServiceImpl;

@WebServlet("/AddFacultyServlet")
public class AddFacultyServlet extends HttpServlet {

    private FacultyService service = new FacultyServiceImpl();

    // Show the Add Faculty form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("addFaculty.jsp").forward(request, response);
    }

    // Handle form submission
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
            service.add(f);

            response.sendRedirect("ViewAllServlet");

        } catch (InvalidSalaryException | InvalidContactException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("addFaculty.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid numeric value entered. Please check ID and Salary.");
            request.getRequestDispatcher("addFaculty.jsp").forward(request, response);
        }
    }
}
