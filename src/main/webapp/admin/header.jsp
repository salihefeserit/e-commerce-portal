<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:if test="${empty sessionScope.lang}">
    <c:set var="lang" value="tr" scope="session"/>
</c:if>
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>
<!DOCTYPE html>
<html lang="${sessionScope.lang}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="admin.title" bundle="${msg}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/custom-theme.css">
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top custom-admin-nav">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/admin/dashboard">
            <fmt:message key="admin.title" bundle="${msg}"/>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="adminNavbar">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item me-3">
                    <div class="lang-switch">
                        <a href="${pageContext.request.contextPath}/lang?lang=tr" class="${sessionScope.lang == 'tr' ? 'active-lang' : ''}">TR</a>
                        <a href="${pageContext.request.contextPath}/lang?lang=en" class="${sessionScope.lang == 'en' ? 'active-lang' : ''}">EN</a>
                    </div>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/home"><i class="bi bi-shop"></i> <fmt:message key="nav.viewstore" bundle="${msg}"/></a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right"></i> <fmt:message key="nav.logout" bundle="${msg}"/></a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block custom-admin-sidebar py-3">
            <div class="position-sticky">
                <div class="text-center mb-4">
                    <i class="bi bi-person-circle display-4 text-white opacity-75"></i>
                    <h6 class="mt-2 text-white">${sessionScope.loggedInUser.fullName}</h6>
                    <small class="custom-micro" style="color: rgba(255,255,255,0.5);"><fmt:message key="admin.administrator" bundle="${msg}"/></small>
                </div>
                <hr>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
                            <i class="bi bi-house-door me-2"></i> <fmt:message key="admin.dashboard" bundle="${msg}"/>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/categories">
                            <i class="bi bi-tags me-2"></i> <fmt:message key="admin.categories" bundle="${msg}"/>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/products">
                            <i class="bi bi-box-seam me-2"></i> <fmt:message key="admin.products" bundle="${msg}"/>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/orders">
                            <i class="bi bi-cart-check me-2"></i> <fmt:message key="admin.orders" bundle="${msg}"/>
                        </a>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4" style="background: var(--custom-light-gray); min-height: calc(100vh - 48px);">
