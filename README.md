# 🌡️ HeatShield AI – Backend
## Serverpod-Powered Environmental Intelligence and Occupational Safety Backend

**Predict Exposure. Protect Workers. Prevent Heat-Related Harm.**

The backend infrastructure of HeatShield AI, built using Serverpod and Dart, with PostgreSQL persistence and structured API endpoints for worker management, shift planning, safety monitoring, and occupational heat-health intelligence.

<p align="center">

**Serverpod 4.2.0 · Dart · PostgreSQL · Serverpod Cloud**

</p>

---

## Table of Contents

- Overview
- Backend Responsibilities
- Architecture
- Core Modules
- API Endpoints
- Data Models
- Technology Stack
- Project Structure
- Getting Started
- Prerequisites
- Installation
- Local Development
- Database Management
- Code Generation
- Configuration
- Testing and Formatting
- Cloud Deployment
- Security Considerations
- Known Limitations
- Future Roadmap

---

## 1. Overview

The HeatShield AI backend provides the application services and data management infrastructure for the HeatShield AI occupational safety platform.

Built with Serverpod, the backend exposes structured endpoints that allow the Flutter frontend to manage worker profiles, shift schedules, and safety check-ins.

It also provides persistent database storage and supports integration with the frontend's environmental intelligence modules.

The backend is designed around structured data models, generated client communication, and modular endpoint organization.

---

## 2. Backend Responsibilities

The backend provides the following capabilities:

- Worker profile management.
- Worker occupational context storage.
- Shift schedule management.
- Safety check-in management.
- Structured data validation.
- Persistent PostgreSQL storage.
- Generated Dart client integration.
- Cloud deployment through Serverpod Cloud.

The backend acts as the central data-management layer between the frontend and the database.

---

## 3. Architecture

HeatShield AI follows a client-server architecture using Serverpod.

### Request Flow

1. The Flutter frontend sends a request through the generated Serverpod client.
2. The Serverpod server receives the request.
3. The corresponding endpoint processes the operation.
4. Input validation and business logic are applied.
5. The database layer performs the required operation.
6. PostgreSQL stores or retrieves the requested information.
7. The backend returns structured data to the frontend.

### Architecture Diagram

```text
              FLUTTER WEB CLIENT
                      |
                      v
             GENERATED DART CLIENT
                      |
                      v
                SERVERPOD API
                      |
        +-------------+-------------+
        |             |             |
        v             v             v
    WORKER         SHIFT         SAFETY
   ENDPOINT       ENDPOINT      ENDPOINT
        |             |             |
        +-------------+-------------+
                      |
                      v
              BUSINESS LOGIC
                      |
                      v
                DATA LAYER
                      |
                      v
                 POSTGRESQL
```

---

## 4. Core Backend Modules

### 👷 Worker Endpoint

Responsible for worker profile operations.

Worker information includes:

- Worker name.
- Worker identification code.
- Job role.
- Workload.
- Shift duration.
- Clothing and PPE.
- Acclimatization status.
- Shade access.
- Drinking water access.
- Creation timestamp.

### 📅 Shift Endpoint

Responsible for worker shift planning and schedule management.

Shift information includes:

- Worker ID.
- Worker name.
- Worker identification code.
- Shift date.
- Start time.
- Shift duration.
- Break interval.
- Break duration.
- Creation timestamp.

### 🚨 Safety Endpoint

Responsible for safety check-in operations.

Safety records include:

- Worker ID.
- Worker name.
- Worker identification code.
- Reported symptoms.
- Severity level.
- Drinking water access.
- Rest-break status.
- Additional notes.
- Reporting timestamp.

The endpoint validates important input fields and checks that the referenced worker exists.

### 🗄️ Database Layer

PostgreSQL provides persistent storage for application records.

Serverpod manages the database integration and structured communication with the backend models.

---

## 5. API Endpoints

The backend organizes application functionality through Serverpod endpoints.

| Endpoint | Responsibility |
|---|---|
| Worker Endpoint | Worker profile operations |
| Shift Endpoint | Shift planning operations |
| Safety Endpoint | Safety check-in operations |

The generated Serverpod client exposes corresponding typed methods to the Flutter application.

Refer to the generated client package and endpoint implementation files for the exact method signatures and available operations.

---

## 6. Data Models

### Worker

Represents an outdoor worker and their occupational context.

Important fields:

- `name`
- `workerCode`
- `jobRole`
- `workload`
- `shiftDurationHours`
- `clothingPpe`
- `isAcclimatized`
- `hasShadeAccess`
- `hasWaterAccess`
- `createdAt`

### ShiftPlan

Represents a planned worker shift.

Important fields:

- `workerId`
- `workerName`
- `workerCode`
- `shiftDate`
- `startTimeMinutes`
- `shiftHours`
- `breakIntervalMinutes`
- `breakDurationMinutes`
- `createdAt`

### SafetyCheckIn

Represents a worker safety report.

Important fields:

- `workerId`
- `workerName`
- `workerCode`
- `symptoms`
- `severity`
- `hasWaterAccess`
- `hasTakenRestBreak`
- `notes`
- `reportedAt`

The Serverpod generated protocol provides the corresponding typed Dart model definitions.

---

## 7. Technology Stack

