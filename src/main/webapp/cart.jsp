<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />

<h2 class="mb-4"><i class="bi bi-cart3"></i> Shopping Cart</h2>

<c:if test="${not empty param.error}">
    <div class="alert alert-danger">${param.error}</div>
</c:if>

<c:choose>
    <c:when test="${not empty sessionScope.cart}">
        <div class="card shadow-sm border-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th scope="col">Product</th>
                            <th scope="col">Unit Price</th>
                            <th scope="col" style="width: 150px;">Quantity</th>
                            <th scope="col">Subtotal</th>
                            <th scope="col">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="grandTotal" value="0" />
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://via.placeholder.com/50'}" alt="${item.product.name}" class="img-thumbnail me-3" style="width: 60px; height: 60px; object-fit: cover;">
                                        <a href="${pageContext.request.contextPath}/product?id=${item.product.id}" class="text-decoration-none fw-bold text-dark">${item.product.name}</a>
                                    </div>
                                </td>
                                <td><fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="$"/></td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/cart/update" method="post" class="d-flex align-items-center">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.stock}" class="form-control form-control-sm me-2" style="width: 70px;">
                                        <button type="submit" class="btn btn-outline-secondary btn-sm" title="Update Quantity"><i class="bi bi-arrow-clockwise"></i></button>
                                    </form>
                                </td>
                                <td><span class="fw-bold"><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$"/></span></td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/cart/remove?id=${item.product.id}" class="btn btn-outline-danger btn-sm" title="Remove"><i class="bi bi-trash"></i></a>
                                </td>
                            </tr>
                            <c:set var="grandTotal" value="${grandTotal + item.subtotal}" />
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="card-footer bg-white d-flex justify-content-between align-items-center p-4">
                <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-primary"><i class="bi bi-arrow-left"></i> Continue Shopping</a>
                <div class="text-end">
                    <h4 class="mb-3">Grand Total: <span class="text-primary fw-bold"><fmt:formatNumber value="${grandTotal}" type="currency" currencySymbol="$"/></span></h4>
                    <form action="${pageContext.request.contextPath}/cart/checkout" method="post">
                        <button type="submit" class="btn btn-success btn-lg"><i class="bi bi-check-circle"></i> Checkout</button>
                    </form>
                </div>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <div class="text-center py-5">
            <i class="bi bi-cart-x display-1 text-muted mb-3"></i>
            <h3 class="text-muted">Your cart is empty</h3>
            <p class="lead">Looks like you haven't added anything to your cart yet.</p>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3">Start Shopping</a>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="includes/footer.jsp" />
