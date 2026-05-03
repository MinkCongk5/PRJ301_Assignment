package controller;

import dal.PhongHocDAO;
import dal.TaiSanDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class HomeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("account") == null) {
            response.sendRedirect("login");
        } else {
            // Lấy dữ liệu thực từ database
            TaiSanDAO tsDao = new TaiSanDAO();
            PhongHocDAO phDao = new PhongHocDAO();

            int totalAssets = tsDao.getTotalAssets();
            int totalRooms = phDao.getTotalRooms();
            int brokenCount = tsDao.countAssetsByStatus(3);       // HỎNG
            int maintenanceCount = tsDao.countAssetsByStatus(4);   // BẢO TRÌ
            int totalMaintenance = brokenCount + maintenanceCount;

            request.setAttribute("totalAssets", totalAssets);
            request.setAttribute("totalRooms", totalRooms);
            request.setAttribute("brokenCount", brokenCount);
            request.setAttribute("maintenanceCount", maintenanceCount);
            request.setAttribute("totalMaintenance", totalMaintenance);

            request.getRequestDispatcher("home.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
