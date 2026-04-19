# 🪖 Personnel Management System
### Flutter + Spring Boot + MySQL/H2 Prototype

A full-stack mobile application prototype covering three modules:
- **PIS** – Personal Information System
- **Leave Management** – Balances and leave history
- **Salary Management** – Monthly salary slips with download

---

## 📁 Project Structure

```
personnel-management/
├── backend/                         ← Spring Boot (Java 17)
│   ├── pom.xml
│   ├── schema.sql                   ← MySQL schema + seed data
│   └── src/main/
│       ├── java/com/personnel/
│       │   ├── PersonnelManagementApplication.java
│       │   ├── controller/
│       │   │   ├── UserController.java
│       │   │   ├── LeaveController.java
│       │   │   └── SalaryController.java
│       │   ├── service/
│       │   │   ├── UserService.java
│       │   │   ├── LeaveService.java
│       │   │   └── SalaryService.java
│       │   ├── repository/
│       │   │   ├── UserRepository.java
│       │   │   ├── LeaveRepository.java
│       │   │   └── SalaryRepository.java
│       │   ├── model/
│       │   │   ├── User.java
│       │   │   ├── Leave.java
│       │   │   └── Salary.java
│       │   ├── dto/
│       │   │   ├── ApiResponse.java
│       │   │   ├── LeaveBalanceDto.java
│       │   │   └── UserUpdateRequestDto.java
│       │   └── config/
│       │       ├── DataSeeder.java          ← Auto-seeds mock data
│       │       └── GlobalExceptionHandler.java
│       └── resources/
│           └── application.properties
│
└── flutter_app/                     ← Flutter (Dart)
    ├── pubspec.yaml
    └── lib/
        ├── main.dart                ← Entry point + splash screen
        ├── models/
        │   ├── user_model.dart
        │   ├── leave_model.dart
        │   └── salary_model.dart
        ├── services/
        │   ├── api_service.dart     ← Dio HTTP client
        │   ├── cache_service.dart   ← Hive offline caching
        │   ├── user_provider.dart
        │   ├── leave_provider.dart
        │   └── salary_provider.dart
        ├── screens/
        │   ├── main_shell.dart      ← Bottom nav shell
        │   ├── pis_screen.dart      ← Personal info + edit
        │   ├── leave_screen.dart    ← Balance + history tabs
        │   └── salary_screen.dart   ← Salary list + expand/download
        ├── widgets/
        │   └── common_widgets.dart  ← Shimmer, OfflineBanner, etc.
        └── utils/
            ├── app_theme.dart       ← Dark military theme
            └── app_constants.dart   ← API URL, cache keys
```

---

## ⚙️ Backend Setup (Spring Boot)

### Prerequisites
- Java 17+
- Maven 3.8+
- (Optional) MySQL 8+ for production mode

### Quick Start with H2 (Recommended for dev)

The app runs **out of the box with an in-memory H2 database** — no MySQL needed for testing.

```bash
cd personnel-management/backend
mvn spring-boot:run
```

Backend starts at: `http://localhost:8080`

Mock data is auto-seeded on startup via `DataSeeder.java`.

### H2 Console (Browser)
```
URL:      http://localhost:8080/h2-console
JDBC URL: jdbc:h2:mem:personneldb
User:     sa
Password: (leave blank)
```

---

### Using MySQL Instead

1. Create the database:
```sql
CREATE DATABASE personnel_db;
```

2. Edit `src/main/resources/application.properties`:
```properties
# Comment out H2 block, uncomment MySQL block:
spring.datasource.url=jdbc:mysql://localhost:3306/personnel_db?createDatabaseIfNotExist=true&useSSL=false&serverTimezone=UTC
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
spring.datasource.username=root
spring.datasource.password=your_password
spring.jpa.database-platform=org.hibernate.dialect.MySQLDialect

# Also remove or comment the H2 lines:
# spring.datasource.url=jdbc:h2:mem:...
# spring.h2.console.enabled=true
```

3. Run the app — JPA will auto-create tables, DataSeeder will insert mock data.

