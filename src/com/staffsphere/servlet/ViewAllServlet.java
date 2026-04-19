package com.staffsphere.servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.staffsphere.entity.Faculty;
import com.staffsphere.service.FacultyService;
import com.staffsphere.service.FacultyServiceImpl;

@WebServlet("/ViewAllServlet")
public class ViewAllServlet extends HttpServlet {

    private FacultyService service = new FacultyServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Faculty> list = service.findAll();
        request.setAttribute("facultyList", list);
        request.getRequestDispatcher("viewAll.jsp").forward(request, response);
    }
}
