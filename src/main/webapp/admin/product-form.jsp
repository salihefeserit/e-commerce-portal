<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
    <h2 class="text-dark"><i class="bi bi-pencil-square"></i> ${empty product ? 'Add New' : 'Edit'} Product</h2>
    <div class="btn-toolbar mb-2 mb-md-0">
        <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-sm btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Back to List
        </a>
    </div>
</div>

<div class="row">
    <div class="col-md-10 col-lg-8">
        <div class="card shadow-sm border-0">
            <div class="card-body p-4">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>
                <form action="${pageContext.request.contextPath}/admin/products" method="post">
                    <c:if test="${not empty product.id}">
                        <input type="hidden" name="id" value="${product.id}">
                    </c:if>
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="name" class="form-label fw-bold">Product Name *</label>
                            <input type="text" class="form-control" id="name" name="name" value="${product.name}" required>
                        </div>
                        <div class="col-md-6">
                            <label for="categoryId" class="form-label fw-bold">Category *</label>
                            <select class="form-select" id="categoryId" name="categoryId" required>
                                <option value="">Select Category</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}" ${product.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="description" class="form-label fw-bold">Description</label>
                        <textarea class="form-control" id="description" name="description" rows="4">${product.description}</textarea>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label for="price" class="form-label fw-bold">Price ($) *</label>
                            <input type="number" step="0.01" class="form-control" id="price" name="price" value="${product.price}" required min="0.01">
                        </div>
                        <div class="col-md-4">
                            <label for="stock" class="form-label fw-bold">Stock Quantity *</label>
                            <input type="number" class="form-control" id="stock" name="stock" value="${product.stock != null ? product.stock : 0}" required min="0">
                        </div>
                        <div class="col-md-4">
                            <label for="imageUrl" class="form-label fw-bold">Image URL</label>
                            <input type="url" class="form-control" id="imageUrl" name="imageUrl" value="${product.imageUrl}">
                        </div>
                    </div>
                    
                    <div class="mb-4 form-check form-switch">
                        <input class="form-check-input" type="checkbox" id="isActive" name="isActive" ${empty product || product.active ? 'checked' : ''}>
                        <label class="form-check-label" for="isActive">Active (Visible to users)</label>
                    </div>
                    
                    <button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Save Product</button>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
