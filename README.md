# WorkNest

A Spring Boot + JSP task management app with simple authentication, tasks, comments, and an admin panel.

## Tech stack
- Java 17, Spring Boot 2.7
- Spring MVC, Spring Security (form login)
- Hibernate (SessionFactory) + H2 in-memory DB
- JSP views (Thymeleaf disabled)
- Bootstrap 5, Bootstrap Icons, jQuery (WebJars)

## Features
- User authentication (login, register)
- User dashboard with stats and recent tasks
- Task management
  - Create/update/delete (admin)
  - Assign to users (admin)
  - Update status (user)
  - Comments on tasks (user/admin)
- Admin panel (counts, users CRUD, tasks CRUD)
- H2 console for quick inspection

## Project structure
- `src/main/java/com/worknest`
  - `config/` – security, MVC, Hibernate, CSRF interceptor, data init
  - `controller/` – MVC controllers (home, login, tasks, admin, etc.)
  - `model/` – entities and enums
  - `repository/` – Hibernate repositories
  - `service/` – service layer
- `src/main/webapp/WEB-INF/views/` – JSP views
- `src/main/webapp/resources/` – app CSS
- `src/main/resources/static/` – optional static assets
- `pom.xml` – dependencies/build

## Controllers → Views (key routes)
- `HomeController`
  - `GET /` → `index.jsp` (includes `welcome_content.jsp`)
  - `GET /dashboard` → `dashboard.jsp`
- `LoginController`
  - `GET /login` → `login.jsp`
  - `GET /register` → `register.jsp`
  - `POST /login` → custom auth, redirects to `/dashboard` or `/admin`
  - `POST /register` → creates user, returns `login.jsp`
- `TaskController`
  - `GET /tasks` → `tasks.jsp`
  - `POST /tasks/{id}/status` → update status
  - `POST /tasks/{id}/comments` → add comment
- `AdminController` (ADMIN only)
  - `GET /admin` → `admin.jsp`
  - `GET /admin/tasks/{id}` → `admin_task.jsp`
  - `POST /admin/task/create` | `POST /admin/tasks/{id}/update` | `POST /admin/tasks/{id}/delete`
  - `POST /admin/user/create` | `POST /admin/user/update` | `POST /admin/user/delete`

## Security rules (WebSecurityConfig)
- Anonymous allowed: `/`, `/index*`, `/login*`, `/register*`, `/css/**`, `/js/**`, `/images/**`, `/webjars/**`, `/resources/**`, `/h2-console/**`
- Admin only: `/admin`, `/admin/**`
- All other routes require authentication
- Custom login page at `/login`; default success URL `/dashboard`

## CSRF
A lightweight interceptor adds/validates a session-based token. Non-GET forms must include:
```html
<input type="hidden" name="_csrf" value="${_csrf}" />
```
Already added to admin/task forms.

## Prerequisites
- Java 17+
- Maven 3.9+

## Run locally (CLI)
```bash
mvn -DskipTests spring-boot:run
```
Open:
- http://localhost:8080/
- http://localhost:8080/login
- http://localhost:8080/h2-console

## Run from IDE (IntelliJ/Eclipse)
- Import as Maven project
- Ensure JDK 17 is selected
- Run `com.worknest.WorkNestApplication` (Spring Boot)

## Demo accounts
- Admin: `admin` / `admin`
- User: `user` / `user`

## Key URLs
- `/` – welcome
- `/login`, `/register`
- `/dashboard`, `/tasks`
- `/admin` (ADMIN only)

## Troubleshooting
- Thymeleaf template error: remove `spring-boot-starter-thymeleaf`, restart.
- Login loop: clear cookies; ensure POST `/login` hits custom controller.
- CSRF errors: include `<input type="hidden" name="_csrf" ...>` in forms.
- Port conflicts: set `server.port` in `src/main/resources/application.properties`.

## Build
```bash
mvn -DskipTests clean package
```
Outputs: `target/worknest-0.0.1-SNAPSHOT.war`
