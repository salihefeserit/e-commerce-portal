package com.ecommerce.controller;

import com.ecommerce.dao.CategoryDAO;
import com.ecommerce.dao.OrderDAO;
import com.ecommerce.dao.ProductDAO;
import com.ecommerce.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;
    private UserDAO userDAO;
    private OrderDAO orderDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
        userDAO = new UserDAO();
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int productCount = productDAO.getAllProducts().size();
        int categoryCount = categoryDAO.getAllCategories().size();
        int userCount = userDAO.getAllUsers().size();
        int orderCount = orderDAO.getAllOrders().size();
        
        request.setAttribute("productCount", productCount);
        request.setAttribute("categoryCount", categoryCount);
        request.setAttribute("userCount", userCount);
        request.setAttribute("orderCount", orderCount);

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}
