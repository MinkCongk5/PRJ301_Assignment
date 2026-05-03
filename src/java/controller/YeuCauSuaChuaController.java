package controller;

import dal.NguoiDungDAO;
import dal.PhongTaiSanDAO;
import dal.TaiSanDAO;
import dal.YeuCauSuaChuaDAO;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.NguoiDung;
import model.TaiSan;
import model.YeuCauSuaChua;

public class YeuCauSuaChuaController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung acc = (NguoiDung) session.getAttribute("account");

        // MỞ QUYỀN: Cho phép tất cả người dùng từ vai trò 1 đến 4 (đã đăng nhập) đều có
        // thể vào xem
        if (acc == null || acc.getVaiTroId() < 1 || acc.getVaiTroId() > 4) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getParameter("action");
        if (action == null)
            action = "list";

        YeuCauSuaChuaDAO dao = new YeuCauSuaChuaDAO();
        try {
            if ("list".equals(action)) {
                // Phân quyền xem danh sách
                int filterAdminId = 0; 
                int filterStaffId = 0;

                if (acc.getVaiTroId() == 3) {
                    filterAdminId = acc.getId(); // Giáo viên chỉ thấy phiếu mình tạo
                } else if (acc.getVaiTroId() == 2) {
                    filterStaffId = acc.getId(); // Nhân viên chỉ thấy phiếu được gán
                }
                // Admin (1) giữ nguyên filter = 0 để thấy tất cả

                List<YeuCauSuaChua> list = dao.getDanhSach(filterAdminId, filterStaffId);
                
                // Admin cần danh sách Staff để phân công (Reassign)
                if (acc.getVaiTroId() == 1) {
                    NguoiDungDAO uDao = new NguoiDungDAO();
                    request.setAttribute("staffList", uDao.getStaffs());
                }
                
                request.setAttribute("listYeuCau", list);
                request.getRequestDispatcher("yeucausuachua_list.jsp").forward(request, response);

            } else if ("xac_nhan".equals(action)) {
                if (acc.getVaiTroId() != 2)
                    return; // Chỉ Staff thao tác
                int id = Integer.parseInt(request.getParameter("id"));
                dao.updateStatus(id, 1); // 1: Staff đã nhận, đang bảo trì

                // Cập nhật trạng thái máy sang 'Bảo trì' (ID=4)
                YeuCauSuaChua yc = dao.getById(id);
                if (yc != null) {
                    TaiSanDAO tsDao = new TaiSanDAO();
                    try {
                        TaiSan ts = tsDao.getById(yc.getTaiSanId());
                        if (ts != null) {
                            ts.setTrangThaiId(4); // ID 4: Bảo trì
                            tsDao.update(ts);
                        }
                    } finally {
                        tsDao.close();
                    }
                }
                response.sendRedirect("sua-chua");

            } else if ("hoan_thanh".equals(action)) {
                if (acc.getVaiTroId() != 2)
                    return; // Chỉ Staff thao tác
                int id = Integer.parseInt(request.getParameter("id"));
                dao.updateStatus(id, 2); // 2: Fix xong, chờ nghiệm thu
                response.sendRedirect("sua-chua");

            } else if ("duyet".equals(action)) {
                if (acc.getVaiTroId() != 1)
                    return; // Admin duyệt
                int id = Integer.parseInt(request.getParameter("id"));
                dao.updateStatus(id, 3); // 3: Hoàn tất quá trình

                // Khôi phục máy móc về trạng thái tốt dựa trên vị trí hiện tại
                YeuCauSuaChua yc = dao.getById(id);
                if (yc != null) {
                    TaiSanDAO tsDao = new TaiSanDAO();
                    PhongTaiSanDAO ptsDao = new PhongTaiSanDAO();
                    try {
                        TaiSan ts = tsDao.getById(yc.getTaiSanId());
                        if (ts != null) {
                            // Nếu đang được gán phòng thì về 2 (Đang sử dụng), nếu không thì về 1 (Sẵn
                            // sàng)
                            int finalStatus = ptsDao.isAssetAssigned(ts.getId()) ? 2 : 1;
                            ts.setTrangThaiId(finalStatus);
                            tsDao.update(ts);
                        }
                    } finally {
                        tsDao.close();
                        ptsDao.close();
                    }
                }
                response.sendRedirect("sua-chua");
            } else if ("delete".equals(action)) {
                if (acc.getVaiTroId() != 1)
                    return; // Chỉ Admin mới có quyền xóa yêu cầu
                int id = Integer.parseInt(request.getParameter("id"));
                dao.delete(id);
                response.sendRedirect("sua-chua");
            }
        } catch (Exception e) {
            System.out.println(e);
        } finally {
            dao.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        NguoiDung acc = (NguoiDung) session.getAttribute("account");

        if (acc == null || (acc.getVaiTroId() != 1 && acc.getVaiTroId() != 3)) { 
            response.sendRedirect("taisan");
            return;
        }

        String action = request.getParameter("action");
        if ("create".equals(action)) {
            int taiSanId = Integer.parseInt(request.getParameter("taiSanId"));
            int staffNhanId = 0;

            // Nếu là Admin, lấy từ form. Nếu là Giáo viên, gán cho Admin placeholder.
            if (acc.getVaiTroId() == 1) {
                String staffParam = request.getParameter("staffNhanId");
                if (staffParam != null && !staffParam.isEmpty()) {
                    staffNhanId = Integer.parseInt(staffParam);
                }
            } else if (acc.getVaiTroId() == 3) {
                NguoiDungDAO uDao = new NguoiDungDAO();
                List<NguoiDung> admins = uDao.getAdmins();
                if (!admins.isEmpty()) {
                    staffNhanId = admins.get(0).getId();
                }
            }

            if (staffNhanId > 0) {
                YeuCauSuaChua yc = new YeuCauSuaChua();
                yc.setTaiSanId(taiSanId);
                yc.setAdminTaoId(acc.getId());
                yc.setStaffNhanId(staffNhanId);
                yc.setMoTaLoi(request.getParameter("moTaLoi"));

                YeuCauSuaChuaDAO dao = new YeuCauSuaChuaDAO();
                TaiSanDAO tsDao = new TaiSanDAO();
                try {
                    dao.insert(yc);
                    
                    TaiSan ts = tsDao.getById(taiSanId);
                    if (ts != null) {
                        ts.setTrangThaiId(3); // 3: Hỏng
                        tsDao.update(ts);
                    }
                } finally {
                    dao.close();
                    tsDao.close();
                }
            }
        } else if ("reassign".equals(action)) {
            if (acc.getVaiTroId() == 1) { 
                int id = Integer.parseInt(request.getParameter("id"));
                int newStaffId = Integer.parseInt(request.getParameter("newStaffId"));
                YeuCauSuaChuaDAO dao = new YeuCauSuaChuaDAO();
                try {
                    dao.updateStaff(id, newStaffId);
                } finally {
                    dao.close();
                }
            }
        }
        response.sendRedirect("sua-chua");
    }
}
