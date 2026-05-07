<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />

<div class="row mt-4">
    <div class="col-md-6">
        <div class="card shadow-sm border-0">
            <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/600x400?text=No+Image'}" class="card-img-top rounded" alt="${product.name}" style="max-height: 500px; object-fit: contain;">
        </div>
    </div>
    <div class="col-md-6">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home?category=${product.categoryId}">${product.category.name}</a></li>
                <li class="breadcrumb-item active" aria-current="page">${product.name}</li>
            </ol>
        </nav>

        <h2 class="display-5 fw-bold mb-3">${product.name}</h2>
        <h3 class="text-primary fw-bold mb-4"><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$"/></h3>
        
        <p class="lead">${product.description}</p>
        
        <hr class="my-4">
        
        <div class="d-flex align-items-center mb-4">
            <h5 class="mb-0 me-3">Availability:</h5>
            <c:choose>
                <c:when test="${product.stock > 0}">
                    <span class="badge bg-success fs-6">In Stock (${product.stock} available)</span>
                </c:when>
                <c:otherwise>
                    <span class="badge bg-danger fs-6">Out of Stock</span>
                </c:otherwise>
            </c:choose>
        </div>

        <c:if test="${product.stock > 0}">
            <form action="${pageContext.request.contextPath}/cart/add" method="post" class="card p-4 shadow-sm border-0 bg-light">
                <input type="hidden" name="productId" value="${product.id}">
                <div class="row g-3 align-items-center">
                    <div class="col-auto">
                        <label for="quantity" class="col-form-label fw-bold">Quantity:</label>
                    </div>
                    <div class="col-auto">
                        <input type="number" id="quantity" name="quantity" class="form-control" value="1" min="1" max="${product.stock}" required>
                    </div>
                    <div class="col-auto">
                        <button type="submit" class="btn btn-primary btn-lg"><i class="bi bi-cart-plus"></i> Add to Cart</button>
                    </div>
                </div>
            </form>
        </c:if>
    </div>
</div>

<jsp:include page="includes/footer.jsp" />
