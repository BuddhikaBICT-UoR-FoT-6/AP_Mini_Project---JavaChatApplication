# Chat Application

## Overview
Java desktop chat app built with **Swing (UI)** + **Java RMI (client/server)** + **JPA/Hibernate** + **MySQL**.

## Tech Stack
- Language: Java
- UI: Swing
- RPC: Java RMI (registry on port 1099)
- Persistence: JPA / Hibernate
- Database: MySQL
- Build tool: Maven

## Prerequisites
- JDK 11+ (JDK 17/21 is also fine)
- MySQL 8+
- Maven 3.9+ (or use your own Maven install)

## Database configuration (no hard-coded credentials)
This repo does **not** commit DB credentials in `persistence.xml`. Configure them via environment variables (recommended):

- `CHATAPP_DB_URL` (example: `jdbc:mysql://127.0.0.1:3306/chatapp?createDatabaseIfNotExist=true`)
- `CHATAPP_DB_USER` (example: `root`)
- `CHATAPP_DB_PASSWORD` (example: `1234`)

Windows PowerShell example:
```powershell
$env:CHATAPP_DB_URL = "jdbc:mysql://127.0.0.1:3306/chatapp?createDatabaseIfNotExist=true"
$env:CHATAPP_DB_USER = "root"
$env:CHATAPP_DB_PASSWORD = "1234"
```

## Build
```bash
mvn -DskipTests package
```

## Run
Start the server first (binds `UserService` + `AdminService` to the RMI registry):
```bash
java -cp "target/classes;<your-maven-deps-classpath>" com.chatapp.rmi.RMIServer
```

Then start the client (opens the login window):
```bash
java -cp "target/classes;<your-maven-deps-classpath>" com.chatapp.ChatApplication
```

## GitHub notes
- Generated chat transcripts are not tracked (see `.gitignore` for `chat_logs/`).
- Build outputs are not tracked (`target/`).

## License
See `LICENSE-PLACEHOLDER.txt`.
