<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<div class="row mt-4">
    <div class="col-md-6">
        <div class="custom-card" style="padding: 24px;">
            <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/600x400?text=No+Image'}" class="rounded w-100" alt="${product.name}" style="max-height: 500px; object-fit: contain; background: var(--custom-light-gray);">
        </div>
    </div>
    <div class="col-md-6">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home"><fmt:message key="nav.home" bundle="${msg}"/></a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home?category=${product.categoryId}">${product.category.name}</a></li>
                <li class="breadcrumb-item active" aria-current="page">${product.name}</li>
            </ol>
        </nav>

        <h2 class="custom-section-heading mb-3">${product.name}</h2>
        <div class="price-tag mb-4" style="font-family: var(--font-display); font-size: 28px; font-weight: 600; color: var(--custom-text-dark);"><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$"/></div>

        <p class="custom-body">${product.description}</p>

        <hr style="border-color: rgba(0,0,0,0.06); margin: 24px 0;">

        <div class="d-flex align-items-center mb-4">
            <span class="custom-caption fw-bold me-3"><fmt:message key="product.availability" bundle="${msg}"/></span>
            <c:choose>
                <c:when test="${product.stock > 0}">
                    <span class="badge badge-stock badge-instock"><fmt:message key="product.instock" bundle="${msg}"/> (${product.stock} <fmt:message key="product.stock.available" bundle="${msg}"/>)</span>
                </c:when>
                <c:otherwise>
                    <span class="badge badge-stock badge-outofstock"><fmt:message key="product.outofstock" bundle="${msg}"/></span>
                </c:otherwise>
            </c:choose>
        </div>

        <c:if test="${product.stock > 0}">
            <form action="${pageContext.request.contextPath}/cart/add" method="post" class="custom-card custom-form" style="padding: 24px; background: var(--custom-light-gray);">
                <input type="hidden" name="productId" value="${product.id}">
                <div class="row g-3 align-items-center">
                    <div class="col-auto">
                        <label for="quantity" class="form-label mb-0"><fmt:message key="product.quantity" bundle="${msg}"/></label>
                    </div>
                    <div class="col-auto">
                        <input type="number" id="quantity" name="quantity" class="form-control" value="1" min="1" max="${product.stock}" required style="width: 80px;">
                    </div>
                    <div class="col-auto">
                        <button type="submit" class="btn-custom-blue"><i class="bi bi-bag-plus"></i> <fmt:message key="product.addtocart" bundle="${msg}"/></button>
                    </div>
                </div>
            </form>
        </c:if>
    </div>
</div>

<jsp:include page="includes/footer.jsp" />
