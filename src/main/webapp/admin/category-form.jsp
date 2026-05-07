<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
    <h2 class="text-dark"><i class="bi bi-pencil-square"></i> ${empty category ? 'Add New' : 'Edit'} Category</h2>
    <div class="btn-toolbar mb-2 mb-md-0">
        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-sm btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Back to List
        </a>
    </div>
</div>

<div class="row">
    <div class="col-md-8 col-lg-6">
        <div class="card shadow-sm border-0">
            <div class="card-body p-4">
                <form action="${pageContext.request.contextPath}/admin/categories" method="post">
                    <c:if test="${not empty category.id}">
                        <input type="hidden" name="id" value="${category.id}">
                    </c:if>
                    
                    <div class="mb-3">
                        <label for="name" class="form-label fw-bold">Category Name *</label>
                        <input type="text" class="form-control" id="name" name="name" value="${category.name}" required>
                    </div>
                    
                    <div class="mb-3">
                        <label for="description" class="form-label fw-bold">Description</label>
                        <textarea class="form-control" id="description" name="description" rows="4">${category.description}</textarea>
                    </div>
                    
                    <div class="mb-4 form-check form-switch">
                        <input class="form-check-input" type="checkbox" id="isActive" name="isActive" ${empty category || category.active ? 'checked' : ''}>
                        <label class="form-check-label" for="isActive">Active (Visible to users)</label>
                    </div>
                    
                    <button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Save Category</button>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
