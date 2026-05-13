<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="includes/header.jsp" />
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>

<!-- Hero Section -->
<div class="custom-hero" style="margin: -32px -24px 32px -24px;">
    <h1><fmt:message key="hero.title" bundle="${msg}"/></h1>
    <p><fmt:message key="hero.subtitle" bundle="${msg}"/></p>
    <div class="hero-ctas">
        <a href="#products-section" class="btn-custom-outline"><fmt:message key="hero.cta.learn" bundle="${msg}"/> &rsaquo;</a>
        <a href="#products-section" class="btn-custom-blue"><fmt:message key="hero.cta.shop" bundle="${msg}"/> &rsaquo;</a>
    </div>
</div>

<!-- Category Filter Bar -->
<div id="products-section" class="mb-4">
    <div class="d-flex flex-wrap gap-2 align-items-center">
        <a href="${pageContext.request.contextPath}/home"
           class="btn-custom-${empty param.category ? 'blue' : 'outline-dark'}" style="font-size: 13px; padding: 5px 16px;">
            <fmt:message key="category.all" bundle="${msg}"/>
        </a>
        <c:forEach var="category" items="${categories}">
            <a href="${pageContext.request.contextPath}/home?category=${category.id}"
               class="btn-custom-${param.category == category.id ? 'blue' : 'outline-dark'}" style="font-size: 13px; padding: 5px 16px;">
                ${category.name}
            </a>
        </c:forEach>
    </div>
</div>

<!-- Products Grid -->
<div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 row-cols-xl-5 g-3">
    <c:choose>
        <c:when test="${not empty products}">
            <c:forEach var="product" items="${products}">
                <div class="col">
                    <div class="card h-100 custom-card">
                        <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/300x200?text=No+Image'}" class="card-img-top" alt="${product.name}">
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title text-truncate" title="${product.name}">${product.name}</h5>
                            <p class="card-text text-truncate">${product.description}</p>
                            <div class="price-tag" style="font-size: 18px;"><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="$"/></div>

                            <c:choose>
                                <c:when test="${product.stock > 0}">
                                    <span class="badge badge-stock badge-instock align-self-start mb-2"><fmt:message key="product.instock" bundle="${msg}"/></span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-stock badge-outofstock align-self-start mb-2"><fmt:message key="product.outofstock" bundle="${msg}"/></span>
                                </c:otherwise>
                            </c:choose>

                            <div class="d-flex gap-2 mt-auto">
                                <a href="${pageContext.request.contextPath}/product?id=${product.id}" class="btn-custom-outline-dark btn-custom-small flex-fill text-center"><fmt:message key="product.details" bundle="${msg}"/> &rsaquo;</a>
                                <c:if test="${product.stock > 0}">
                                    <form action="${pageContext.request.contextPath}/cart/add" method="post" class="flex-fill">
                                        <input type="hidden" name="productId" value="${product.id}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn-custom-blue btn-custom-small w-100"><i class="bi bi-bag-plus"></i> <fmt:message key="product.addtocart" bundle="${msg}"/></button>
                                    </form>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:when>
        <c:otherwise>
            <div class="col-12 empty-state">
                <i class="bi bi-box-seam d-block"></i>
                <h3><fmt:message key="product.noproducts" bundle="${msg}"/></h3>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="includes/footer.jsp" />
