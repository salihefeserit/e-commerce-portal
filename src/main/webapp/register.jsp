<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="row justify-content-center">
    <div class="col-md-6 col-lg-5 col-xl-4">
        <div class="custom-auth-card mt-4">
            <div class="card-header">
                <h4><i class="bi bi-person-plus"></i> <fmt:message key="register.title" bundle="${msg}"/></h4>
            </div>
            <div class="card-body custom-form">
                <c:if test="${not empty requestScope.error}">
                    <div class="alert alert-danger">${requestScope.error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="post">
                    <div class="mb-3">
                        <label for="fullName" class="form-label"><fmt:message key="register.fullname" bundle="${msg}"/></label>
                        <input type="text" class="form-control" id="fullName" name="fullName" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label"><fmt:message key="register.email" bundle="${msg}"/></label>
                        <input type="email" class="form-control" id="email" name="email" required>
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label"><fmt:message key="register.password" bundle="${msg}"/></label>
                        <input type="password" class="form-control" id="password" name="password" required minlength="6">
                    </div>
                    <div class="mb-3">
                        <label for="phone" class="form-label"><fmt:message key="register.phone" bundle="${msg}"/></label>
                        <input type="tel" class="form-control" id="phone" name="phone">
                    </div>
                    <div class="mb-4">
                        <label for="address" class="form-label"><fmt:message key="register.address" bundle="${msg}"/></label>
                        <textarea class="form-control" id="address" name="address" rows="3"></textarea>
                    </div>
                    <div class="d-grid">
                        <button type="submit" class="btn-custom-blue" style="padding: 12px; font-size: 17px;"><fmt:message key="register.submit" bundle="${msg}"/></button>
                    </div>
                </form>
            </div>
            <div class="card-footer">
                <p class="mb-0"><fmt:message key="register.hasaccount" bundle="${msg}"/> <a href="${pageContext.request.contextPath}/login"><fmt:message key="register.loginhere" bundle="${msg}"/></a></p>
            </div>
        </div>
    </div>
</div>

<jsp:include page="includes/footer.jsp" />
