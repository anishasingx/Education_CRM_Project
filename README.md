# Education CRM System

A complete Education CRM platform designed to manage student inquiries,
follow-ups, admissions, and course details. Built using **Java, Spring
Boot, Thymeleaf, and MySQL**, this system provides clean architecture
and a user-friendly interface for educational institutes.

## 🚀 Features

-   Student Inquiry Management (add/view/update/delete)
-   Follow-up tracking with status updates
-   Admission management & lead conversion
-   Course management module
-   Role-based access (Admin/Employee)
-   Authentication & session handling
-   Thymeleaf server-side rendered pages
-   Database integration with MySQL

## 🛠️ Tech Stack

-   **Backend:** Java, Spring Boot
-   **Frontend:** Thymeleaf, HTML, CSS, JavaScript, Bootstrap
-   **Database:** MySQL (v8.0+)
-   **ORM:** Spring Data JPA / Hibernate
-   **Build Tool:** Maven

## 📁 Project Structure

    src/
    ├─ main/
    │  ├─ java/
    │  │   └─ com/example/crm/
    │  │        ├─ controller
    │  │        ├─ service
    │  │        ├─ repository
    │  │        └─ entity
    │  └─ resources/
    │      ├─ templates/
    │      ├─ static/
    │      └─ application.properties
    └─ test/

## ⚙️ Setup Instructions

1.  Clone the repository

        git clone https://github.com/yourusername/education-crm.git

2.  Open in IDE

3.  Configure database:

        spring.datasource.url=jdbc:mysql://localhost:3306/crm
        spring.datasource.username=root
        spring.datasource.password=yourpassword

4.  Run:

        mvn spring-boot:run

5.  Open:

        http://localhost:8080

## 🎨 Screenshots

(Add project screenshots here)

## ✅ Future Enhancements

-   Email/SMS notifications
-   Dashboard analytics
-   Export data
-   Advanced search/filters

## 🤝 Contributing

Pull requests are welcome.

## 📄 License

Open-source for educational and learning purposes.
