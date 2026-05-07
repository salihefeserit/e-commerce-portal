<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="header.jsp" />

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
    <h2 class="text-dark"><i class="bi bi-file-earmark-text"></i> Order Details #${order.id}</h2>
    <div class="btn-toolbar mb-2 mb-md-0">
        <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-sm btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Back to Orders
        </a>
    </div>
</div>

<div class="row">
    <div class="col-md-4 mb-4">
        <div class="card shadow-sm border-0">
            <div class="card-header bg-dark text-white">
                <h5 class="mb-0"><i class="bi bi-person"></i> Customer Information</h5>
            </div>
            <div class="card-body">
                <p><strong>Name:</strong> ${order.user.fullName}</p>
                <p><strong>Email:</strong> ${order.user.email}</p>
                <p><strong>Phone:</strong> ${not empty order.user.phone ? order.user.phone : 'N/A'}</p>
                <p><strong>Address:</strong><br> ${not empty order.user.address ? order.user.address : 'N/A'}</p>
            </div>
        </div>

        <div class="card shadow-sm border-0 mt-4">
            <div class="card-header bg-dark text-white">
                <h5 class="mb-0"><i class="bi bi-info-circle"></i> Order Summary</h5>
            </div>
            <div class="card-body">
                <p><strong>Date:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd-MM-yyyy HH:mm:ss"/></p>
                <p><strong>Status:</strong> <span class="badge bg-secondary fs-6">${order.status}</span></p>
                <hr>
                <h4 class="text-end text-primary fw-bold">Total: <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="$"/></h4>
            </div>
        </div>
    </div>

    <div class="col-md-8">
        <div class="card shadow-sm border-0">
            <div class="card-header bg-dark text-white">
                <h5 class="mb-0"><i class="bi bi-bag"></i> Order Items</h5>
            </div>
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Product</th>
                            <th>Unit Price</th>
                            <th>Quantity</th>
                            <th class="text-end">Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${order.items}">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://via.placeholder.com/50'}" alt="${item.product.name}" class="img-thumbnail me-3" style="width: 50px; height: 50px; object-fit: cover;">
                                        <span class="fw-bold">${item.product.name}</span>
                                    </div>
                                </td>
                                <td><fmt:formatNumber value="${item.unitPrice}" type="currency" currencySymbol="$"/></td>
                                <td>${item.quantity}</td>
                                <td class="text-end fw-bold"><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
