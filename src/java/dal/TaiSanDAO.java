/*
SELECT * FROM VaiTro;
SELECT * FROM NguoiDung;
SELECT * FROM PhongHoc;
SELECT * FROM TaiSan;
*/

package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.LoaiTaiSan;
import model.TaiSan;

public class TaiSanDAO extends DBContext {

    public List<TaiSan> getAll() {
        List<TaiSan> list = new ArrayList<>();
        String sql = "SELECT t.*, lt.ten_loai, tt.ten_trang_thai, " +
                "STUFF((SELECT ', ' + ph.ten_phong FROM Phong_TaiSan pts JOIN PhongHoc ph ON pts.phong_id = ph.id WHERE pts.tai_san_id = t.id FOR XML PATH('')), 1, 2, '') AS ten_phong " +
                "FROM TaiSan t " +
                "JOIN LoaiTaiSan lt ON t.loai_tai_san_id = lt.id " +
                "JOIN TrangThaiTaiSan tt ON t.trang_thai_id = tt.id " +
                "WHERE t.da_xoa = 0";
        try (PreparedStatement st = connection.prepareStatement(sql);
                ResultSet rs = st.executeQuery()) {
            while (rs.next()) {
                TaiSan ts = new TaiSan();
                ts.setId(rs.getInt("id"));
                ts.setMaTaiSan(rs.getString("ma_tai_san"));
                ts.setTenTaiSan(rs.getString("ten_tai_san"));
                ts.setLoaiTaiSanId(rs.getInt("loai_tai_san_id"));
                ts.setTenLoaiTaiSan(rs.getString("ten_loai"));
                ts.setHangSanXuat(rs.getString("hang_san_xuat"));
                ts.setNamMua(rs.getInt("nam_mua"));
                ts.setTrangThaiId(rs.getInt("trang_thai_id"));
                ts.setTenTrangThai(rs.getString("ten_trang_thai"));
                ts.setMoTa(rs.getString("mo_ta"));
                ts.setDaXoa(rs.getBoolean("da_xoa"));
                ts.setNgayTao(rs.getTimestamp("ngay_tao"));
                
                String tenPhong = rs.getString("ten_phong");
                ts.setTenPhong((tenPhong == null || tenPhong.trim().isEmpty()) ? "Trong kho" : tenPhong);
                
                list.add(ts);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public List<TaiSan> getUnassignedAssets() {
        List<TaiSan> list = new ArrayList<>();
        String sql = "SELECT t.*, lt.ten_loai, tt.ten_trang_thai " +
                "FROM TaiSan t " +
                "JOIN LoaiTaiSan lt ON t.loai_tai_san_id = lt.id " +
                "JOIN TrangThaiTaiSan tt ON t.trang_thai_id = tt.id " +
                "WHERE t.da_xoa = 0 AND t.trang_thai_id = 1 AND t.id NOT IN (SELECT tai_san_id FROM Phong_TaiSan)";
        try (PreparedStatement st = connection.prepareStatement(sql);
                ResultSet rs = st.executeQuery()) {
            while (rs.next()) {
                TaiSan ts = new TaiSan();
                ts.setId(rs.getInt("id"));
                ts.setMaTaiSan(rs.getString("ma_tai_san"));
                ts.setTenTaiSan(rs.getString("ten_tai_san"));
                ts.setLoaiTaiSanId(rs.getInt("loai_tai_san_id"));
                ts.setTenLoaiTaiSan(rs.getString("ten_loai"));
                ts.setHangSanXuat(rs.getString("hang_san_xuat"));
                ts.setNamMua(rs.getInt("nam_mua"));
                ts.setTrangThaiId(rs.getInt("trang_thai_id"));
                ts.setTenTrangThai(rs.getString("ten_trang_thai"));
                ts.setMoTa(rs.getString("mo_ta"));
                ts.setDaXoa(rs.getBoolean("da_xoa"));
                ts.setNgayTao(rs.getTimestamp("ngay_tao"));
                list.add(ts);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public TaiSan getById(int id) {
        String sql = "SELECT t.*, lt.ten_loai, tt.ten_trang_thai " +
                "FROM TaiSan t " +
                "JOIN LoaiTaiSan lt ON t.loai_tai_san_id = lt.id " +
                "JOIN TrangThaiTaiSan tt ON t.trang_thai_id = tt.id " +
                "WHERE t.id = ? AND t.da_xoa = 0";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    TaiSan ts = new TaiSan();
                    ts.setId(rs.getInt("id"));
                    ts.setMaTaiSan(rs.getString("ma_tai_san"));
                    ts.setTenTaiSan(rs.getString("ten_tai_san"));
                    ts.setLoaiTaiSanId(rs.getInt("loai_tai_san_id"));
                    ts.setTenLoaiTaiSan(rs.getString("ten_loai"));
                    ts.setHangSanXuat(rs.getString("hang_san_xuat"));
                    ts.setNamMua(rs.getInt("nam_mua"));
                    ts.setTrangThaiId(rs.getInt("trang_thai_id"));
                    ts.setTenTrangThai(rs.getString("ten_trang_thai"));
                    ts.setMoTa(rs.getString("mo_ta"));
                    ts.setDaXoa(rs.getBoolean("da_xoa"));
                    ts.setNgayTao(rs.getTimestamp("ngay_tao"));
                    return ts;
                }
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public void insert(TaiSan ts) {
        String sql = "INSERT INTO TaiSan(ma_tai_san, ten_tai_san, loai_tai_san_id, hang_san_xuat, nam_mua, trang_thai_id, mo_ta) VALUES(?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, ts.getMaTaiSan());
            st.setString(2, ts.getTenTaiSan());
            st.setInt(3, ts.getLoaiTaiSanId());
            st.setString(4, ts.getHangSanXuat());
            st.setInt(5, ts.getNamMua());
            st.setInt(6, ts.getTrangThaiId());
            st.setString(7, ts.getMoTa());
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void update(TaiSan ts) {
        String sql = "UPDATE TaiSan SET ma_tai_san=?, ten_tai_san=?, loai_tai_san_id=?, hang_san_xuat=?, nam_mua=?, trang_thai_id=?, mo_ta=? WHERE id=?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, ts.getMaTaiSan());
            st.setString(2, ts.getTenTaiSan());
            st.setInt(3, ts.getLoaiTaiSanId());
            st.setString(4, ts.getHangSanXuat());
            st.setInt(5, ts.getNamMua());
            st.setInt(6, ts.getTrangThaiId());
            st.setString(7, ts.getMoTa());
            st.setInt(8, ts.getId());
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void delete(int id) {
        String sql = "UPDATE TaiSan SET da_xoa = 1 WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    /**
     * Tìm kiếm tài sản theo tên và/hoặc loại tài sản.
     * @param keyword  từ khoá tên tài sản (null / rỗng = bỏ qua)
     * @param loaiId   id loại tài sản (0 = bỏ qua)
     */
    public List<TaiSan> searchByName(String keyword, int loaiId) {
        List<TaiSan> list = new ArrayList<>();

        boolean hasKeyword = (keyword != null && !keyword.trim().isEmpty());
        boolean hasLoai    = (loaiId > 0);

        StringBuilder sql = new StringBuilder(
                "SELECT t.*, lt.ten_loai, tt.ten_trang_thai, "
                + "STUFF((SELECT ', ' + ph.ten_phong FROM Phong_TaiSan pts JOIN PhongHoc ph ON pts.phong_id = ph.id WHERE pts.tai_san_id = t.id FOR XML PATH('')), 1, 2, '') AS ten_phong "
                + "FROM TaiSan t "
                + "JOIN LoaiTaiSan lt ON t.loai_tai_san_id = lt.id "
                + "JOIN TrangThaiTaiSan tt ON t.trang_thai_id = tt.id "
                + "WHERE t.da_xoa = 0");

        if (hasKeyword) sql.append(" AND t.ten_tai_san LIKE ?");
        if (hasLoai)    sql.append(" AND t.loai_tai_san_id = ?");

        try (PreparedStatement st = connection.prepareStatement(sql.toString())) {
            int idx = 1;
            if (hasKeyword) st.setString(idx++, "%" + keyword.trim() + "%");
            if (hasLoai)    st.setInt(idx++, loaiId);

            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    TaiSan ts = new TaiSan();
                    ts.setId(rs.getInt("id"));
                    ts.setMaTaiSan(rs.getString("ma_tai_san"));
                    ts.setTenTaiSan(rs.getString("ten_tai_san"));
                    ts.setLoaiTaiSanId(rs.getInt("loai_tai_san_id"));
                    ts.setTenLoaiTaiSan(rs.getString("ten_loai"));
                    ts.setHangSanXuat(rs.getString("hang_san_xuat"));
                    ts.setNamMua(rs.getInt("nam_mua"));
                    ts.setTrangThaiId(rs.getInt("trang_thai_id"));
                    ts.setTenTrangThai(rs.getString("ten_trang_thai"));
                    ts.setMoTa(rs.getString("mo_ta"));
                    ts.setDaXoa(rs.getBoolean("da_xoa"));
                    ts.setNgayTao(rs.getTimestamp("ngay_tao"));
                    
                    String tenPhong = rs.getString("ten_phong");
                    ts.setTenPhong((tenPhong == null || tenPhong.trim().isEmpty()) ? "Trong kho" : tenPhong);
                    
                    list.add(ts);
                }
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    /** Lấy tất cả loại tài sản để hiển thị dropdown lọc. */
    public List<LoaiTaiSan> getAllLoaiTaiSan() {
        List<LoaiTaiSan> list = new ArrayList<>();
        String sql = "SELECT id, ten_loai FROM LoaiTaiSan ORDER BY id";
        try (PreparedStatement st = connection.prepareStatement(sql);
                ResultSet rs = st.executeQuery()) {
            while (rs.next()) {
                list.add(new LoaiTaiSan(rs.getInt("id"), rs.getString("ten_loai")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    /** Đếm tổng số tài sản chưa bị xoá. */
    public int getTotalAssets() {
        String sql = "SELECT COUNT(*) FROM TaiSan WHERE da_xoa = 0";
        try (PreparedStatement st = connection.prepareStatement(sql);
                ResultSet rs = st.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.out.println(e);
        }
        return 0;
    }

    /** Đếm số tài sản theo mã trạng thái (VD: 3 = HỎNG, 4 = BẢO TRÌ). */
    public int countAssetsByStatus(int statusId) {
        String sql = "SELECT COUNT(*) FROM TaiSan WHERE da_xoa = 0 AND trang_thai_id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, statusId);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return 0;
    }
}
