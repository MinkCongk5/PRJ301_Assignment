<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@taglib prefix="my" uri="/WEB-INF/tlds/mytags" %>
            <%@page import="java.util.ArrayList" %>
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8">
                    <title>Danh Sách Tài Sản - ASSET ERP</title>
                    <!-- Import Bootstrap CDN -->
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet">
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
                                        <div
                                            style="width: 40px; height: 40px; border-radius: 12px; background: var(--primary); display: flex; align-items: center; justify-content: center; color: white; font-weight: 700;">
                                            <%= (acc !=null && acc.getHoTen() !=null) ? acc.getHoTen().substring(0,1)
                                                : "U" %>
                                        </div>
                                    </div>
                                </header>
                                <main class="content-body">
                                    <div
                                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
                                        <div>
                                            <h1 style="font-size: 2rem; font-weight: 800; color: var(--dark);">Kho tài
                                                sản kỹ thuật</h1>
                                            <p style="color: var(--text-muted); margin-top: 4px;">Dữ liệu thiết bị được
                                                cập nhật theo thời gian thực.</p>
                                        </div>
                                        <div style="display: flex; gap: 16px; align-items: center;">
                                            <form action="taisan" method="GET"
                                                style="display: flex; gap: 8px; margin: 0; flex-wrap: nowrap; align-items: center;">
                                                <input type="hidden" name="action" value="list">
                                                <input type="text" id="quickFilter" name="keyword"
                                                    placeholder="Tìm tên tài sản nhanh..."
                                                    value="${requestScope.keyword}"
                                                    style="padding: 10px 16px; border: 1px solid #e2e8f0; border-radius: 8px; font-size: 0.95rem; min-width: 180px; outline: none; transition: border-color 0.2s;"
                                                    onfocus="this.style.borderColor='var(--primary)'"
                                                    onblur="this.style.borderColor='#e2e8f0'" onkeyup="filterTable()">
                                                <%-- Dropdown lọc theo loại tài sản --%>
                                                    <select name="loaiId" id="loaiDropdown"
                                                        style="padding: 10px 16px; border: 1px solid #e2e8f0; border-radius: 8px; font-size: 0.95rem; outline: none; background: white; cursor: pointer; transition: border-color 0.2s; min-width: 150px;"
                                                        onfocus="this.style.borderColor='var(--primary)'"
                                                        onblur="this.style.borderColor='#e2e8f0'">
                                                        <option value="">Tất cả loại</option>
                                                        <c:forEach var="loaiItem" items="${requestScope.loaiList}">
                                                            <option value="${loaiItem.id}">${loaiItem.tenLoai}</option>
                                                        </c:forEach>
                                                    </select>
                                                    <script>
                                                        if ('${requestScope.selectedLoaiId}') {
                                                            document.getElementById('loaiDropdown').value = '${requestScope.selectedLoaiId}';
                                                        }
                                                    </script>
                                                    <button type="submit" class="btn btn-secondary"
                                                        style="padding: 10px 20px; font-weight: 600; white-space: nowrap;">
                                                        Tìm Kiếm
                                                    </button>
                                            </form>
                                            <c:if
                                                test="${not empty sessionScope.account && sessionScope.account.vaiTroId == 1}">
                                                <a href="taisan?action=add" class="btn btn-primary"
                                                    style="padding: 10px 20px; white-space: nowrap;">
                                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                                                        stroke="currentColor" stroke-width="2.5" stroke-linecap="round"
                                                        stroke-linejoin="round" style="margin-right: 6px;">
                                                        <line x1="12" y1="5" x2="12" y2="19"></line>
                                                        <line x1="5" y1="12" x2="19" y2="12"></line>
                                                    </svg>
                                                    Thêm tài sản mới
                                                </a>
                                            </c:if>
                                        </div>
                                    </div>

                                    <style>
                                        .compact-table th,
                                        .compact-table td {
                                            padding: 8px 6px !important;
                                        }

                                        .compact-table th {
                                            font-size: 0.8rem !important;
                                        }

                                        .compact-table td {
                                            font-size: 0.85rem !important;
                                        }

                                        .badge-broken {
                                            background: #fef2f2;
                                            color: #ef4444;
                                        }

                                        .badge-repairing {
                                            background: #fffbeb;
                                            color: #d97706;
                                            border: 1px solid #fde68a;
                                        }
                                    </style>
                                    <div class="card">
                                        <div class="table-wrapper">
                                            <table class="compact-table" style="width: 100%;">
                                                <thead>
                                                    <tr>
                                                        <th style="white-space: nowrap;">Mã Tài Sản</th>
                                                        <th>Tên thiết bị & Mô tả</th>
                                                        <th>Loại tài sản</th>
                                                        <th>Nhãn hiệu</th>
                                                        <th style="max-width: 200px;">Vị trí (Phòng)</th>
                                                        <th>Trạng thái</th>
                                                        <th>Ngày mua</th>
                                                        <c:if
                                                            test="${not empty sessionScope.account && (sessionScope.account.vaiTroId == 1 || sessionScope.account.vaiTroId == 3)}">
                                                            <th style="text-align: center; min-width: 150px;">Hành động
                                                            </th>
                                                        </c:if>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:choose>
                                                        <c:when test="${not empty requestScope.list}">
                                                            <c:forEach var="ts" items="${requestScope.list}">
                                                                <tr>
                                                                    <td style="white-space: nowrap;">
                                                                        <span
                                                                            style="background: #f1f5f9; padding: 4px 8px; border-radius: 6px; font-weight: 700; color: var(--primary);">
                                                                            ${ts.maTaiSan}
                                                                        </span>
                                                                    </td>
                                                                    <td>
                                                                        <div style="font-weight: 700;">
                                                                            ${ts.tenTaiSan}
                                                                        </div>
                                                                        <div
                                                                            style="font-size: 0.75rem; color: var(--text-muted);">
                                                                            ${empty ts.moTa ? 'Chưa có mô tả' : ts.moTa}
                                                                        </div>
                                                                    </td>
                                                                    <td>
                                                                        <span
                                                                            style="color: var(--secondary); font-weight: 500;">
                                                                            ${ts.tenLoaiTaiSan}
                                                                        </span>
                                                                    </td>
                                                                    <td>
                                                                        <strong>${ts.hangSanXuat}</strong>
                                                                    </td>
                                                                    <td style="max-width: 200px;">
                                                                        <div title="${ts.tenPhong}"
                                                                            style="max-width: 180px; font-weight: 600; color: ${ts.tenPhong == 'Trong kho' ? 'var(--text-muted)' : 'var(--dark)'}; font-size: 0.95rem; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">
                                                                            <c:choose>
                                                                                <c:when
                                                                                    test="${ts.tenPhong == 'Trong kho'}">
                                                                                    📦 Trong kho</c:when>
                                                                                <c:otherwise> ${ts.tenPhong}
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </div>
                                                                    </td>
                                                                    <td>
                                                                        <span
                                                                            class="badge ${ts.trangThaiId == 1 ? 'badge-ready' : (ts.trangThaiId == 2 ? 'badge-used' : (ts.trangThaiId == 4 ? 'badge-repairing' : 'badge-broken'))}">
                                                                            <div
                                                                                style="width: 6px; height: 6px; border-radius: 50%; background: currentColor;">
                                                                            </div>
                                                                            ${ts.tenTrangThai}
                                                                        </span>
                                                                    </td>
                                                                    <td>
                                                                        <span
                                                                            style="font-size: 0.85rem; color: #64748b;">
                                                                            <my:formatDate value="${ts.ngayTao}"
                                                                                pattern="dd/MM/yyyy" />
                                                                        </span>
                                                                    </td>
                                                                    <c:if
                                                                        test="${not empty sessionScope.account && (sessionScope.account.vaiTroId == 1 || sessionScope.account.vaiTroId == 3)}">
                                                                        <td style="text-align: right;">
                                                                            <div
                                                                                style="display: flex; gap: 8px; justify-content: flex-end;">
                                                                                <button type="button"
                                                                                    class="btn btn-warning"
                                                                                    style="padding: 6px 12px; font-size: 0.85rem;"
                                                                                    data-bs-toggle="modal"
                                                                                    data-bs-target="#reportModal${ts.id}">
                                                                                    Báo sửa
                                                                                </button>
                                                                                <c:if
                                                                                    test="${sessionScope.account.vaiTroId == 1}">
                                                                                    <a href="taisan?action=edit&id=${ts.id}"
                                                                                        class="btn btn-secondary"
                                                                                        style="padding: 6px 12px; font-size: 0.85rem;">Sửa</a>
                                                                                    <button
                                                                                        onclick="if (confirm('Xác nhận xóa tài sản này?')) window.location.href = 'taisan?action=delete&id=${ts.id}'"
                                                                                        class="btn btn-danger"
                                                                                        style="padding: 6px 12px; font-size: 0.85rem;">Xóa</button>
                                                                                </c:if>
                                                                            </div>

                                                                            <!-- Modal Báo hỏng -->
                                                                            <div class="modal fade"
                                                                                id="reportModal${ts.id}" tabindex="-1"
                                                                                aria-hidden="true"
                                                                                style="text-align: left;">
                                                                                <div class="modal-dialog">
                                                                                    <div class="modal-content">
                                                                                        <form action="sua-chua"
                                                                                            method="post">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="create">
                                                                                            <input type="hidden"
                                                                                                name="taiSanId"
                                                                                                value="${ts.id}">
                                                                                            <div class="modal-header">
                                                                                                <h5 class="modal-title">
                                                                                                    Gửi thông báo sửa
                                                                                                    chữa báo hỏng</h5>
                                                                                                <button type="button"
                                                                                                    class="btn-close"
                                                                                                    data-bs-dismiss="modal"
                                                                                                    aria-label="Close"></button>
                                                                                            </div>
                                                                                            <div class="modal-body">
                                                                                                <div class="mb-3">
                                                                                                    <label
                                                                                                        class="form-label"
                                                                                                        style="font-weight: 600;">Tài
                                                                                                        sản gặp sự
                                                                                                        cố:</label>
                                                                                                    <input type="text"
                                                                                                        class="form-control"
                                                                                                        value="${ts.tenTaiSan} (${ts.maTaiSan})"
                                                                                                        disabled>
                                                                                                </div>
                                                                                                <div class="mb-3">
                                                                                                    <c:if
                                                                                                        test="${sessionScope.account.vaiTroId == 1}">
                                                                                                        <div class="mb-3">
                                                                                                            <label
                                                                                                                class="form-label"
                                                                                                                style="font-weight: 600;">Giao
                                                                                                                việc cho kỹ
                                                                                                                thuật
                                                                                                                viên:</label>
                                                                                                            <select
                                                                                                                name="staffNhanId"
                                                                                                                class="form-select"
                                                                                                                required>
                                                                                                                <option
                                                                                                                    value="">--
                                                                                                                    Chọn Nhân
                                                                                                                    viên Kỹ
                                                                                                                    thuật --
                                                                                                                </option>
                                                                                                                <c:forEach
                                                                                                                    var="staff"
                                                                                                                    items="${requestScope.staffList}">
                                                                                                                    <option
                                                                                                                        value="${staff.id}">
                                                                                                                        ${staff.hoTen}
                                                                                                                        (${staff.tenDangNhap})
                                                                                                                    </option>
                                                                                                                </c:forEach>
                                                                                                            </select>
                                                                                                        </div>
                                                                                                    </c:if>
                                                                                                </div>
                                                                                                <div class="mb-3">
                                                                                                    <label
                                                                                                        class="form-label"
                                                                                                        style="font-weight: 600;">Mô
                                                                                                        tả chi tiết tình
                                                                                                        trạng
                                                                                                        lỗi:</label>
                                                                                                    <textarea
                                                                                                        name="moTaLoi"
                                                                                                        class="form-control"
                                                                                                        rows="3"
                                                                                                        required
                                                                                                        placeholder="Nhập chi tiết hư hỏng cần khắc phục..."></textarea>
                                                                                                </div>
                                                                                            </div>
                                                                                            <div class="modal-footer">
                                                                                                <button type="button"
                                                                                                    class="btn btn-secondary"
                                                                                                    data-bs-dismiss="modal">Hủy</button>
                                                                                                <button type="submit"
                                                                                                    class="btn btn-primary"
                                                                                                    onclick="this.innerHTML='Đang gửi...'; this.disabled=true; this.form.submit();">Gửi
                                                                                                    thông báo</button>
                                                                                            </div>
                                                                                        </form>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </td>
                                                                    </c:if>
                                                                </tr>
                                                            </c:forEach>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <tr>
                                                                <td colspan="6"
                                                                    style="text-align: center; padding: 40px; color: var(--text-muted);">
                                                                    Không có dữ liệu tài sản nào được tìm thấy.
                                                                </td>
                                                            </tr>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </main>
                            </div>
                    </div>
                    <!-- Chat Assistant -->
                    <%@include file="includes/chatbox.jsp" %>
                        <script
                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                        <script>
                            function filterTable() {
                                var input, filter, table, tr, td, i, txtValue;
                                input = document.getElementById("quickFilter");
                                filter = input.value.toUpperCase();
                                table = document.querySelector(".table-wrapper table");
                                tr = table.getElementsByTagName("tr");
                                for (i = 1; i < tr.length; i++) {
                                    // Check item name column
                                    td = tr[i].getElementsByTagName("td")[1];
                                    if (td) {
                                        txtValue = td.textContent || td.innerText;
                                        if (txtValue.toUpperCase().indexOf(filter) > -1) {
                                            tr[i].style.display = "";
                                        } else {
                                            tr[i].style.display = "none";
                                        }
                                    }
                                }
                            }
                        </script>
                </body>

                </html>