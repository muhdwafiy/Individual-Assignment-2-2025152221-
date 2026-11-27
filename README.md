# CSC584 Individual Assignment 2 - Student Profile Management System

## Description
A web-based Student Profile Management System that allows users to submit personal profile information (Name, Student ID, Programme, Email, Hobbies, Self-Introduction) using an HTML form.

The submitted information is processed by a Java Servlet, stored in an Apache Derby database using JDBC, and displayed on a JSP page.

Users can also search for student profiles by Student ID and view all stored profiles.

**Data flow:** HTML Form → Java Servlet → JavaBean → JDBC → Derby Database → JSP

## Technologies Used
- HTML5 and CSS3
- Bootstrap 5.3.3
- Java Servlet
- JavaBean
- JavaServer Pages (JSP)
- JDBC
- Apache Derby Database
- JavaScript
- NetBeans IDE 8.2
- GlassFish Server 4.1.1
- JDK 8

## Features
- Submit personal profile information.
- Save student profiles into the database.
- Display submitted profile information.
- View all student profiles.
- Search student profiles by Student ID.
- Display a message when no matching profile is found.
- Print student profile information.

## Database Information
- Database Name: StudentProfilesDB
- Table Name: Profile
- Database Username: app
- Database Password: app
- Database Port: 1527

The `database.sql` file contains the SQL statements to create the Profile table and insert sample data.

## How to Run
1. Install JDK 8 and NetBeans IDE 8.2 (Java EE version).
2. Install and configure GlassFish Server 4.1.1.
3. Clone this repository:

   `git clone https://github.com/muhdwafiy/Individual-Assignment-2-2025152221-.git`
   
5. Open NetBeans → File → Open Project → select the project folder.
6. Start the Java DB Server.
7. Make sure the `StudentProfilesDB` database is available.
8. Right-click the project → Clean and Build.
9. Right-click the project → Run.
10. The browser opens the Personal Profile Form.
11. Fill in the profile information and click Submit.
12. Use View All Student Profiles to view stored records or search using Student ID.

## Screenshots

### Form
![Form](screenshots/form.png)

### Submitted Profile
![Submitted Profile](screenshots/result.png)

### All Student Profiles
![All Student Profiles](screenshots/show_all_profile.png)

### Search by Student ID
![Search by Student ID](screenshots/search-student.png)

### Validation on Search by Student ID
![Validation on Search by Student ID](screenshots/validation.png)


## Author
- Name: Muhammad Wafiy bin Mohd Nasir
- Student ID: 2025152221
- Programme: CDCS240
- Course: CSC584
