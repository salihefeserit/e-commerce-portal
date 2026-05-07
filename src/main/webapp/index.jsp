<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />

<div class="hero-section text-center">
    <h1 class="display-4 fw-bold">Welcome to E-Store</h1>
    <p class="lead">Discover the best products at unbeatable prices.</p>
</div>

<div class="row">
    <!-- Sidebar: Categories -->
    <div class="col-md-3 mb-4">
        <div class="card shadow-sm">
            <div class="card-header bg-primary text-white">
                <h5 class="mb-0"><i class="bi bi-list"></i> Categories</h5>
            </div>
            <div class="list-group list-group-flush">
                <a href="${pageContext.request.contextPath}/home" class="list-group-item list-group-item-action ${empty param.category ? 'active' : ''}">All Products</a>
                <c:forEach var="category" items="${categories}">
                    <a href="${pageContext.request.contextPath}/home?category=${category.id}" 
                       class="list-group-item list-group-item-action ${param.category == category.id ? 'active' : ''}">
                        ${category.name}
                    </a>
                </c:forEach>
            </div>
        </div>
    </div>

    <!-- Main Content: Products -->
    <div class="col-md-9">
        <div class="row row-cols-1 row-cols-md-3 g-4">
            <c:choose>
                <c:when test="${not empty products}">
                    <c:forEach var="product" items="${products}">
                        <div class="col">
                            <div class="card h-100 product-card shadow-sm border-0">
                                <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/300x200?text=No+Image'}" class="card-img-top" alt="${product.name}" style="height: 200px; object-fit: cover;">
                                <div class="card-body d-flex flex-column">
                                    <h5 class="card-title text-truncate" title="${product.name}">${product.name}</h5>
                                    <p class="card-text text-muted small text-truncate">${product.description}</p>
                                    <h4 class="text-primary mt-auto fw-bold"><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$"/></h4>
                                    
                                    <c:choose>
                                        <c:when test="${product.stock > 0}">
                                            <span class="badge bg-success mb-3 align-self-start">In Stock</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger mb-3 align-self-start">Out of Stock</span>
                                        </c:otherwise>
                                    </c:choose>

                                    <div class="d-flex justify-content-between mt-2">
                                        <a href="${pageContext.request.contextPath}/product?id=${product.id}" class="btn btn-outline-secondary btn-sm w-100 me-1">Details</a>
                                        <c:if test="${product.stock > 0}">
                                            <form action="${pageContext.request.contextPath}/cart/add" method="post" class="w-100 ms-1">
                                                <input type="hidden" name="productId" value="${product.id}">
                                                <input type="hidden" name="quantity" value="1">
                                                <button type="submit" class="btn btn-primary btn-sm w-100"><i class="bi bi-cart-plus"></i> Add</button>
                                            </form>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="col-12 text-center py-5">
                        <i class="bi bi-box-seam display-1 text-muted"></i>
                        <h3 class="text-muted mt-3">No products found in this category.</h3>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<jsp:include page="includes/footer.jsp" />
