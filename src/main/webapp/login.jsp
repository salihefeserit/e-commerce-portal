<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="row justify-content-center">
    <div class="col-md-5 col-lg-4 col-xl-3">
        <div class="custom-auth-card mt-5">
            <div class="card-header">
                <h4><i class="bi bi-person-circle"></i> <fmt:message key="login.title" bundle="${msg}"/></h4>
            </div>
            <div class="card-body custom-form">
                <c:if test="${not empty param.error}">
                    <div class="alert alert-danger">${param.error}</div>
                </c:if>
                <c:if test="${not empty requestScope.error}">
                    <div class="alert alert-danger">${requestScope.error}</div>
                </c:if>
                <c:if test="${param.registered == 'true'}">
                    <div class="alert alert-success"><fmt:message key="login.success" bundle="${msg}"/></div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label for="email" class="form-label"><fmt:message key="login.email" bundle="${msg}"/></label>
                        <input type="email" class="form-control" id="email" name="email" required>
                    </div>
                    <div class="mb-4">
                        <label for="password" class="form-label"><fmt:message key="login.password" bundle="${msg}"/></label>
                        <input type="password" class="form-control" id="password" name="password" required>
                    </div>
                    <div class="d-grid">
                        <button type="submit" class="btn-custom-blue" style="padding: 12px; font-size: 17px;"><fmt:message key="login.submit" bundle="${msg}"/></button>
                    </div>
                </form>
            </div>
            <div class="card-footer">
                <p class="mb-0"><fmt:message key="login.noreg" bundle="${msg}"/> <a href="${pageContext.request.contextPath}/register"><fmt:message key="login.reghere" bundle="${msg}"/></a></p>
            </div>
        </div>
    </div>
</div>

<jsp:include page="includes/footer.jsp" />
