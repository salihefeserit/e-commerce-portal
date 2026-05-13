<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setLocale value="${sessionScope.lang}"/>
<fmt:setBundle basename="messages" var="msg"/>
</div> <!-- Close custom-main-container -->

<footer class="custom-footer text-center">
    <div class="container">
        <p class="mb-0"><fmt:message key="footer.rights" bundle="${msg}"/></p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
