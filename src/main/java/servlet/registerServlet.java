package servlet;

import dao.userDAO;
import model.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/registerServlet")
public class registerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String nama = request.getParameter("nama");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        user u = new user();

        u.setNama(nama);
        u.setUsername(username);
        u.setPassword(password);

        userDAO dao = new userDAO();

        if (dao.register(u)) {

            response.sendRedirect("login.jsp");

        } else {

        	request.setAttribute(
        		    "error",
        		    "Username sudah digunakan");

        		request.getRequestDispatcher("register.jsp")
        		       .forward(request, response);
        }
    }
}