# Java Social Media Web Application

A full-stack, database-driven social media web application developed as a collaborative Computer Science academic project at the University of Santo Tomas in 2025.

The application implements core social networking functionalities, including account management, user authentication, personalized feeds, post management, following relationships, and role-based administrative features.

## Project Overview

This project demonstrates the integration of server-side Java programming, dynamic web interfaces, relational database management, and web application development.

It utilizes Java Servlets to process HTTP requests, JavaServer Pages (JSP) to render dynamic content, and JDBC to interact with a MySQL database.

## Features

### User Features

- User registration, login, and logout
- Session-based authentication
- Personal user profiles
- Creation and deletion of text posts
- Follow and unfollow other users
- Personalized feed displaying posts from followed users
- Help and support interface

### Administrative Features

- Role-based account management
- User, administrator, and super administrator roles
- Administrative dashboard
- Creation, modification, and deletion of user accounts
- User information management

## Technology Stack

| Component | Technology |
|---|---|
| Programming Language | Java 8 |
| Backend | Java Servlets, Java EE 8 |
| Frontend | JSP, HTML, CSS |
| Database | MySQL |
| Database Connectivity | JDBC, MySQL Connector/J |
| Build Tool | Apache Maven |
| Application Server | GlassFish |
| Version Control | Git, GitHub |

## Application Architecture

The application consists of three primary components:

- **Presentation:** JSP pages, HTML, and CSS for user interaction and dynamic content rendering.
- **Application Logic:** Java Servlets for request processing, authentication, account management, and social networking operations.
- **Data Persistence:** MySQL and JDBC for storing and retrieving application data.

Database access is performed through a shared database connection utility.

## Project Structure

- `src/main/java/` — Java Servlets and application logic
- `src/main/java/connection/` — JDBC database connection utility
- `src/main/webapp/` — JSP pages, HTML, and CSS
- `src/main/webapp/WEB-INF/` — Web application and server configurations
- `src/main/resources/` — Application resources
- `SocialDB.sql` — Database schema and initial data
- `pom.xml` — Maven build and dependency configuration

## Database

The application uses a MySQL database named `SocialDB`, consisting of the following tables:

- `account` — User credentials and account roles
- `posts` — User-generated posts
- `follows` — Following relationships
- `messages` — User messages

The database initialization script is included in the repository as `SocialDB.sql`.

## Getting Started

### Prerequisites

- Java Development Kit 8
- Apache Maven
- MySQL Server
- Java EE 8-compatible application server, such as GlassFish

### Installation

1. Clone the repository:

   `git clone https://github.com/GoldenSpectrum/java-social-media-webapp.git`

2. Import `SocialDB.sql` into your local MySQL server.

3. Configure the database connection in `src/main/java/connection/DBConnection.java` according to your local MySQL configuration.

4. Build the application using Maven:

   `mvn clean package`

5. Deploy the generated WAR file from the `target/` directory to your application server.

6. Access the application through your web browser using the server's configured URL.

## My Contributions

As a member of the development team, I actively contributed across the application's development lifecycle, including:

- Frontend and backend development
- Java Servlet implementation
- Database design and SQL operations
- JDBC database integration
- Application feature development
- System integration, testing, and debugging

## Skills Demonstrated

- Full-stack web development
- Object-oriented programming
- Relational database design
- SQL and CRUD operations
- HTTP request and response handling
- Session management
- Server-side programming
- Software integration and debugging
- Collaborative software development

## Potential Improvements

- Password hashing and improved authentication security
- Externalized database configuration
- Database normalization
- Improved separation of presentation and business logic
- Enhanced input validation and error handling
- Automated application testing
- Improved user interface and responsiveness

## Project Status

- **Development Year:** 2025
- **Project Type:** Collaborative academic project
- **Status:** Completed academic prototype

This repository preserves the final web application as a standalone portfolio project. It is intended for educational and demonstration purposes rather than production deployment.
