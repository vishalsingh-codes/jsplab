# Student Management System

The Student Management System is a web-based application developed using Java Server Pages (JSP), JDBC, and MySQL. It helps administrators manage student records efficiently, including adding, viewing, searching, and deleting student information.
# Project members
  1.Shivam Chaubey
  2.Vishal singh
  3.Sakshi Srivastava
  4.Ravina Gupta
# Project supervisor
  Mr. Tej Bahadur Sir
## Features
* User login & logout
* Add,delete,view and search student detail
* grade calculation & session management
* Error handling

## Tech Stack
* **Frontend:** HTML, CSS & JavaScript
* **Backend:** Java, JSP & JDBC
* **Database:** MySQL
* **Server:** Apache Tomcat 11
* **IDE:** Visual Studio Code

## Prerequisites
Before running this project, install:
* Tools:JDK 21, Apache Tomcat 11,MySQl Connector/j, VS code & Web beowser(Chromo,edge,etc.)
* Database: MySQL 8.0+

## Installation & Setup
1.## Installation & Setup
1. **Clone the repository:**
   ```bash
   git clone [https://github.com/vishalsingh-codes/jsplab.git](https://github.com/vishalsingh-codes/jsplab.git)
   cd jsplab
2. **Configure the database / environment:**
   * Create a database named `college` and the `students` table (or import `schema.sql`):
     ```sql
     CREATE DATABASE college;
     USE college;

     CREATE TABLE students (
       id INT AUTO_INCREMENT PRIMARY KEY,
       name VARCHAR(100),
       course VARCHAR(100),
       marks DOUBLE
     );
     ```
   * **Configure Database Connection:** Update your JDBC connection details in your JSP database configuration files:
     ```java
     String url = "jdbc:mysql://localhost:3306/college";
     String username = "root";
     String password = "YOUR_PASSWORD";
     ```
   * Make sure MySQL Connector/J (`.jar`) is placed inside `WEB-INF/lib/` (or Tomcat's `lib/` folder).

3. **Run the application:**
  * Copy the `jsplab` folder into your Apache Tomcat `webapps/` directory.
   * Start the Tomcat server (`startup.bat` on Windows):
     ```bash
     cd C:\apache-tomcat-11.0\bin
     startup.bat
     ```
   * Open your browser and visit `http://localhost:8080/jsplab/login.html`.

## Usage
1. Open the application in your browser.
2. Log in using administrator credentials.
3. Add new student details.
4. View all student records.
5. Search for a particular student.
6. Delete student records when required.
7. Log out after completing your work.


## License
Distributed under the MIT License. See `LICENSE` for more information.