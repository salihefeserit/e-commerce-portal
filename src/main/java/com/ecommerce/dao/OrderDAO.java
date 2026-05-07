package com.ecommerce.dao;

import com.ecommerce.model.Order;
import com.ecommerce.model.OrderItem;
import com.ecommerce.model.Product;
import com.ecommerce.model.User;
import com.ecommerce.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public int createOrder(Order order) {
        String sqlOrder = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, ?)";
        String sqlItem = "INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (?, ?, ?, ?, ?)";
        
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Transaction start
            
            // 1. Insert Order
            int orderId = 0;
            try (PreparedStatement stmtOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS)) {
                stmtOrder.setInt(1, order.getUserId());
                stmtOrder.setBigDecimal(2, order.getTotalAmount());
                stmtOrder.setString(3, order.getStatus());
                stmtOrder.executeUpdate();
                
                ResultSet rs = stmtOrder.getGeneratedKeys();
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }
            }
            
            if (orderId == 0) {
                conn.rollback();
                return 0;
            }
            
            // 2. Insert Order Items
            try (PreparedStatement stmtItem = conn.prepareStatement(sqlItem)) {
                for (OrderItem item : order.getItems()) {
                    stmtItem.setInt(1, orderId);
                    stmtItem.setInt(2, item.getProductId());
                    stmtItem.setInt(3, item.getQuantity());
                    stmtItem.setBigDecimal(4, item.getUnitPrice());
                    stmtItem.setBigDecimal(5, item.getSubtotal());
                    stmtItem.addBatch();
                }
                stmtItem.executeBatch();
            }
            
            conn.commit(); // Transaction commit
            return orderId;
            
        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return 0;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, u.full_name, u.email FROM orders o JOIN users u ON o.user_id = u.id ORDER BY o.order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Order order = extractOrder(rs);
                User user = new User();
                user.setId(rs.getInt("user_id"));
                user.setFullName(rs.getString("full_name"));
                user.setEmail(rs.getString("email"));
                order.setUser(user);
                list.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(extractOrder(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Order getOrderById(int id) {
        Order order = null;
        String sqlOrder = "SELECT o.*, u.full_name, u.email, u.phone, u.address FROM orders o JOIN users u ON o.user_id = u.id WHERE o.id = ?";
        String sqlItems = "SELECT oi.*, p.name as product_name, p.image_url FROM order_items oi JOIN products p ON oi.product_id = p.id WHERE oi.order_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmtOrder = conn.prepareStatement(sqlOrder);
             PreparedStatement stmtItems = conn.prepareStatement(sqlItems)) {
            
            stmtOrder.setInt(1, id);
            ResultSet rsOrder = stmtOrder.executeQuery();
            if (rsOrder.next()) {
                order = extractOrder(rsOrder);
                User user = new User();
                user.setId(rsOrder.getInt("user_id"));
                user.setFullName(rsOrder.getString("full_name"));
                user.setEmail(rsOrder.getString("email"));
                user.setPhone(rsOrder.getString("phone"));
                user.setAddress(rsOrder.getString("address"));
                order.setUser(user);
                
                // Get Items
                List<OrderItem> items = new ArrayList<>();
                stmtItems.setInt(1, id);
                ResultSet rsItems = stmtItems.executeQuery();
                while (rsItems.next()) {
                    OrderItem item = new OrderItem();
                    item.setId(rsItems.getInt("id"));
                    item.setOrderId(rsItems.getInt("order_id"));
                    item.setProductId(rsItems.getInt("product_id"));
                    item.setQuantity(rsItems.getInt("quantity"));
                    item.setUnitPrice(rsItems.getBigDecimal("unit_price"));
                    item.setSubtotal(rsItems.getBigDecimal("subtotal"));
                    
                    Product product = new Product();
                    product.setId(rsItems.getInt("product_id"));
                    product.setName(rsItems.getString("product_name"));
                    product.setImageUrl(rsItems.getString("image_url"));
                    item.setProduct(product);
                    
                    items.add(item);
                }
                order.setItems(items);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return order;
    }

    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, orderId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Order extractOrder(ResultSet rs) throws SQLException {
        Order order = new Order();
        order.setId(rs.getInt("id"));
        order.setUserId(rs.getInt("user_id"));
        order.setOrderDate(rs.getTimestamp("order_date"));
        order.setTotalAmount(rs.getBigDecimal("total_amount"));
        order.setStatus(rs.getString("status"));
        return order;
    }
}
