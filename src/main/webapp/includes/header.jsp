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
    <title><fmt:message key="nav.brand" bundle="${msg}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/custom-theme.css">
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top custom-nav">
    <div class="container-fluid px-4">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home"><fmt:message key="nav.brand" bundle="${msg}"/></a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home"><fmt:message key="nav.home" bundle="${msg}"/></a>
                </li>
            </ul>
            <ul class="navbar-nav align-items-center">
                <!-- Language Switcher -->
                <li class="nav-item me-2">
                    <div class="lang-switch">
                        <a href="${pageContext.request.contextPath}/lang?lang=tr" class="${sessionScope.lang == 'tr' ? 'active-lang' : ''}">TR</a>
                        <a href="${pageContext.request.contextPath}/lang?lang=en" class="${sessionScope.lang == 'en' ? 'active-lang' : ''}">EN</a>
                    </div>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/cart">
                        <i class="bi bi-bag"></i> <fmt:message key="nav.cart" bundle="${msg}"/>
                        <c:if test="${not empty sessionScope.cart}">
                            <span class="badge rounded-pill">${sessionScope.cart.size()}</span>
                        </c:if>
                    </a>
                </li>
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
                                <i class="bi bi-person-circle"></i> ${sessionScope.loggedInUser.fullName}
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/my-orders"><i class="bi bi-box-seam me-2"></i><fmt:message key="nav.myorders" bundle="${msg}"/></a></li>
                                <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-speedometer2 me-2"></i><fmt:message key="nav.admin" bundle="${msg}"/></a></li>
                                </c:if>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-right me-2"></i><fmt:message key="nav.logout" bundle="${msg}"/></a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login"><fmt:message key="nav.login" bundle="${msg}"/></a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/register"><fmt:message key="nav.register" bundle="${msg}"/></a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="container-fluid custom-main-container">
