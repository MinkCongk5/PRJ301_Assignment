package model;

import java.sql.Timestamp;

public class YeuCauSuaChua {
    private int id;
    private int taiSanId;
    private String tenTaiSan;
    private String maTaiSan;
    private int adminTaoId;
    private String tenAdminTao;
    private int staffNhanId;
    private String tenStaffNhan;
    private String moTaLoi;
    private int trangThai;
    private Timestamp ngayTao;
    private Timestamp ngayCapNhat;
    private int vaiTroNhan; // Quyền của người đang nhận phiếu (1: Admin, 2: Staff)

    public YeuCauSuaChua() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getTaiSanId() {
        return taiSanId;
    }

    public void setTaiSanId(int taiSanId) {
        this.taiSanId = taiSanId;
    }

    public String getTenTaiSan() {
        return tenTaiSan;
    }

    public void setTenTaiSan(String tenTaiSan) {
        this.tenTaiSan = tenTaiSan;
    }

    public String getMaTaiSan() {
        return maTaiSan;
    }

    public void setMaTaiSan(String maTaiSan) {
        this.maTaiSan = maTaiSan;
    }

    public int getAdminTaoId() {
        return adminTaoId;
    }

    public void setAdminTaoId(int adminTaoId) {
        this.adminTaoId = adminTaoId;
    }

    public String getTenAdminTao() {
        return tenAdminTao;
    }

    public void setTenAdminTao(String tenAdminTao) {
        this.tenAdminTao = tenAdminTao;
    }

    public int getStaffNhanId() {
        return staffNhanId;
    }

    public void setStaffNhanId(int staffNhanId) {
        this.staffNhanId = staffNhanId;
    }

    public String getTenStaffNhan() {
        return tenStaffNhan;
    }

    public void setTenStaffNhan(String tenStaffNhan) {
        this.tenStaffNhan = tenStaffNhan;
    }

    public String getMoTaLoi() {
        return moTaLoi;
    }

    public void setMoTaLoi(String moTaLoi) {
        this.moTaLoi = moTaLoi;
    }

    public int getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(int trangThai) {
        this.trangThai = trangThai;
    }

    public Timestamp getNgayTao() {
        return ngayTao;
    }

    public void setNgayTao(Timestamp ngayTao) {
        this.ngayTao = ngayTao;
    }

    public Timestamp getNgayCapNhat() {
        return ngayCapNhat;
    }

    public void setNgayCapNhat(Timestamp ngayCapNhat) {
        this.ngayCapNhat = ngayCapNhat;
    }

    public int getVaiTroNhan() {
        return vaiTroNhan;
    }

    public void setVaiTroNhan(int vaiTroNhan) {
        this.vaiTroNhan = vaiTroNhan;
    }
}
