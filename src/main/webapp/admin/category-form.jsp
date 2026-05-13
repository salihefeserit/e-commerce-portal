<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-4" style="border-bottom: 1px solid rgba(0,0,0,0.06);">
    <h2 class="custom-tile-heading">
        <i class="bi bi-pencil-square"></i> 
        <c:choose>
            <c:when test="${empty category.id}">
                <fmt:message key="admin.category.add" bundle="${msg}"/>
            </c:when>
            <c:otherwise>
                <fmt:message key="admin.category.edit" bundle="${msg}"/>
            </c:otherwise>
        </c:choose>
    </h2>
    <a href="${pageContext.request.contextPath}/admin/categories" class="btn-custom-outline-dark btn-custom-small">
        <i class="bi bi-arrow-left"></i> <fmt:message key="admin.category.back" bundle="${msg}"/>
    </a>
</div>

<div class="row">
    <div class="col-md-8 col-lg-6">
        <div class="custom-card" style="padding: 32px;">
            <form action="${pageContext.request.contextPath}/admin/categories" method="post" class="custom-form">
                <c:if test="${not empty category.id}">
                    <input type="hidden" name="id" value="${category.id}">
                </c:if>

                <div class="mb-3">
                    <label for="name" class="form-label"><fmt:message key="admin.category.name" bundle="${msg}"/></label>
                    <input type="text" class="form-control" id="name" name="name" value="${category.name}" required>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label"><fmt:message key="admin.category.desc" bundle="${msg}"/></label>
                    <textarea class="form-control" id="description" name="description" rows="4">${category.description}</textarea>
                </div>

                <div class="mb-4 form-check form-switch">
                    <input class="form-check-input" type="checkbox" id="isActive" name="isActive" ${empty category || category.active ? 'checked' : ''}>
                    <label class="form-check-label" for="isActive"><fmt:message key="admin.category.active" bundle="${msg}"/></label>
                </div>

                <button type="submit" class="btn-custom-blue"><i class="bi bi-save"></i> <fmt:message key="admin.category.save" bundle="${msg}"/></button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
