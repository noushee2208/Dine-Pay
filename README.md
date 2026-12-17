# 🍽️ Restaurant Billing System — Web App

A full-stack restaurant billing system with a **Java Spring Boot** REST API
and a modern **HTML / CSS / JavaScript** frontend.

---

## 🚀 How to Run

### Requirements
| Tool | Version | Download |
|------|---------|----------|
| Java JDK | 17+ | https://www.oracle.com/java/technologies/downloads/ |
| Apache Maven | 3.6+ | https://maven.apache.org/download.cgi |

### Option 1 — Double-click `run.bat` *(Full-Stack with Java Spring Boot)*
```
run.bat
```
Then open your browser at **http://localhost:8080**

### Option 2 — Instant Frontend Preview (Double-click `open_in_browser.bat`)
```
open_in_browser.bat
```
Opens the 7-step website immediately in your browser with built-in client fallback calculations.

### Option 3 — Command line (Maven)
```bash
mvn spring-boot:run
```
Then open **http://localhost:8080**

### Option 4 — Build JAR then run
```bash
mvn clean package -DskipTests
java -jar target/restaurant-billing-webapp-1.0.0.jar
```

---

## 📁 Project Structure

```
RestaurantBillingWebApp/
├── src/
│   └── main/
│       ├── java/com/restaurant/
│       │   ├── RestaurantApplication.java     ← Spring Boot entry point
│       │   ├── controller/
│       │   │   ├── MenuController.java         ← GET  /api/menu
│       │   │   └── BillingController.java      ← POST /api/bill/calculate
│       │   │                                      POST /api/feedback
│       │   ├── model/
│       │   │   ├── MenuItem.java
│       │   │   ├── OrderItem.java
│       │   │   ├── BillRequest.java
│       │   │   ├── BillResponse.java
│       │   │   └── FeedbackRequest.java
│       │   └── service/
│       │       ├── MenuService.java            ← In-memory menu
│       │       └── BillingService.java         ← Bill calculation logic
│       └── resources/
│           ├── application.properties
│           └── static/                         ← Served by Spring Boot
│               ├── index.html                  ← 7-step SPA
│               ├── css/style.css
│               └── js/app.js
├── pom.xml
├── run.bat
└── README.md
```

---

## 🔗 REST API

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET`  | `/api/menu` | Returns all menu items as JSON |
| `POST` | `/api/bill/calculate` | Accepts `BillRequest`, returns `BillResponse` |
| `POST` | `/api/feedback` | Accepts `FeedbackRequest`, logs and acknowledges |

---

## 🧭 7-Step User Flow

| Step | Screen | What happens |
|------|--------|-------------|
| 1 | **Setup** | Enter restaurant name & location |
| 2 | **Menu** | Browse Veg / Non-Veg items, add to cart |
| 3 | **Charges** | Set GST %, labour charge, extra charges — live preview |
| 4 | **Tip** | Choose None / 5% / 10% / 15% / Custom |
| 5 | **Payment** | Online (UPI / Card / Net Banking) or Offline (Cash / Card) |
| 6 | **Bill** | Full itemised receipt — printable |
| 7 | **Feedback** | Star rating (1–5) + written comment |

---

## ⭐ Features

- **Live charge preview** — charges update as you type
- **Smart cart** — add/remove items inline from menu cards
- **Tip calculator** — shows rupee amounts for each tip % option
- **Unique Bill ID** — each bill gets a UUID-based reference
- **Printable receipt** — clean print stylesheet included
- **Offline fallback menu** — app shows menu even if API is unreachable
- **New Order** button — resets everything for the next customer
