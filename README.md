# Student Registration Web Application

A simple Java web application for registering students and displaying the list of registered students.

## Features

- **Student Registration**: Register new students with their name, email, and academic year.
- **View All Students**: Display a list of all registered students in a table format.

## Technologies Used

- **Java**: Core programming language.
- **Servlets**: Handle HTTP requests and responses.
- **JSP (JavaServer Pages)**: For rendering dynamic web content.
- **MySQL**: Database for storing student information.
- **JDBC**: For database connectivity.
- **Tomcat**: Web server for deploying the application (or any Jakarta EE compatible server).

## Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── servlet/
│   │       ├── RegisterServlet.java  # Handles student registration
│   │       └── ShowAllServlet.java   # Handles displaying all students
│   └── webapp/
│       ├── register.jsp              # Registration form page
│       └── showall.jsp               # Page to display all students
WEB-INF/
└── web.xml                          # Servlet configuration
```

## Prerequisites

- Java Development Kit (JDK) 8 or higher (Java 8 is installed)
- Apache Tomcat 9 or higher (download from https://tomcat.apache.org/)
- MySQL Server (download from https://dev.mysql.com/downloads/mysql/)
- MySQL Connector/J (JDBC driver, download from https://dev.mysql.com/downloads/connector/j/)

## Database Setup

1. Install and start MySQL Server.

2. Create a MySQL database named `student_db`:
   ```sql
   CREATE DATABASE student_db;
   ```

3. Create a table named `students`:
   ```sql
   USE student_db;
   CREATE TABLE students (
       id INT AUTO_INCREMENT PRIMARY KEY,
       name VARCHAR(100) NOT NULL,
       email VARCHAR(100) NOT NULL UNIQUE,
       year INT NOT NULL
   );
   ```

3. Update the database connection details in the servlets if needed:
   - URL: `jdbc:mysql://localhost:3306/student_db`
   - Username: `root`
   - Password: `password`

## Installation and Setup

1. **Clone or download the project** to your local machine.

2. **Set up the database** as described in the Database Setup section.

3. **Add MySQL Connector/J to your project**:
   - Download the MySQL Connector/J JAR file from the official MySQL website.
   - Place it in the `WEB-INF/lib` directory of your web application.

4. **Compile the project**:
   - Create the `WEB-INF/classes` directory if it doesn't exist.
   - Download servlet-api.jar (from Tomcat's lib directory or Maven central) and MySQL Connector/J JAR.
   - Compile the servlets using javac:
     ```
     javac -cp "path/to/servlet-api.jar;path/to/mysql-connector-java.jar" -d WEB-INF/classes src/main/java/servlet/*.java
     ```
   - Place the MySQL Connector/J JAR in `WEB-INF/lib`.

5. **Deploy to Tomcat**:
   - Copy the entire project directory to Tomcat's `webapps` directory.
   - Start Tomcat server.

6. **Access the application**:
   - Open a web browser and go to `http://localhost:8080/StudentApp/register.jsp` (adjust the port and context path as needed).



## API Endpoints

- `POST /register`: Registers a new student.
- `GET /show_all`: Retrieves and displays all registered students.

## Notes

- The application uses basic JDBC for database operations without connection pooling.
- Error handling is minimal; in a production environment, consider adding proper exception handling and logging.
- The web.xml file contains servlet mappings; ensure the servlet class paths match your package structure (fixed to use `servlet` package).
- For security, consider implementing input validation and using prepared statements (already implemented) to prevent SQL injection.
- Fixed issues: Corrected servlet class paths in web.xml, removed duplicate code in ShowAllServlet.java, and fixed JSP filename case sensitivity.

## Contributing

Feel free to fork this project and submit pull requests for improvements.

## License

This project is open-source and available under the MIT License.