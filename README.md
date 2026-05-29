# E-Commerce Portal

**E-Commerce Portal**, a robust and scalable web application built with a pure Java-based MVC architecture. This project serves as a comprehensive demonstration of core Java Web technologies, providing a seamless shopping experience for users and a powerful management interface for administrators.

## Table of Contents

- [Features](#features)
- [Technologies Used](#technologies-used)
- [Architecture](#architecture)
- [Database Design](#database-design)
- [Installation & Execution](#installation--execution)
- [Challenges & Solutions](#challenges--solutions)
- [Conclusion](#conclusion)

## Features

### For Users (Customers)

- **Multi-language Support:** Easily switch between English (EN) and Turkish (TR) via the navigation bar.
- **Product Catalog:** Browse products seamlessly with dynamic category filters.
- **Shopping Cart:** Add, remove, and update product quantities in the cart with dynamic subtotal calculations.
- **Secure Authentication:** Register and login securely with hashed passwords.
- **Checkout & Order History:** Place orders easily and track order history and statuses directly from the profile.

### For Administrators

- **Dashboard Analytics:** View real-time statistics (total products, orders, categories, users) in a modern tile-based dashboard.
- **Category Management:** Create, edit, and toggle active/passive states for product categories.
- **Product Management:** Manage the product catalog, including stock, pricing, image URLs, and assignments to specific categories.
- **Order Management:** View incoming orders, check detailed customer/item summaries, and update order statuses (Pending, Processing, Shipped, Completed, Canceled).

## Technologies Used

- **Backend:** Java 11, Java Servlets, JDBC
- **Frontend:** HTML5, CSS3, Bootstrap 5, JSP, JSTL, Custom UI (CSS Variables)
- **Database:** MySQL 8.x
- **Server:** Apache Tomcat 9
- **Build Tool:** Maven

## Architecture

The application strictly adheres to the **Model-View-Controller (MVC)** design pattern to ensure a clean separation of concerns, scalability, and maintainability:

- **Model:**
- **Java Beans** (`User`, `Product`, `Category`, `Order`, `OrderItem`, `CartItem`) encapsulate the domain data.
- **Data Access Objects (DAOs)** (`UserDAO`, `ProductDAO`, etc.) handle all database interactions, utilizing JDBC and `PreparedStatement` to securely query data and prevent SQL injection.

- **View:**
- **JSP Pages** handle the presentation layer, located securely within the `webapp` directory.
- **JSTL** (`<c:forEach>`, `<c:if>`, `<fmt:message>`) is extensively used for dynamic rendering and internationalization (i18n).

- **Controller:**
- **Servlets** (`HomeServlet`, `ProductServlet`, `CartServlet`, `OrderServlet`, etc.) act as the orchestrators. They intercept HTTP requests, extract parameters, invoke DAOs, and forward data to the appropriate JSP views via the Request Dispatcher.

## Database Design

The relational database (`ecommerce_db`) consists of five primary tables connected via foreign keys ensuring referential integrity:

1. **`users`:** Stores user credentials, contact info, and role (`USER` or `ADMIN`). Passwords are securely hashed.
2. **`categories`:** Stores product categories. Features an `is_active` flag for soft deletion logic.
3. **`products`:** Stores product metadata (name, price, stock, image). Linked to `categories` via `category_id`.
4. **`orders`:** Stores the transaction summaries and total amounts. Linked to `users` via `user_id`.
5. **`order_items`:** Stores individual items bought in a specific order. Linked to `orders` (`order_id`) and `products` (`product_id`).

## Installation & Execution

Follow these steps to set up the project on your local development environment.

### Prerequisites

- JDK 11 or higher
- Apache Tomcat 9.x
- MySQL 8.x
- Maven 3.6+
- IntelliJ IDEA (Ultimate recommended) or Eclipse IDE for Enterprise Java

### Step-by-Step Guide

1. **Clone the Repository:**

```bash
git clone https://github.com/salihefeserit/ecommerce-portal.git

cd ecommerce-portal
```

2. **Database Setup:**

- Open your MySQL client (e.g., MySQL Workbench).
- Create the database by executing: `CREATE DATABASE ecommerce_db;`
- Run the SQL script located at `src/main/resources/schema.sql` to generate the tables and insert mock data.
- Open `src/main/java/com/ecommerce/util/DBConnection.java` and update the connection credentials (`DB_USER`, `DB_PASSWORD`) to match your local MySQL setup.

2. **Build the Project:**

```bash
mvn clean install
```

4. **Deploy to Tomcat:**

- Add the project as an exploded WAR artifact to your Apache Tomcat server configuration in your IDE.
- Set the Application Context to `/` (or update navigation links accordingly if using a different context path).

4. **Run the Application:**

- Start the Tomcat server.
- Open your browser and navigate to: `http://localhost:8080/home`

> **Note:** You can log in using the default admin credentials provided in your SQL dump to access the Admin Panel at `/admin/dashboard`.

## Challenges & Solutions

- **State Management:** Maintaining a persistent shopping cart for guest and logged-in users required a robust implementation of the HTTP Session API. The `Cart` object dynamically recalculates subtotals and syncs to the session state on every interaction.

- **Relational Integrity:** When an admin deletes a category that contains products, database constraints prevent deletion. The solution was implementing a "soft delete" (setting `is_active = false`) for categories, allowing historical data to remain intact without breaking SQL constraints.

- **Security & Authorization:** Protecting the admin panel from unauthorized access was achieved by implementing a Servlet `Filter` (`AdminAuthFilter`) that intercepts requests to `/admin/*`, validates the session role, and redirects unauthorized users to the login page immediately.

- **Internationalization (i18n):** Hardcoded text was extracted into `messages_en.properties` and `messages_tr.properties` resource bundles. The language preference is stored in the user's session and toggled seamlessly via the `LanguageServlet`.

## Conclusion

This project successfully implements a foundational, full-stack e-commerce portal utilizing pure Java Web technologies (Servlets, JSP, JSTL) without relying on abstract frameworks like Spring Boot or Hibernate. It effectively demonstrates low-level HTTP handling, session lifecycle management, secure database communication, and premium frontend UI integration.