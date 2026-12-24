# ZyberBite — Online Food Ordering System (OFOS)
### Full Setup & Build Guide — IntelliJ IDEA + MySQL Workbench + Tomcat 9

This is your complete final-year project, built to match your **SRS (ZyberBite / OFOS)** and your
required tools. The Node/React stack in the SRS text was replaced with the **Java stack you asked for**:

| Layer | Technology |
|-------|-----------|
| Language / Build | Java 11, Maven (`pom.xml`) |
| Web | **Servlets + JSP (JSTL)** |
| ORM | **Hibernate 5.6** |
| Database | **MySQL 8** (MySQL Workbench) |
| Server | **Apache Tomcat 9** |
| Frontend calls | **Fetch API + JSON** (cart actions) |
| Payment | **Stripe** (test mode) |
| Security | BCrypt passwords, email verification, account lockout, role-based access |

> ✅ The Java code in this project has been **compiled and verified** against the exact dependency
> versions in `pom.xml` (0 errors), and packaged into a valid deployable WAR.

---

## 1. What features are implemented (mapped to your Notepad + SRS)

| Requirement (your list) | Where it lives |
|--------------------------|----------------|
| **Sign In** | `LoginServlet` → `login.jsp` |
| **Sign Up** | `SignUpServlet` → `signup.jsp` |
| **Verification Mail Sending** | `EmailUtil` + `VerifyServlet` (`/verify?token=...`) |
| **Home** | `HomeServlet` → `home.jsp` |
| **Basic Search** | `HomeServlet` (`?q=keyword`) |
| **Advance Search** | `HomeServlet` (category + price range + sort) |
| **Single Item View** | `ItemServlet` → `item.jsp` |
| **Cart (Session cart & DB cart)** | `CartServlet` (session map for guests, `cart_items` table for users) |
| **Checkout** | `CheckoutServlet` → `checkout.jsp` |
| **Report** | `AdminServlet` → `admin_report.jsp` |
| **Pagination** | `HomeServlet` (`PAGE_SIZE = 6`) |
| **Payment Gateway** | Stripe via `CheckoutServlet` + `OrderSuccessServlet` |
| **Admin Part (product/image upload)** | `AdminServlet` (`@MultipartConfig`) → `admin.jsp` |
| **Hibernate** | `HibernateUtil`, `hibernate.cfg.xml`, all `*Dao` classes |
| **Fetch API / JSON** | `assets/js/cart.js`, `JsonUtil` |

---

## 2. Prerequisites — install these first

1. **JDK 11** (or 17). Verify: `java -version`
2. **Apache Tomcat 9.0.x** — download from https://tomcat.apache.org/download-90.cgi
   *(Tomcat 9 uses the `javax.*` servlet namespace, which is why this project uses Hibernate 5 / javax,
   NOT Tomcat 10 which needs `jakarta.*`.)*
3. **MySQL Server 8** + **MySQL Workbench** — https://dev.mysql.com/downloads/
4. **IntelliJ IDEA** (Community works, but the bundled Tomcat run config is an **Ultimate** feature —
   see Section 6 for the Community workaround).
5. **Maven** (IntelliJ bundles it).

---

## 3. Create the database (MySQL Workbench)

1. Open **MySQL Workbench** → connect to your local MySQL instance.
2. **File → Open SQL Script** → choose `db/zyberbite_schema.sql`.
3. Click the **⚡ Execute** (lightning) button.
4. This creates the `zyberbite` database, all tables, and seed data including:
   - **Admin login:** `admin@zyberbite.com` / `Admin@123`
   - 5 categories and 5 sample food items.

> If you prefer Hibernate to auto-create tables instead, the SQL script is optional —
> `hibernate.cfg.xml` is set to `hbm2ddl.auto = update`. But running the script is recommended
> because it inserts the admin user and sample data.

---

## 4. Configure the database connection

Open **`src/main/resources/hibernate.cfg.xml`** and edit these two lines to match your MySQL:

```xml
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">root</property>   <!-- your MySQL password -->
```

The URL is already `jdbc:mysql://localhost:3306/zyberbite`.

---

## 5. Open the project in IntelliJ IDEA

1. **File → Open** → select the **`zyberbite`** folder (the one containing `pom.xml`).
2. IntelliJ detects Maven and downloads all dependencies automatically (needs internet the first time).
3. If asked, set **Project SDK** to JDK 11 (File → Project Structure → Project).
4. Wait for the bottom status bar to finish indexing & importing Maven.

---

## 6. Run on Tomcat 9

### Option A — IntelliJ IDEA **Ultimate** (easiest)
1. **Run → Edit Configurations → + → Tomcat Server → Local**.
2. **Application server:** click *Configure* → point to your Tomcat 9 install folder.
3. Go to the **Deployment** tab → **+ → Artifact** → choose **`zyberbite:war exploded`**.
4. Set **Application context** to `/zyberbite`.
5. Click **Run ▶**. Browser opens at `http://localhost:8080/zyberbite/`.

### Option B — IntelliJ **Community** / no IDE plugin (build WAR + drop in Tomcat)
1. In a terminal in the project folder, run:
   ```bash
   mvn clean package
   ```
   This produces **`target/zyberbite.war`**.
2. Copy `target/zyberbite.war` into **`<TOMCAT_HOME>/webapps/`**.
3. Start Tomcat:
   - Windows: `bin\startup.bat`
   - Linux/Mac: `bin/startup.sh`
4. Open **`http://localhost:8080/zyberbite/`**.

---

## 7. Configure email verification (optional but in the SRS)

