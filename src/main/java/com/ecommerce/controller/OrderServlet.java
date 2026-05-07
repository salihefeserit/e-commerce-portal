package com.ecommerce.controller;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.CartItem;
import com.ecommerce.model.Order;
import com.ecommerce.model.OrderItem;
import com.ecommerce.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet({"/cart/checkout", "/my-orders"})
public class OrderServlet extends HttpServlet {
    private OrderDAO orderDAO;
    private ProductDAO productDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAO();
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedInUser");

        if ("/my-orders".equals(path)) {
            List<Order> orders = orderDAO.getOrdersByUserId(user.getId());
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/my-orders.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedInUser");

        if ("/cart/checkout".equals(path)) {
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if (cart == null || cart.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/cart?error=Cart is empty");
                return;
            }

            BigDecimal totalAmount = BigDecimal.ZERO;
            List<OrderItem> orderItems = new ArrayList<>();

            for (CartItem item : cart) {
                OrderItem orderItem = new OrderItem();
                orderItem.setProductId(item.getProduct().getId());
                orderItem.setQuantity(item.getQuantity());
                orderItem.setUnitPrice(item.getProduct().getPrice());
                orderItem.setSubtotal(item.getSubtotal());
                orderItems.add(orderItem);

                totalAmount = totalAmount.add(item.getSubtotal());
            }

            Order order = new Order();
            order.setUserId(user.getId());
            order.setTotalAmount(totalAmount);
            order.setStatus("Pending");
            order.setItems(orderItems);

            int orderId = orderDAO.createOrder(order);

            if (orderId > 0) {
                // Update Stock
                for (CartItem item : cart) {
                    productDAO.updateStock(item.getProduct().getId(), -item.getQuantity());
                }
                
                // Clear cart
                session.removeAttribute("cart");
                
                response.sendRedirect(request.getContextPath() + "/my-orders?success=Order created successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/cart?error=Failed to create order");
            }
        }
    }
}
