<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Đăng Ký - LapTopShop</title>

                <link rel="preconnect" href="https://fonts.googleapis.com">
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                <link
                    href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600&family=Raleway:wght@600;800&display=swap"
                    rel="stylesheet">

                <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css" />

                <link href="/client/css/bootstrap.min.css" rel="stylesheet">
                <link href="/client/css/style.css" rel="stylesheet">
            </head>

            <body class="bg-light d-flex align-items-center" style="min-height: 100vh; padding: 2rem 0;">
                <div class="container">
                    <div class="row justify-content-center">
                        <div class="col-md-8 col-lg-6">
                            <div class="card shadow-sm border-0 rounded p-4">
                                <div class="card-header bg-white border-0 text-center py-3">
                                    <h2 class="text-primary display-6 mb-0">LapTopShop</h2>
                                    <p class="text-muted mt-2">Tạo tài khoản mới</p>
                                </div>
                                <div class="card-body">
                                    <form:form method="post" modelAttribute="newRegisterDTO" action="/register">
                                        <c:set var="errorPassword">
                                            <form:errors path="repeatPassword"
                                                cssClass="text-danger small mt-1 d-block" />
                                        </c:set>
                                        <c:set var="errorEmail">
                                            <form:errors path="email" cssClass="text-danger small mt-1 d-block" />
                                        </c:set>

                                        <div class="row g-3 mb-3">
                                            <div class="col-md-6">
                                                <div class="form-floating">
                                                    <form:input type="text" id="firstName" class="form-control"
                                                        path="firstName" placeholder="Tên" />
                                                    <label for="firstName"><i
                                                            class="fas fa-user me-2 text-primary"></i>Tên</label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="form-floating">
                                                    <form:input type="text" id="lastName" class="form-control"
                                                        path="lastName" placeholder="Họ" />
                                                    <label for="lastName"><i
                                                            class="fas fa-user-tag me-2 text-primary"></i>Họ</label>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-floating mb-3">
                                            <form:input type="email" id="email"
                                                class="form-control ${not empty errorEmail ? 'is-invalid' : ''}"
                                                path="email" placeholder="name@example.com" />
                                            <label for="email"><i
                                                    class="fas fa-envelope me-2 text-primary"></i>Email</label>
                                            ${errorEmail}
                                        </div>

                                        <div class="row g-3 mb-4">
                                            <div class="col-md-6">
                                                <div class="form-floating">
                                                    <form:input type="password" id="password" class="form-control"
                                                        path="password" placeholder="Mật khẩu" />
                                                    <label for="password"><i
                                                            class="fas fa-lock me-2 text-primary"></i>Mật khẩu</label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <div class="form-floating">
                                                    <form:input type="password" id="repeatPassword"
                                                        class="form-control ${not empty errorPassword ? 'is-invalid' : ''}"
                                                        path="repeatPassword" placeholder="Xác nhận mật khẩu" />
                                                    <label for="repeatPassword"><i
                                                            class="fas fa-shield-alt me-2 text-primary"></i>Xác nhận mật
                                                        khẩu</label>
                                                    ${errorPassword}
                                                </div>
                                            </div>
                                        </div>

                                        <div class="d-grid mt-4">
                                            <button type="submit"
                                                class="btn btn-primary rounded-pill py-3 text-white fw-bold">Đăng Ký Tài
                                                Khoản</button>
                                        </div>
                                    </form:form>
                                </div>
                                <div class="card-footer bg-white border-0 text-center py-3">
                                    <div class="small">
                                        <span class="text-muted">Đã có tài khoản?</span>
                                        <a href="/login" class="text-primary fw-bold text-decoration-none">Đăng nhập
                                            ngay</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>