Open **`src/main/java/com/zyberbite/util/EmailUtil.java`**.

- **Demo mode (default):** `DEMO_MODE = true` → the verification link is **printed to the Tomcat console**
  instead of being emailed. Copy that link into your browser to verify the account. Great for demos.
- **Real email:** set `DEMO_MODE = false`, then set `FROM` to your Gmail and `APP_PASSWORD` to a
  **Gmail App Password** (https://myaccount.google.com/apppasswords — requires 2FA on).

---

## 8. Configure Stripe payment (test mode)

1. Create a free Stripe account → https://dashboard.stripe.com/test/apikeys
2. Copy your **test** keys (`pk_test_...` and `sk_test_...`).
3. Set them as environment variables (recommended) **or** edit
   `src/main/java/com/zyberbite/util/StripeConfig.java`:
   ```java
   public static final String SECRET_KEY = "sk_test_xxxxxxxx";
   public static final String PUBLISHABLE_KEY = "pk_test_xxxxxxxx";
   ```
   To set env vars in IntelliJ: Run config → **Environment variables** →
   `STRIPE_SECRET_KEY=sk_test_...;STRIPE_PUBLISHABLE_KEY=pk_test_...`
4. At checkout choose **Card (Stripe)**, then on the Stripe page use the test card:
   **4242 4242 4242 4242**, any future expiry, any CVC, any ZIP.
5. After paying you're redirected back, the order is marked **PAID**, and the cart clears.

> Note: Stripe test mode uses **USD**. The store *displays* prices as "Rs." but the Stripe charge is in
> USD test currency — fine for a demo. To use real LKR you'd switch `CURRENCY` and go live.
> You can also just pick **Cash on Delivery** to skip Stripe entirely.

---

## 9. How to demo / test the full flow

1. Go to `http://localhost:8080/zyberbite/` → you land on **Home** with sample food.
2. **Sign Up** a new customer → check the Tomcat console for the **verification link** → open it.
3. **Sign In** with that account.
4. Use **Basic Search** (type in the box) and **Advanced Search** (category + price + sort).
5. Click an item → **Single Item View** → **Add to Cart** (uses Fetch API; cart badge updates live).
6. Open **Cart** → change quantities / remove (DB cart, persists across logins).
7. **Checkout** → enter address → pay with Stripe test card or COD → **Order Confirmed** page.
8. **My Orders** shows your order history.
9. Sign in as **admin@zyberbite.com / Admin@123** → **Admin**:
   - Add a food item **with an image upload**.
   - **Reports** page → revenue, order count, all orders (Ctrl+P to export PDF).
   - **Users** page → manage customers.

---

## 10. Project structure

```
zyberbite/
├── pom.xml                         Maven build + dependencies
├── db/zyberbite_schema.sql         MySQL schema + seed data
├── SETUP_GUIDE.md                  (this file)
├── README.md
└── src/main/
    ├── resources/hibernate.cfg.xml DB connection + entity mappings
    ├── java/com/zyberbite/
    │   ├── model/      User, Restaurant, Category, FoodItem, Order, OrderItem, CartItem
    │   ├── dao/        UserDao, FoodItemDao, CategoryDao, CartDao, OrderDao
    │   ├── service/    (reserved for future business logic)
    │   ├── servlet/    Login, SignUp, Verify, Logout, Home, Item, Cart,
    │   │               Checkout, OrderSuccess, Orders, Admin
    │   ├── filter/     AuthFilter (protects checkout/orders)
    │   └── util/       HibernateUtil, PasswordUtil, EmailUtil, JsonUtil, StripeConfig
    └── webapp/
        ├── index.jsp
        ├── assets/css/style.css
        ├── assets/js/cart.js        (Fetch API)
        ├── assets/uploads/          (uploaded + sample images)
        └── WEB-INF/
            ├── web.xml
            └── views/*.jsp          (all pages)
```

---

## 11. Troubleshooting

| Problem | Fix |
|--------|-----|
| `ClassNotFoundException: javax.servlet...` | You're on **Tomcat 10**. Use **Tomcat 9** (javax namespace). |
| Hibernate `Unknown database 'zyberbite'` | Run `db/zyberbite_schema.sql` in Workbench first. |
| `Access denied for user 'root'` | Fix username/password in `hibernate.cfg.xml`. |
| Maven can't download deps | Check internet/proxy; in IntelliJ: *Reload All Maven Projects*. |
| Images don't show | They save to `webapp/assets/uploads/`. Use **war exploded** deployment so uploads persist; with a packaged WAR, uploaded files live inside Tomcat's temp dir. |
| Stripe error | Make sure you set a real `sk_test_...` key, or just use **Cash on Delivery**. |
| 404 on `/zyberbite/` | Check the **context path** matches your run config / WAR name. |

---

## 12. Notes for your report / viva

- **Architecture:** classic **MVC** — JSP (View), Servlets (Controller), DAO + Hibernate (Model/Persistence).
- **Security (from SRS):** BCrypt cost-12 password hashing, email verification before login,
  account lockout after 5 failed attempts (30 min), role-based access (`AuthFilter` + admin check),
  server-side input validation, Stripe handles card data (PCI scope reduced).
- **Session vs DB cart:** guests get an in-`HttpSession` cart; logged-in users get a persistent
  `cart_items` cart — directly satisfies the SRS "Session cart & db cart" requirement.
- **Fetch API/JSON:** cart add/update/remove/count are AJAX calls returning JSON (`cart.js` + `JsonUtil`).

Good luck with your submission! 🍔