Or manually run `schema.sql`:
```bash
mysql -u root -p personnel_db < schema.sql
```

---

## 📡 REST API Reference

Base URL: `http://localhost:8080/api`

All responses follow this envelope:
```json
{
  "success": true,
  "message": "Success",
  "data": { ... }
}
```

### PIS – Personal Information

| Method | Endpoint                    | Description                          |
|--------|-----------------------------|--------------------------------------|
| GET    | `/user/profile`             | Get user profile                     |
| PUT    | `/user/update-request`      | Submit update (pending admin approval)|
| POST   | `/user/approve-update/{id}` | Simulate admin approval              |

**PUT `/user/update-request` body:**
```json
{
  "name": "Subedar Rajesh Kumar",
  "bloodGroup": "O+",
  "dob": "1985-03-14",
  "group": "Bravo"
}
```

### Leave Management

| Method | Endpoint            | Description              |
|--------|---------------------|--------------------------|
| GET    | `/leave/balance`    | Get leave balance by type|
| GET    | `/leave/history`    | Get full leave history   |

### Salary Management

| Method | Endpoint                  | Description                   |
|--------|---------------------------|-------------------------------|
| GET    | `/salary/list`            | Get all salary slips (desc)   |
| GET    | `/salary/download/{id}`   | Get salary slip by ID + PDF URL|

---

## 📱 Flutter App Setup

### Prerequisites
- Flutter SDK 3.10+
- Android Studio / VS Code with Flutter plugin
- Android emulator or physical device

### Step 1 — Install Dependencies

```bash
cd personnel-management/flutter_app
flutter pub get
```

### Step 2 — Configure API URL

Edit `lib/utils/app_constants.dart`:

```dart
// Android Emulator (default):
static const String baseUrl = 'http://10.0.2.2:8080/api';

// iOS Simulator:
// static const String baseUrl = 'http://localhost:8080/api';

// Physical device (use your machine's local IP):
// static const String baseUrl = 'http://192.168.1.XXX:8080/api';
```

Find your local IP:
- Windows: `ipconfig` → look for IPv4 Address
- Mac/Linux: `ifconfig` or `ip addr`

### Step 3 — Run the App

```bash
# List available devices
flutter devices

# Run on emulator or device
flutter run

# Or target a specific device
flutter run -d emulator-5554
```

### Step 4 — Build APK (optional)

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## 🗄️ Database Schema

```sql
-- users
CREATE TABLE users (
    id                  BIGINT AUTO_INCREMENT PRIMARY KEY,
    name                VARCHAR(100) NOT NULL,
    force_number        VARCHAR(50) UNIQUE NOT NULL,
    rank                VARCHAR(50) NOT NULL,
    group_name          VARCHAR(50),
    army_type           VARCHAR(50),
    dob                 DATE,
    blood_group         VARCHAR(10),
    joining_date        DATE,
    update_pending      BOOLEAN DEFAULT FALSE,
    pending_update_data TEXT            -- JSON of pending changes
);

-- leaves
CREATE TABLE leaves (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id     BIGINT NOT NULL,
    leave_type  VARCHAR(20) NOT NULL,   -- ANNUAL | SICK | CASUAL | EARNED
    balance     INT NOT NULL DEFAULT 0,
    from_date   DATE,
    to_date     DATE,
    reason      VARCHAR(255),
    status      VARCHAR(20) DEFAULT 'APPROVED',  -- PENDING | APPROVED | REJECTED
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- salaries
CREATE TABLE salaries (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id     BIGINT NOT NULL,
    month       VARCHAR(30) NOT NULL,
    basic_pay   DOUBLE,
    allowances  DOUBLE,
    deductions  DOUBLE,
    net_pay     DOUBLE,
    pdf_url     VARCHAR(255),
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

---

## 🧪 Testing the APIs (curl examples)

```bash
# Get user profile
curl http://localhost:8080/api/user/profile

# Submit update request
curl -X PUT http://localhost:8080/api/user/update-request \
  -H "Content-Type: application/json" \
  -d '{"name":"New Name","bloodGroup":"O+","dob":"1985-03-14","group":"Bravo"}'

