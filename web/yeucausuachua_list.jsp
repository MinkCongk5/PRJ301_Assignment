<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@taglib prefix="my" uri="/WEB-INF/tlds/mytags" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <title>Quản Lý Sửa Chữa - ASSET ERP</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/style.css" rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                    rel="stylesheet">
            </head>

            <body>
                <div class="app-container">
                    <%@include file="includes/sidebar.jsp" %>
                        <div class="main-content">
                            <header class="top-bar">
                                <div style="display: flex; align-items: center; gap: 16px;">
                                    <div style="text-align: right;">
                                        <% NguoiDung acc=(NguoiDung) session.getAttribute("account"); %>
                                            <div style="font-weight: 700; color: var(--dark);">
                                                <%= acc !=null ? acc.getHoTen() : "Guest" %>
                                            </div>
                                            <div style="font-size: 0.75rem; color: var(--text-muted);">
                                                <%= acc !=null ? acc.getTenVaiTro() : "Member" %>
                                            </div>
                                    </div>
                                </div>
                            </header>
                            <main class="content-body">
                                <c:choose>
                                    <c:when test="${sessionScope.account.vaiTroId == 4}">
                                        <div class="card" style="padding: 60px; text-align: center;">
                                            <div style="font-size: 4rem; margin-bottom: 20px;">🚫</div>
                                            <h2 style="font-weight: 800; color: #ef4444;">Học sinh không có quyền xem
                                            </h2>
                                            <p style="color: var(--text-muted);">Mục này chỉ dành cho Admin, Staff và
                                                Giảng viên theo dõi.</p>
                                            <div style="margin-top: 24px;">
                                                <a href="home" class="btn btn-outline-primary">Quay lại Trang chủ</a>
                                            </div>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div style="margin-bottom: 24px;">
                                            <h1 style="font-size: 2rem; font-weight: 800; color: var(--dark);">Giao việc
                                                & Sửa chữa thiết bị</h1>
                                            <p style="color: var(--text-muted); margin-top: 4px;">Theo dõi tiến độ khắc
                                                phục sự cố tài sản theo thời gian thực.</p>
                                        </div>

                                        <div class="card">
                                            <div class="table-wrapper">
                                                <table>
                                                    <thead>
                                                        <tr>
                                                            <th>Mã Phiếu</th>
                                                            <th>Tài sản lỗi</th>
                                                            <th>Mô tả sự cố</th>
                                                            <th>Nhân viên KT</th>
                                                            <th style="white-space: nowrap;">Cập nhật cuối</th>
                                                            <th>Trạng thái</th>
                                                            <th style="text-align: right; min-width: 150px;">Hành động
                                                            </th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:choose>
                                                            <c:when test="${not empty requestScope.listYeuCau}">
                                                                <c:forEach var="yc" items="${requestScope.listYeuCau}">
                                                                    <tr>
                                                                        <td><span
                                                                                style="background: #f1f5f9; padding: 4px 8px; border-radius: 6px; font-weight: 700; color: #475569;">#YC${yc.id}</span>
                                                                        </td>
                                                                        <td>
                                                                            <div style="font-weight: 700;">
                                                                                ${yc.tenTaiSan}</div>
                                                                            <div
                                                                                style="font-size: 0.75rem; color: var(--text-muted);">
                                                                                ${yc.maTaiSan}</div>
                                                                        </td>
                                                                        <td>
                                                                            <div
                                                                                style="max-width: 250px; font-size: 0.9rem; overflow: hidden; text-overflow: ellipsis;">
                                                                                ${yc.moTaLoi}</div>
                                                                        </td>
                                                                        <td>
                                                                            <c:choose>
                                                                                <c:when test="${yc.vaiTroNhan == 1}">
                                                                                    <span
                                                                                        style="color: #ef4444; font-weight: 700;">🚩
                                                                                        Chờ Admin phân công</span>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <span
                                                                                        style="font-weight: 600; color: var(--primary);">${yc.tenStaffNhan}</span>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </td>
                                                                        <td>
                                                                            <span
                                                                                style="font-size: 0.85rem; color: #64748b;">
                                                                                <my:formatDate value="${yc.ngayCapNhat}"
                                                                                    pattern="dd/MM/yyyy HH:mm" />
                                                                            </span>
                                                                        </td>
                                                                        <td>
                                                                            <c:choose>
                                                                                <c:when test="${yc.trangThai == 0}">
                                                                                    <span
                                                                                        class="badge bg-warning text-dark">Chờ
                                                                                        xác nhận</span></c:when>
                                                                                <c:when test="${yc.trangThai == 1}">
                                                                                    <span class="badge bg-primary">Đang
                                                                                        bảo trì</span></c:when>
                                                                                <c:when test="${yc.trangThai == 2}">
                                                                                    <span
                                                                                        class="badge bg-info text-dark">Đã
                                                                                        sửa xong</span></c:when>
                                                                                <c:when test="${yc.trangThai == 3}">
                                                                                    <span class="badge bg-success">Hoàn
                                                                                        tất</span></c:when>
                                                                            </c:choose>
                                                                        </td>
                                                                        <td style="text-align: right;">
                                                                            <div
                                                                                style="display: flex; gap: 8px; justify-content: flex-end;">
                                                                                <c:choose>
                                                                                    <c:when
                                                                                        test="${sessionScope.account.vaiTroId == 2}">
                                                                                        <!-- STAFF -->
                                                                                        <c:if
                                                                                            test="${yc.trangThai == 0}">
                                                                                            <button
                                                                                                onclick="window.location.href='sua-chua?action=xac_nhan&id=${yc.id}'"
                                                                                                class="btn btn-primary"
                                                                                                style="padding: 6px 12px; font-size: 0.85rem;">Xác
                                                                                                nhận Sửa Chữa</button>
                                                                                        </c:if>
                                                                                        <c:if
                                                                                            test="${yc.trangThai == 1}">
                                                                                            <button
                                                                                                onclick="window.location.href='sua-chua?action=hoan_thanh&id=${yc.id}'"
                                                                                                class="btn btn-success"
                                                                                                style="padding: 6px 12px; font-size: 0.85rem;">Báo
                                                                                                cáo Xong</button>
                                                                                        </c:if>
                                                                                    </c:when>
                                                                                    <c:when
                                                                                        test="${sessionScope.account.vaiTroId == 1}">
                                                                                        <!-- ADMIN -->
                                                                                        <c:if
                                                                                            test="${yc.trangThai == 2}">
                                                                                            <button
                                                                                                onclick="window.location.href='sua-chua?action=duyet&id=${yc.id}'"
                                                                                                class="btn btn-success"
                                                                                                style="padding: 6px 12px; font-size: 0.85rem;">Duyệt
                                                                                                & Đóng</button>
                                                                                        </c:if>
                                                                                        <button
                                                                                            onclick="if (confirm('Xác nhận xóa yêu cầu này?')) window.location.href = 'sua-chua?action=delete&id=${yc.id}'"
                                                                                            class="btn btn-danger"
                                                                                            style="padding: 6px 12px; font-size: 0.85rem;">Xóa</button>
                                                                                    </c:when>
                                                                                </c:choose>
                                                                            </div>
                                                                            <c:if
                                                                                test="${sessionScope.account.vaiTroId == 3 || sessionScope.account.vaiTroId == 4}">
                                                                                <span
                                                                                    style="color: var(--text-muted); font-size: 0.85rem; font-style: italic;">Chỉ
                                                                                    xem / Không có quyền</span>
                                                                            </c:if>
                                                                            <c:if
                                                                                test="${sessionScope.account.vaiTroId == 2 && yc.trangThai >= 2}">
                                                                                <span
                                                                                    style="color: var(--text-muted); font-size: 0.85rem; font-style: italic;">Đã
                                                                                    xử xong / Chờ duyệt</span>
                                                                            </c:if>
                                                                            <c:if
                                                                                test="${sessionScope.account.vaiTroId == 1 && yc.trangThai != 2 && yc.vaiTroNhan != 1}">
                                                                                <span
                                                                                    style="color: var(--text-muted); font-size: 0.85rem; font-style: italic;">Chỉ
                                                                                    xem</span>
                                                                            </c:if>
                                                                        </td>
                                                                    </tr>
                                                                </c:forEach>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <tr>
                                                                    <td colspan="7"
                                                                        style="text-align: center; padding: 40px; color: var(--text-muted);">
                                                                        Chưa có dữ liệu yêu cầu sửa chữa nào.
                                                                    </td>
                                                                </tr>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </main>
                        </div>
                </div>
            </body>

            </html>