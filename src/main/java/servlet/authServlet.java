package servlet;

import dao.userDAO;
import model.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

// menentukan URL
@WebServlet("/authServlet")
public class authServlet extends HttpServlet {
	
	private static final long serialVersionUID = 1L;

	// method do post dijalankan ketika user menekan tombol login
	@Override
	protected void doPost(HttpServletRequest request,
	                      HttpServletResponse response)
	        throws ServletException, IOException {

	
	    System.out.println("AUTH SERVLET DIPANGGIL");

	    String username =
	            request.getParameter("username");

	    String password =
	            request.getParameter("password");

	    userDAO dao = new userDAO();
	    user u = dao.login(username, password);

	    if (u != null) {
	    	

	        HttpSession session = request.getSession();
	        session.setAttribute("user", u);
	        session.setAttribute("nama", u.getNama());
	        session.setAttribute("userId", u.getId());
	        
	        response.sendRedirect("TugasServlet");
	    } else {

	        request.setAttribute(
	                "error",
	                "Username atau Password salah");

	        request.getRequestDispatcher("login.jsp")
	                .forward(request, response);
	    }
	}
}