# Simulate admin approval
curl -X POST http://localhost:8080/api/user/approve-update/1

# Get leave balance
curl http://localhost:8080/api/leave/balance

# Get leave history
curl http://localhost:8080/api/leave/history

# Get salary list
curl http://localhost:8080/api/salary/list

# Get salary slip #1
curl http://localhost:8080/api/salary/download/1
```

---

## 📦 Key Tech Decisions

| Layer         | Choice              | Reason                                    |
|---------------|---------------------|-------------------------------------------|
| Backend DB    | H2 (dev) / MySQL    | H2 for zero-config dev, MySQL for prod    |
| ORM           | Spring Data JPA     | Clean repository pattern, no SQL boilerplate |
| Error Handling| @RestControllerAdvice | Centralized, consistent error responses |
| HTTP Client   | Dio                 | Interceptors, timeout, easy error handling |
| Caching       | Hive                | Lightweight, fast, no native dependencies |
| State Mgmt    | Provider            | Simple, fits a 3-screen prototype well    |
| Theme         | Custom dark theme   | Military aesthetic, Rajdhani + Space Grotesk |

---

## 🔌 Offline Mode

The app automatically caches all API responses in Hive (local storage).

- **With internet**: Fresh data from Spring Boot backend
- **Without internet**: Shows last cached data with a yellow offline banner
- **Last sync time** is displayed in the banner

Cache keys: `cached_profile`, `cached_leave_balance`, `cached_leave_history`, `cached_salary_list`

---

## 🚀 Simulated Admin Approval Flow

Since there's no real admin panel:

1. User taps **Edit** on the PIS screen and changes allowed fields
2. Changes are sent to `PUT /api/user/update-request`
3. Backend stores the change as JSON in `pending_update_data` and sets `update_pending = true`
4. App shows a **pending banner** on the profile
5. Admin approval is simulated via `POST /api/user/approve-update/{id}` (can be called via curl or Postman)
6. On approval, the pending changes are applied to the user record

---

## ✅ Feature Checklist

| Feature                        | Status |
|--------------------------------|--------|
| Spring Boot REST APIs          | ✅     |
| MySQL + H2 support             | ✅     |
| JPA Entities + Repositories    | ✅     |
| Auto-seeded mock data          | ✅     |
| Global exception handling      | ✅     |
| Flutter Provider state mgmt    | ✅     |
| Dio HTTP client w/ interceptors| ✅     |
| Hive offline caching           | ✅     |
| Offline banner w/ last sync    | ✅     |
| PIS screen – view profile      | ✅     |
| PIS screen – edit + submit     | ✅     |
| Simulated admin approval       | ✅     |
| Leave balance by type          | ✅     |
| Leave history list             | ✅     |
| Salary list + expand detail    | ✅     |
| PDF download (mock URL)        | ✅     |
| Shimmer loading skeletons      | ✅     |
| Error states with retry        | ✅     |
| Pull-to-refresh                | ✅     |
| Splash screen with animation   | ✅     |
| Dark military theme            | ✅     |

---

## 🐛 Troubleshooting

**Backend won't start:**
- Check Java version: `java -version` (needs 17+)
- Check port 8080 is free: `netstat -an | grep 8080`

**Flutter can't reach backend (Android emulator):**
- Use `10.0.2.2` not `localhost` in `app_constants.dart`
- Ensure `android:usesCleartextTraffic="true"` is in `AndroidManifest.xml` ✅ (already set)

**Flutter can't reach backend (physical device):**
- Phone and PC must be on the **same WiFi network**
- Use your PC's local IP (e.g., `192.168.1.42`) in `app_constants.dart`
- Ensure Windows firewall allows port 8080

**Hive error on first run:**
- Run `flutter clean && flutter pub get` then re-run

**MySQL connection refused:**
- Ensure MySQL service is running: `sudo service mysql start` (Linux) or check Services (Windows)
- Verify credentials in `application.properties`
