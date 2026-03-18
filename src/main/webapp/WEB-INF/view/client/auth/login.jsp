<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đăng nhập - LapTopShop</title>

            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link
                href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600&family=Raleway:wght@600;800&display=swap"
                rel="stylesheet">

            <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css" />

            <link href="/client/css/bootstrap.min.css" rel="stylesheet">
            <link href="/client/css/style.css" rel="stylesheet">
        </head>

        <body class="bg-light d-flex align-items-center" style="min-height: 100vh;">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-md-6 col-lg-5">
                        <div class="card shadow-sm border-0 rounded p-4">
                            <div class="card-header bg-white border-0 text-center py-3">
                                <h2 class="text-primary display-6 mb-0">LapTopShop</h2>
                                <p class="text-muted mt-2">Đăng nhập để tiếp tục</p>
                            </div>
                            <div class="card-body">
                                <form method="post" action="/login">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                    <div class="form-floating mb-4">
                                        <input class="form-control" id="inputUsername" type="text" name="username"
                                            placeholder="Tên đăng nhập" required />
                                        <label for="inputUsername"><i class="fas fa-user me-2 text-primary"></i>Tên đăng
                                            nhập</label>
                                    </div>

                                    <div class="form-floating mb-4">
                                        <input class="form-control" id="inputPassword" type="password" name="password"
                                            placeholder="Mật khẩu" required />
                                        <label for="inputPassword"><i class="fas fa-lock me-2 text-primary"></i>Mật
                                            khẩu</label>
                                    </div>

                                    <c:if test="${param.error != null}">
                                        <div class="alert alert-danger py-2 small" role="alert">
                                            <i class="fas fa-exclamation-circle me-1"></i> Sai tên đăng nhập hoặc mật
                                            khẩu.
                                        </div>
                                    </c:if>

                                    <div class="d-flex align-items-center justify-content-between mt-4">
                                        <a class="small text-primary text-decoration-none"
                                            href="<%=request.getContextPath() %>/forgotPassword">Quên mật khẩu?</a>
                                        <button class="btn btn-primary rounded-pill px-4 py-2 text-white"
                                            type="submit">Đăng nhập</button>
                                    </div>
                                </form>
                            </div>
                            <div class="card-footer bg-white border-0 text-center py-3 mt-2">
                                <div class="small">
                                    <span class="text-muted">Chưa có tài khoản?</span>
                                    <a href="<%=request.getContextPath() %>/register"
                                        class="text-primary fw-bold text-decoration-none">Đăng ký ngay</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>