🎓 Student Registration Web App

A simple Java Servlet–based web application that allows users to register students and view all registered students in a table.

✨ Features

Register students with Name, Email, and Year

View all registered students in a clean HTML table

Data stored securely in MySQL database

🛠 Technologies Used

Java (JDK 8+)

Java Servlets & JSP

JDBC

MySQL

Apache Tomcat

📁 Project Structure
src/
├── main/
│   ├── java/servlet/
│   │   ├── RegisterServlet.java
│   │   └── ShowAllServlet.java
│   └── webapp/
│       ├── register.jsp
│       └── showall.jsp
└── WEB-INF/
    └── web.xml

🗄 Database Schema

Database: student_db
Table: students

Column	Type	Constraints
id	INT	Primary Key, Auto Increment
name	VARCHAR(100)	Not Null
email	VARCHAR(100)	Not Null, Unique
year	INT	Not Null
🚀 How to Run

Install MySQL and Apache Tomcat

Create the database and table

Add MySQL Connector/J to WEB-INF/lib

Deploy the project on Tomcat

Open in browser:

http://localhost:8080/StudentApp/register.jsp

📌 Endpoints

POST /register → Register a student

GET /show_all → View all students

## 📄 License

This project is licensed to  
**[Kebek G.](https://github.com/yahwe388-droid/AP_PROJECT)**
