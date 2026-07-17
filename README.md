# JavaFX Library Management System

A desktop library management application developed in **Java**, featuring a **JavaFX** graphical user interface and **MySQL** database integration. The project demonstrates object-oriented programming principles, database connectivity, and desktop application development using Java technologies.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Database Setup](#database-setup)
- [Running the Application](#running-the-application)
- [Project Structure](#project-structure)
- [Future Enhancements](#future-enhancements)
- [Learning Outcomes](#learning-outcomes)
- [License](#license)

---

# Overview

The JavaFX Library Management System is a desktop application designed to demonstrate the integration of a graphical user interface, relational database management, and object-oriented software design.

The application serves as a foundation for managing a library system and can be extended with additional functionality such as:

- Book management
- User management
- Borrowing and return tracking
- Authentication and authorization
- Reporting and analytics

This project was developed as part of academic coursework and showcases core software engineering concepts including UI development, database integration, and maintainable application architecture.

---

# Features

## JavaFX User Interface

- User-friendly graphical interface built with JavaFX
- FXML-based layout structure
- Controller-driven event handling
- Separation of View, Controller, and Model layers

## Database Integration

- MySQL database connectivity through JDBC
- Centralized database connection management
- Foundation for CRUD operations
- Structured relational data storage

## Modular Architecture

- Organized source code structure
- Separation of concerns across application layers
- Maintainable and extensible codebase
- Suitable for future migration to Maven or Gradle

## Desktop Application Development

- Native Java desktop application
- Cross-platform compatibility
- Lightweight deployment model
- Easy integration with external databases

---

# Technology Stack

| Technology | Purpose |
|------------|---------|
| Java 8+ | Core programming language |
| JavaFX | Desktop graphical user interface |
| FXML | UI layout definition |
| MySQL | Relational database |
| JDBC | Database connectivity |
| NetBeans | Development environment |
| Apache Ant | Build automation |
| mysql-connector-j | MySQL JDBC driver |

---

# Architecture

The application follows a layered architecture that separates user interface logic from business and data access functionality.

## Core Components

### User Interface Layer

- JavaFX Views
- FXML Layout Files
- Event-driven interactions

### Controller Layer

- Handles user actions
- Manages communication between UI and application logic
- Updates views and processes input

### Data Layer

- MySQL database integration
- JDBC connectivity
- Centralized database connection management

---

# Prerequisites

Before running the project, ensure the following software is installed:

- Java JDK 8 or newer
- JavaFX SDK (if not bundled with your JDK)
- MySQL Server
- NetBeans IDE (recommended)

Verify installations:

```bash
java -version
mysql --version
```

---

# Installation

## Clone the Repository

```bash
git clone <repository-url>
cd biblioteka-project
```

## Open the Project

Import the project into NetBeans:

```text
File → Open Project
```

Select the project root directory.

---

# Database Setup

## Create the Database

```sql
CREATE DATABASE biblioteka;
```

## Import the SQL Script

Import the provided database script:

```text
database/database.sql
```

Using MySQL command line:

```bash
mysql -u root -p biblioteka < database/database.sql
```

---

## Configure Database Connection

Open:

```text
src/biblioteka1/veza.java
```

Update your local database credentials:

```java
String url = "jdbc:mysql://localhost:3306/biblioteka";
String user = "root";
String pass = "password";
```

---

# Running the Application

## Build the Project

Within NetBeans:

```text
Run → Clean and Build Project
```

## Launch the Application

```text
Run → Run Project
```

Alternatively, execute the generated JAR file located in:

```text
dist/
```

if the build process creates one.

---

# Project Structure

```text
biblioteka-project/
│
├── build.xml
├── manifest.mf
├── .gitignore
├── README.md
│
├── nbproject/
│   ├── project.properties
│   ├── project.xml
│   ├── genfiles.properties
│   ├── jfx-impl.xml
│   └── configs/
│
├── src/
│   └── biblioteka1/
│       ├── Biblioteka1.java
│       ├── FXMLDocument.fxml
│       ├── FXMLDocumentController.java
│       ├── kartica.java
│       └── veza.java
│
└── database/
    └── database.sql
```

---

# Future Enhancements

Potential improvements for future development include:

- Full CRUD functionality for books
- Member management system
- Borrowing and return tracking
- User authentication and authorization
- Search and filtering capabilities
- Reporting and analytics dashboards
- Migration to Maven or Gradle
- Modernized JavaFX styling with CSS
- Enhanced exception handling and validation

---

# Learning Outcomes

This project demonstrates practical experience with:

- Object-Oriented Programming (OOP)
- Java Desktop Application Development
- JavaFX and FXML
- MySQL Database Design
- JDBC Integration
- MVC-Based Application Structure
- Software Architecture Fundamentals
- Build Automation with Apache Ant

---

# License

This project was developed for educational purposes as part of academic coursework and is intended for learning and demonstration use.
