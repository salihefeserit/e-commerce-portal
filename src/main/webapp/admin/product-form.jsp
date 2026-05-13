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
            <c:when test="${empty product.id}">
                <fmt:message key="admin.product.add" bundle="${msg}"/>
            </c:when>
            <c:otherwise>
                <fmt:message key="admin.product.edit" bundle="${msg}"/>
            </c:otherwise>
        </c:choose>
    </h2>
    <a href="${pageContext.request.contextPath}/admin/products" class="btn-custom-outline-dark btn-custom-small">
        <i class="bi bi-arrow-left"></i> <fmt:message key="admin.product.back" bundle="${msg}"/>
    </a>
</div>

<div class="row">
    <div class="col-md-10 col-lg-8">
        <div class="custom-card" style="padding: 32px;">
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/admin/products" method="post" class="custom-form">
                <c:if test="${not empty product.id}">
                    <input type="hidden" name="id" value="${product.id}">
                </c:if>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="name" class="form-label"><fmt:message key="admin.product.name" bundle="${msg}"/></label>
                        <input type="text" class="form-control" id="name" name="name" value="${product.name}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="categoryId" class="form-label"><fmt:message key="admin.product.category" bundle="${msg}"/></label>
                        <select class="form-select" id="categoryId" name="categoryId" required>
                            <option value=""><fmt:message key="admin.product.category.select" bundle="${msg}"/></option>
                            <c:forEach var="cat" items="${categories}">
                                <option value="${cat.id}" ${product.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label"><fmt:message key="admin.product.desc" bundle="${msg}"/></label>
                    <textarea class="form-control" id="description" name="description" rows="4">${product.description}</textarea>
                </div>

                <div class="row mb-3">
                    <div class="col-md-4">
                        <label for="price" class="form-label"><fmt:message key="admin.product.price" bundle="${msg}"/></label>
                        <input type="number" step="0.01" class="form-control" id="price" name="price" value="${product.price}" required min="0.01">
                    </div>
                    <div class="col-md-4">
                        <label for="stock" class="form-label"><fmt:message key="admin.product.stock" bundle="${msg}"/></label>
                        <input type="number" class="form-control" id="stock" name="stock" value="${product.stock != null ? product.stock : 0}" required min="0">
                    </div>
                    <div class="col-md-4">
                        <label for="imageUrl" class="form-label"><fmt:message key="admin.product.image" bundle="${msg}"/></label>
                        <input type="url" class="form-control" id="imageUrl" name="imageUrl" value="${product.imageUrl}">
                    </div>
                </div>

                <div class="mb-4 form-check form-switch">
                    <input class="form-check-input" type="checkbox" id="isActive" name="isActive" ${empty product || product.active ? 'checked' : ''}>
                    <label class="form-check-label" for="isActive"><fmt:message key="admin.product.active" bundle="${msg}"/></label>
                </div>

                <button type="submit" class="btn-custom-blue"><i class="bi bi-save"></i> <fmt:message key="admin.product.save" bundle="${msg}"/></button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
