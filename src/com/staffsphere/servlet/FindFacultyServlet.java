package com.staffsphere.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.staffsphere.entity.Faculty;
import com.staffsphere.exception.StaffNotFoundException;
import com.staffsphere.service.FacultyService;
import com.staffsphere.service.FacultyServiceImpl;

@WebServlet("/FindFacultyServlet")
public class FindFacultyServlet extends HttpServlet {

    private FacultyService service = new FacultyServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idParam = request.getParameter("staffId");
            if (idParam == null || idParam.trim().isEmpty()) {
                request.getRequestDispatcher("viewAll.jsp").forward(request, response);
                return;
            }
            int id = Integer.parseInt(idParam.trim());
            Faculty f = service.find(id);
            if (f == null) {
                throw new StaffNotFoundException("No staff found with ID: " + id);
            }
            request.setAttribute("faculty", f);
            request.getRequestDispatcher("viewOne.jsp").forward(request, response);

        } catch (StaffNotFoundException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid Staff ID format.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
