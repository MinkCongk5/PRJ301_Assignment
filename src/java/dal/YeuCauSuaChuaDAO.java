package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.YeuCauSuaChua;

public class YeuCauSuaChuaDAO extends DBContext {

    public void insert(YeuCauSuaChua yc) {
        String sql = "INSERT INTO YeuCauSuaChua(tai_san_id, admin_tao_id, staff_nhan_id, mo_ta_loi, trang_thai, ngay_tao, ngay_cap_nhat) "
                +
                "VALUES(?, ?, ?, ?, 0, GETDATE(), GETDATE())";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, yc.getTaiSanId());
            st.setInt(2, yc.getAdminTaoId());
            st.setInt(3, yc.getStaffNhanId());
            st.setString(4, yc.getMoTaLoi());
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void updateStatus(int id, int newStatus) {
        String sql = "UPDATE YeuCauSuaChua SET trang_thai = ?, ngay_cap_nhat = GETDATE() WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, newStatus);
            st.setInt(2, id);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void updateStaff(int id, int newStaffId) {
        String sql = "UPDATE YeuCauSuaChua SET staff_nhan_id = ?, ngay_cap_nhat = GETDATE() WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, newStaffId);
            st.setInt(2, id);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void delete(int id) {
        String sqlDelete = "DELETE FROM YeuCauSuaChua WHERE id = ?";
        String sqlReseed = "DECLARE @max int; SELECT @max = ISNULL(MAX(id), 0) FROM YeuCauSuaChua; "
                         + "DBCC CHECKIDENT ('YeuCauSuaChua', RESEED, @max);";
        try (PreparedStatement stDel = connection.prepareStatement(sqlDelete)) {
            stDel.setInt(1, id);
            stDel.executeUpdate();
            
            // Tự động đặt lại seed Identity về MAX(id) hiện có
            // Giúp các yêu cầu tạo sau có ID nối tiếp danh sách hiện tại
            try (PreparedStatement stReseed = connection.prepareStatement(sqlReseed)) {
                stReseed.execute();
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public YeuCauSuaChua getById(int id) {
        String sql = "SELECT y.* FROM YeuCauSuaChua y WHERE y.id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    YeuCauSuaChua yc = new YeuCauSuaChua();
                    yc.setId(rs.getInt("id"));
                    yc.setTaiSanId(rs.getInt("tai_san_id"));
                    yc.setAdminTaoId(rs.getInt("admin_tao_id"));
                    yc.setStaffNhanId(rs.getInt("staff_nhan_id"));
                    yc.setTrangThai(rs.getInt("trang_thai"));
                    return yc;
                }
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public List<YeuCauSuaChua> getDanhSach(int adminId, int staffId) {
        List<YeuCauSuaChua> list = new ArrayList<>();
        String sql = "SELECT y.*, t.ten_tai_san, t.ma_tai_san, a.ho_ten as ten_admin, s.ho_ten as ten_staff, s.vai_tro_id as vai_tro_nhan " +
                "FROM YeuCauSuaChua y " +
                "JOIN TaiSan t ON y.tai_san_id = t.id " +
                "JOIN NguoiDung a ON y.admin_tao_id = a.id " +
                "LEFT JOIN NguoiDung s ON y.staff_nhan_id = s.id " +
                "WHERE 1=1 ";
        if (adminId > 0)
            sql += " AND y.admin_tao_id = ? ";
        if (staffId > 0)
            sql += " AND y.staff_nhan_id = ? ";
        sql += " ORDER BY y.ngay_cap_nhat DESC";

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            int paramIndex = 1;
            if (adminId > 0)
                st.setInt(paramIndex++, adminId);
            if (staffId > 0)
                st.setInt(paramIndex++, staffId);

            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    YeuCauSuaChua yc = new YeuCauSuaChua();
                    yc.setId(rs.getInt("id"));
                    yc.setTaiSanId(rs.getInt("tai_san_id"));
                    yc.setTenTaiSan(rs.getString("ten_tai_san"));
                    yc.setMaTaiSan(rs.getString("ma_tai_san"));
                    yc.setAdminTaoId(rs.getInt("admin_tao_id"));
                    yc.setTenAdminTao(rs.getString("ten_admin"));
                    yc.setStaffNhanId(rs.getInt("staff_nhan_id"));
                    yc.setTenStaffNhan(rs.getString("ten_staff"));
                    yc.setVaiTroNhan(rs.getInt("vai_tro_nhan"));
                    yc.setMoTaLoi(rs.getString("mo_ta_loi"));
                    yc.setTrangThai(rs.getInt("trang_thai"));
                    yc.setNgayTao(rs.getTimestamp("ngay_tao"));
                    yc.setNgayCapNhat(rs.getTimestamp("ngay_cap_nhat"));
                    list.add(yc);
                }
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public int countPending(int adminId, int staffId, int status) {
        String sql = "SELECT COUNT(*) FROM YeuCauSuaChua WHERE trang_thai = ?";
        if (adminId > 0) {
            sql += " AND admin_tao_id = ?";
        }
        if (staffId > 0) {
            sql += " AND staff_nhan_id = ?";
        }

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            int idx = 1;
            st.setInt(idx++, status);
            if (adminId > 0) {
                st.setInt(idx++, adminId);
            }
            if (staffId > 0) {
                st.setInt(idx++, staffId);
            }

            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return 0;
    }
}
