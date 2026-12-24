# 🍔 ZyberBite — Online Food Ordering System (OFOS)

A Java web application for the **Higher Diploma in Software Engineering** SRS project.
Built with **Servlets + JSP + Hibernate + MySQL**, deployed on **Tomcat 9**, with **Stripe** payments
and a **Fetch API / JSON** frontend for cart actions.

> 📖 Full step-by-step setup instructions are in **[SETUP_GUIDE.md](SETUP_GUIDE.md)**.

## Quick start
```bash
# 1. Create DB (in MySQL Workbench, run): db/zyberbite_schema.sql
# 2. Edit DB credentials in: src/main/resources/hibernate.cfg.xml
# 3. Build:
mvn clean package
# 4. Deploy target/zyberbite.war to <TOMCAT9>/webapps/ and start Tomcat
# 5. Open:
http://localhost:8080/zyberbite/
```

## Demo logins
- **Admin:** `admin@zyberbite.com` / `Admin@123`
- **Customer:** sign up, then verify via the link printed in the Tomcat console (demo email mode).

## Features
Sign In · Sign Up · Email Verification · Home · Basic & Advanced Search · Single Item View ·
Session + DB Cart · Checkout · Stripe Payment / COD · Order History · Pagination ·
Admin product & image upload · Sales Reports · User management · Role-based access control.

## Tech
Java 11 · Maven · Servlet/JSP (JSTL) · Hibernate 5.6 · MySQL 8 · Tomcat 9 · Stripe · BCrypt · Gson.
