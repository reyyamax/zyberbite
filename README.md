# 🍔 ZyberBite — Online Food Ordering Web Application

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP & Servlets](https://img.shields.io/badge/JSP_%26_Servlets-007396?style=for-the-badge&logo=java&logoColor=white)
![Apache Tomcat](https://img.shields.io/badge/Apache_Tomcat_9-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)
![Hibernate](https://img.shields.io/badge/Hibernate-59666C?style=for-the-badge&logo=hibernate&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Stripe](https://img.shields.io/badge/Stripe-635BFF?style=for-the-badge&logo=stripe&logoColor=white)

**ZyberBite** (*"Good food, delivered with love"*) is a full-stack online food ordering web application built with **Java (Servlets & JSP)**, **Hibernate ORM**, **MySQL**, and **Apache Tomcat**. It features a clean, modern ordering storefront, category-based menu browsing, cart and checkout workflows, order confirmation & billing, Stripe payment integration, email verification, and an admin dashboard.

---

## 📸 Screenshots

| Home Page | Menu Page |
| :---: | :---: |
| ![Home Page](screenshots/home.png) | ![Menu Page](screenshots/menu.png) |

| Shopping Cart | Checkout |
| :---: | :---: |
| ![Shopping Cart](screenshots/cart.png) | ![Checkout](screenshots/checkout.png) |

| Order Confirmation | Bill / Receipt |
| :---: | :---: |
| ![Order Confirmation](screenshots/order%20confirm.png) | ![Bill Receipt](screenshots/bill.png) |

| Admin Dashboard |
| :---: |
| ![Admin Dashboard](screenshots/admin.png) |

---

## ✨ Key Features

- **Modern Storefront & Menu Browsing:** Responsive home page with search, craving categories (*Pizza, Burgers, Rice & Curry, Drinks, Desserts*), and featured dishes.
- **User Authentication & Verification:** Sign up, login, logout, password hashing (`jBCrypt`), and email verification (`JavaMail`).
- **Shopping Cart & Checkout:** Persistent cart management, quantity updates, delivery details, and checkout flow.
- **Order Confirmation & Billing:** Instant order confirmation view, order status tracking, and printable/downloadable bill receipts.
- **Payment Integration:** Integrated with **Stripe** (`stripe-java`) alongside Cash on Delivery support.
- **Admin Dashboard:** Manage menu items, categories, users, and view order reports.

---

## 🛠️ Tech Stack

- **Backend:** Java, Javax Servlets, JSP, JSTL, Hibernate ORM, MVC & DAO Pattern
- **Database:** MySQL 8
- **Frontend:** HTML5, CSS3, JavaScript
- **Integrations:** Stripe API, JavaMail API, Gson, BCrypt
- **Server & Build:** Apache Tomcat 9, Maven (`pom.xml`)

---

## 📁 Project Structure

```text
zyberbite/
├── db/                          # SQL database schema / seed files
├── screenshots/                 # Application UI screenshots
├── src/
│   └── main/
│       ├── java/com/zyberbite/
│       │   ├── dao/             # CartDao, CategoryDao, FoodItemDao, OrderDao, UserDao
│       │   ├── filter/          # AuthFilter
│       │   ├── model/           # Entity models (User, FoodItem, Order, CartItem, etc.)
│       │   ├── servlet/         # Controllers (Home, Cart, Checkout, Order, Admin, Payment)
│       │   └── util/            # HibernateUtil, EmailUtil, PasswordUtil, StripeConfig
│       ├── resources/           # hibernate.cfg.xml & configuration
│       └── webapp/
│           ├── WEB-INF/views/   # JSP pages (home, login, cart, checkout, orders, admin)
│           └── assets/          # CSS, JS, and food images
├── pom.xml
└── SETUP_GUIDE.md
