package servlet;
import dao.TugasDAO;
import model.Tugas;
import model.user;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/TugasServlet")
public class TugasServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        user u = (user) session.getAttribute("user");

        String action = request.getParameter("action");

        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Tugas t = new Tugas();
            t.setId(id);
            t.setJudul(request.getParameter("judul"));
            t.setDeskripsi(request.getParameter("deskripsi"));
            t.setMatkul(request.getParameter("matkul"));
            t.setDeadline(request.getParameter("deadline"));
            t.setPrioritas(request.getParameter("prioritas"));
            new TugasDAO().updateTugas(t);
            response.sendRedirect("dashboard.jsp");
            return;
        }

     // Tambah tugas (default)
        if (u == null) { 
            System.out.println("USER NULL - redirect ke login");
            response.sendRedirect("login.jsp"); 
            return; 
        }
        
        Tugas t = new Tugas();
        t.setJudul(request.getParameter("judul"));
        t.setDeskripsi(request.getParameter("deskripsi"));
        t.setMatkul(request.getParameter("matkul"));
        t.setDeadline(request.getParameter("deadline"));
        t.setPrioritas(request.getParameter("prioritas"));
        t.setStatus("belum_selesai");
        t.setUserId(u.getId());
        
        new TugasDAO().tambahTugas(t);
        
        response.sendRedirect("dashboard.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        user u = (user) session.getAttribute("user");
        if (u == null) { response.sendRedirect("login.jsp"); return; }

        String action = request.getParameter("action");
        String idParam = request.getParameter("id");

        // Kalau tidak ada action atau id, langsung balik ke dashboard
        if (action == null || idParam == null) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        int id = Integer.parseInt(idParam);
        TugasDAO dao = new TugasDAO();

        if ("selesai".equals(action)) {
            dao.tandaiSelesai(id);

        } else if ("hapus".equals(action)) {
            Tugas t = dao.getTugasById(id);
            if (t != null && "selesai".equals(t.getStatus())) {
                dao.hapusTugas(id);
            }
        }

        response.sendRedirect("dashboard.jsp");
    }
}