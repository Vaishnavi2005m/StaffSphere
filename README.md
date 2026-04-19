# 🏫 StaffSphere — Faculty Management System

**"Your Faculty, Your Control"**

A **Java-based web application** built using Servlets, JSP, and MySQL to efficiently manage faculty records with full CRUD operations.

---

## 🚀 Features

* ➕ Add new faculty records
* 📋 View all faculty details
* 🔍 Search faculty by ID
* ✏️ Update faculty information
* ❌ Delete faculty records
* ⚠️ Custom error handling
* 📊 Simple dashboard interface

---

## 🛠️ Tech Stack

* **Backend:** Java , Servlets
* **Frontend:** JSP, HTML, CSS
* **Database:** MySQL
* **Server:** Apache Tomcat 9
* **IDE:** Eclipse Neon-3
* **Connectivity:** JDBC (MySQL Connector)

---

## 📸 Screenshots

### 🏠 Dashboard

![Dashboard](screenshots/dashboard.png)

### 📋 View All Faculty

![View All](screenshots/AllFaculty.png)

### ✏️ Staff Detail
![Update](screenshots/StaffDetail.png)

---

## ⚙️ Installation & Setup

### 🔹 Step 1: Database Setup

Run this in MySQL:

```sql
CREATE DATABASE staffsphere;

USE staffsphere;

CREATE TABLE staff (
    staff_id     INT PRIMARY KEY,
    staff_name   VARCHAR(100) NOT NULL,
    department   VARCHAR(100) NOT NULL,
    designation  VARCHAR(100) NOT NULL,
    salary       DOUBLE       NOT NULL,
    contact_no   VARCHAR(10)  NOT NULL
);
```

---

### 🔹 Step 2: Configure Database Connection

Edit file:

```
src/com/staffsphere/util/DBConnection.java
```

Update credentials:

```java
private static final String URL = "jdbc:mysql://localhost:3306/staffsphere";
private static final String USER = "root";
private static final String PASSWORD = "root";
```

---

### 🔹 Step 3: Import Project into Eclipse

1. Open Eclipse
2. File → Import → Existing Projects
3. Select project folder
4. Click Finish

---

### 🔹 Step 4: Add MySQL Connector

1. Download `mysql-connector-java-5.1.x.jar`
2. Place inside:

```
WebContent/WEB-INF/lib/
```

3. Right-click project → Build Path → Add JAR

---

### 🔹 Step 5: Configure Tomcat Server

1. Window → Preferences → Server → Runtime Environments
2. Add Apache Tomcat v9.0
3. Select installation folder

---

### 🔹 Step 6: Run Project

1. Right-click project
2. Run As → Run on Server
3. Select Tomcat

👉 Open in browser:

```
http://localhost:8080/StaffSphere/
```

---

## 🌐 URL Routes

| Function    | URL                                             |
| ----------- | ----------------------------------------------- |
| Dashboard   | `/StaffSphere/`                                 |
| View All    | `/StaffSphere/ViewAllServlet`                   |
| Add Faculty | `/StaffSphere/AddFacultyServlet`                |
| Find by ID  | `/StaffSphere/FindFacultyServlet?staffId=101`   |
| Update      | `/StaffSphere/UpdateFacultyServlet?staffId=101` |
| Delete      | `/StaffSphere/DeleteFacultyServlet?staffId=101` |

---

## 📁 Project Structure

```
StaffSphere/
 ├── src/
 │   ├── entity/
 │   ├── dao/
 │   ├── service/
 │   ├── servlet/
 │   └── util/
 │
 ├── WebContent/
 │   ├── *.jsp
 │   ├── css/
 │   └── WEB-INF/
 │
 └── web.xml
```

---

## 🔐 Key Concepts Implemented

* MVC Architecture (Servlet → Service → DAO → DB)
* JDBC Connectivity
* Exception Handling
* CRUD Operations
* Layered Design Pattern

---

## 🚀 Future Improvements

* Add authentication (Admin login system)
* Pagination for large data
* Search & filter functionality
* Responsive UI using Bootstrap
* REST API version

---

## 👩‍💻 Author

**Vaishnavi Mhaske**

* GitHub: https://github.com/Vaishnavi2005m


---
