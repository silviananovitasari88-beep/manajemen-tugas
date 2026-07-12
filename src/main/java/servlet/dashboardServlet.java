	package servlet;
	
	import dao.TugasDAO;
	import model.Tugas;

	import jakarta.servlet.ServletException;
	import jakarta.servlet.annotation.WebServlet;
	import jakarta.servlet.http.*;

	import java.io.IOException;
	import java.util.List;

	@WebServlet("/dashboard")
	public class dashboardServlet extends HttpServlet {

	    @Override
	    protected void doGet(HttpServletRequest request,
	                         HttpServletResponse response)
	            throws ServletException, IOException {

	        TugasDAO dao = new TugasDAO();

	        List<Tugas> listTugas = dao.getAllTugas();

	        request.setAttribute("listTugas", listTugas);
	        request.setAttribute("totalTugas", listTugas.size());

	        request.getRequestDispatcher("/dashboard.jsp")
	               .forward(request, response);
	    }
	}