| Technology | Purpose |
|---|---|
| Serverpod 4.2.0 | Backend framework |
| Dart | Backend programming language |
| PostgreSQL | Relational database |
| Serverpod ORM | Structured database operations |
| Serverpod Client | Type-safe frontend integration |
| Serverpod Cloud | Backend hosting and deployment |
| GitHub Actions | Automated repository checks |

---

## 8. Project Structure

```text
heatshield_backend/
|
+-- heatshield_backend_server/
|   |
|   +-- lib/
|   |   |
|   |   +-- server.dart
|   |   |
|   |   +-- src/
|   |       |
|   |       +-- safety/
|   |       |   +-- safety_endpoint.dart
|   |       |
|   |       +-- shifts/
|   |       |   +-- shift_endpoint.dart
|   |       |
|   |       +-- workers/
|   |       |   +-- worker_endpoint.dart
|   |       |
|   |       +-- generated/
|   |           +-- protocol.dart
|   |
|   +-- config/
|   |
|   +-- web/
|       +-- app/
|
+-- heatshield_backend_client/
|
+-- heatshield_backend_flutter/
|
+-- pubspec.yaml
```

Generated files are maintained by Serverpod code generation. Avoid manually editing generated protocol files.

---

## 9. Getting Started

### Prerequisites

Install:

- Dart SDK.
- Serverpod CLI.
- Git.
- PostgreSQL or the configured Serverpod development database environment.

### Clone the Repository

```bash
git clone https://github.com/Kirtiiig13/Heatshield-ai-backend.git

cd Heatshield-ai-backend
```

### Install Dependencies

```bash
dart pub get
```

### Start the Local Serverpod Environment

```bash
serverpod start
```

This starts the configured local development infrastructure.

### Start the Backend Server

From the server package directory:

```bash
cd heatshield_backend_server

dart bin/main.dart
```

The default local Serverpod API is:

```text
http://localhost:8080/
```

Local development ports are configured by Serverpod.

---

## 10. Database Management

HeatShield AI uses PostgreSQL for persistent application data.

The database stores worker, shift, and safety check-in records.

Serverpod manages the database integration.

Database credentials and environment-specific settings are stored in private configuration files.

Never commit:

- Database passwords.
- Service secrets.
- Private credentials.
- Production environment configuration.

---

## 11. Code Generation

Serverpod generates protocol and client code from the project's model and endpoint definitions.

After changing Serverpod models or endpoint definitions, run:

```bash
serverpod generate
```

Verify that generated code is up to date:

```bash
serverpod generate
```

Review generated changes before committing them.

Do not manually modify generated source files unless specifically required by the framework.

---

## 12. Configuration

Serverpod configuration is maintained within the project configuration files.

Sensitive configuration, including database credentials and service secrets, must remain outside public source control.

For local development, use the project's generated development configuration.

For cloud deployment, use the configuration and secrets managed by Serverpod Cloud.

---

## 13. Testing and Code Quality

Run Dart formatting:

```bash
dart format .
```

Verify formatting:

```bash
dart format --set-exit-if-changed .
```

Run static analysis:

```bash
dart analyze
```

Run available tests:

```bash
dart test
```

The repository also uses GitHub Actions for automated checks.

---

## 14. Cloud Deployment

HeatShield AI is deployed using Serverpod Cloud.

### Live Frontend

https://heatshield-ai.serverpod.space/

### Backend API

https://heatshield-ai.api.serverpod.space/

### Serverpod Insights

https://heatshield-ai.insights.serverpod.space/

The deployed frontend is served through the Serverpod web server configuration.

The backend API and database operate through the cloud deployment environment.

Deployment commands and project configuration should follow the Serverpod Cloud CLI version used by the project.

---

## 15. Security Considerations

The current deployment is intended for demonstration purposes.

Important considerations:

- Authentication is not currently enabled.
- The deployed demonstration environment should not receive real worker personal or health information.
- Production access control must be implemented before real organizational use.
- Database credentials and service secrets must remain private.
- Input validation is applied to safety check-in operations.
- Production deployments should use appropriate access restrictions and secure configuration.

---

## 16. Known Limitations

- Authentication and role-based authorization are not yet implemented.
- The current backend is designed for demonstration and prototyping.
- The system is not a medical diagnostic service.
- Individual heat-illness prediction has not been clinically validated.
- Production-grade monitoring, backups, and advanced access policies require further work.

---

## 17. Future Roadmap

### Backend Security
- JWT authentication.
- Role-based access control.
- Organization-level authorization.
- Improved audit logging.

### Data and Analytics
- Historical heat exposure records.
- Additional environmental data sources.
- Advanced reporting.
- Improved analytics endpoints.

### Reliability
- Expanded automated testing.
- Database backup strategies.
- Improved monitoring.
- Production-grade error handling.

### Advanced Intelligence
- Heat exposure forecasting.
- Research-driven predictive analytics.
- Additional worker safety indicators.
- Validation of environmental and occupational models.

---

## 18. Related Repository

**Flutter Frontend**

https://github.com/Kirtiiig13/Heatshield-ai-frontend

---

## 19. Project Information

**Project:** HeatShield AI

**Repository:** Backend

**Framework:** Serverpod 4.2.0

**Language:** Dart

**Database:** PostgreSQL

**Deployment:** Serverpod Cloud

**Developed for:** EchoVerse 2026

---

*HeatShield AI — Predict Exposure. Protect Workers. Prevent Heat-Related Harm.*
