# 🛒 Amazon Clone – E-Commerce Web Application

A Java-based E-Commerce Web Application inspired by Amazon, developed using **Java, Spring Boot, Spring MVC, JSP, and MySQL**. This project allows customers to register, log in, browse products, manage their shopping cart, place orders, and receive order confirmation emails.

## 🚀 Technologies Used

**Backend:**
- Java 22
- Spring Boot 4.0.10
- Spring MVC
- Spring Data JPA
- Hibernate
- Spring AOP
- JavaMailSender

**Frontend:**
- JSP (Java Server Pages)
- HTML
- CSS

**Database:**
- MySQL

**Build Tool:**
- Maven

## ✨ Features

### 1. Customer Registration
- New customers can create an account.
- Customer details are stored in the MySQL database.

### 2. Customer Login
- Registered customers can log in using their credentials.
- Session-based authentication is used to maintain customer login status.

### 3. Product Listing
- Displays available products from the database.
- Shows product details such as name, category, price, and image.

### 4. Shopping Cart
- Customers can add products to their shopping cart.
- Cart information is maintained using HTTP sessions.
- Customers can view their cart items.

### 5. Order Placement
- Customers can place orders from their shopping cart.
- Order confirmation is sent through email.

### 6. Login Protection using Spring AOP
- Spring AOP is used to check customer login status.
- Restricted pages require customers to log in before accessing them.

## 🏗️ Project Architecture

The project follows a layered architecture:

```text
Amazon Clone
    |
    |--- Controller Layer
    |       |--- AmazonController
    |       |--- CustomerController
    |       |--- ProductController
    |       |--- OrderController
    |
    |--- Service Layer
    |       |--- Business Logic
    |
    |--- Repository Layer
    |       |--- Database Operations
    |
    |--- Entity Layer
    |       |--- Customer
    |       |--- Product
    |
    |--- JSP Views
            |--- Home
            |--- Login
            |--- Register
            |--- Products
            |--- Cart
```

## 🗄️ Database

MySQL is used to store customer and product information.

**Customer Entity**
- id
- name
- email
- password

**Product Entity**
- id
- productname
- category
- price
- imagepath

## ⚙️ How to Run the Project

Follow these steps to run the project on your local machine.

**Step 1: Clone the Repository**

```bash
git clone https://github.com/Yugjadhao/Amazon.git
```

**Step 2: Open the Project**

Open the cloned project in Eclipse, Spring Tool Suite, or IntelliJ IDEA.

**Step 3: Configure MySQL**

Create a MySQL database and configure your database credentials in `application.properties`.

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/amazon
spring.datasource.username=YOUR_USERNAME
spring.datasource.password=YOUR_PASSWORD

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

**Step 4: Configure Email**

Configure your email SMTP settings in `application.properties` to enable order confirmation emails.

**Step 5: Run the Application**

Run the Spring Boot main application class.

Alternatively, use Maven:

```bash
mvn spring-boot:run
```

**Step 6: Open in Browser**

```text
http://localhost:8080/
```

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

- Java programming and Object-Oriented Programming.
- Developing web applications using Spring Boot and Spring MVC.
- Implementing CRUD operations using Spring Data JPA and Hibernate.
- Connecting Java applications with MySQL.
- Managing HTTP sessions.
- Implementing authentication checks using Spring AOP.
- Integrating email functionality using JavaMailSender.
- Understanding layered application architecture.

## 👨‍💻 Developer

**Yug Jadhao**

B.Tech – Information Technology

GitHub: [Yugjadhao](https://github.com/Yugjadhao)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.
