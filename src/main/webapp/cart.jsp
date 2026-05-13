<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<h2 class="custom-tile-heading mb-4"><i class="bi bi-bag"></i> <fmt:message key="cart.title" bundle="${msg}"/></h2>

<c:if test="${not empty param.error}">
    <div class="alert alert-danger">${param.error}</div>
</c:if>

<c:choose>
    <c:when test="${not empty sessionScope.cart}">
        <div class="custom-card" style="overflow: hidden;">
            <div class="table-responsive">
                <table class="table custom-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th><fmt:message key="cart.product" bundle="${msg}"/></th>
                            <th><fmt:message key="cart.unitprice" bundle="${msg}"/></th>
                            <th style="width: 160px;"><fmt:message key="cart.quantity" bundle="${msg}"/></th>
                            <th><fmt:message key="cart.subtotal" bundle="${msg}"/></th>
                            <th><fmt:message key="cart.action" bundle="${msg}"/></th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="grandTotal" value="0" />
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://via.placeholder.com/50'}" alt="${item.product.name}" class="rounded me-3" style="width: 50px; height: 50px; object-fit: cover; background: var(--light-gray);">
                                        <a href="${pageContext.request.contextPath}/product?id=${item.product.id}" class="custom-link fw-bold">${item.product.name}</a>
                                    </div>
                                </td>
                                <td><fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="$"/></td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/cart/update" method="post" class="d-flex align-items-center custom-form">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.stock}" class="form-control form-control-sm me-2" style="width: 65px;">
                                        <button type="submit" class="btn-custom-outline-dark btn-custom-small" title="<fmt:message key="cart.update" bundle="${msg}"/>"><i class="bi bi-arrow-clockwise"></i></button>
                                    </form>
                                </td>
                                <td class="fw-bold"><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$"/></td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/cart/remove?id=${item.product.id}" class="btn-custom-outline-dark btn-custom-small" style="color: #ff3b30; border-color: #ff3b30;" title="<fmt:message key="cart.remove" bundle="${msg}"/>"><i class="bi bi-trash"></i></a>
                                </td>
                            </tr>
                            <c:set var="grandTotal" value="${grandTotal + item.subtotal}" />
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="d-flex justify-content-between align-items-center p-4" style="border-top: 1px solid rgba(0,0,0,0.06);">
                <a href="${pageContext.request.contextPath}/home" class="btn-custom-outline-dark"><i class="bi bi-arrow-left"></i> <fmt:message key="cart.continue" bundle="${msg}"/></a>
                <div class="text-end">
                    <h4 class="mb-3" style="font-family: var(--font-display); font-weight: 600;"><fmt:message key="cart.grandtotal" bundle="${msg}"/> <span style="color: var(--text-dark);"><fmt:formatNumber value="${grandTotal}" type="currency" currencySymbol="$"/></span></h4>
                    <form action="${pageContext.request.contextPath}/cart/checkout" method="post">
                        <button type="submit" class="btn-custom-blue"><i class="bi bi-check-circle"></i> <fmt:message key="cart.checkout" bundle="${msg}"/></button>
                    </form>
                </div>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <div class="empty-state">
            <i class="bi bi-bag-x d-block"></i>
            <h3><fmt:message key="cart.empty" bundle="${msg}"/></h3>
            <p><fmt:message key="cart.empty.desc" bundle="${msg}"/></p>
            <a href="${pageContext.request.contextPath}/home" class="btn-custom-blue mt-3"><fmt:message key="cart.startshop" bundle="${msg}"/></a>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="includes/footer.jsp" />
