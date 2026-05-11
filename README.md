# Kafka SaaS Audit System

A multi-tenant audit logging platform built using **Apache Kafka**, **Flask**, **Docker Compose**, and **MinIO**.

This project demonstrates how tenant-based audit events can be securely ingested, routed, and isolated using Kafka topics in a SaaS-style architecture.

---

# Features

- Multi-tenant audit event ingestion
- Dedicated Kafka topics per tenant
- REST API using Flask
- Dockerized microservice architecture
- Kafka topic provisioning automation
- Unauthorized tenant rejection
- Kafka quota simulation
- MinIO object storage integration
- Test scripts for validation

---

# Architecture

```text
                +------------------+
                |   Client/API     |
                +--------+---------+
                         |
                         v
                +------------------+
                |   Flask Service  |
                |    (app.py)      |
                +--------+---------+
                         |
                         v
                +------------------+
                |      Kafka       |
                +--------+---------+
                         |
        +----------------+----------------+
        |                |                |
        v                v                v
audit.tenant-   audit.tenant-   audit.tenant-
acme.events     globex.events   initech.events

                         |
                         v
                +------------------+
                |      MinIO       |
                |  Object Storage  |
                +------------------+
```

---

# Technologies Used

- Python 3.11
- Flask
- Apache Kafka
- Zookeeper
- Docker Compose
- MinIO
- kafka-python

---

# Project Structure

```text
kafka-saas-audit-system/
│
├── docker-compose.yml
├── provision.sh
├── SECURITY.md
├── .env.example
├── test_acl_violation.sh
├── test_quota_violation.sh
│
├── app/
│   ├── Dockerfile
│   ├── requirements.txt
│   └── app.py
│
└── README.md
```

---

# Setup Instructions

## 1. Clone Repository

```bash
git clone <repository-url>
cd kafka-saas-audit-system
```

---

## 2. Start Services

```bash
docker-compose up --build -d
```

---

## 3. Verify Containers

```bash
docker ps
```

Expected containers:

- zookeeper
- kafka
- minio
- app

---

## 4. Provision Kafka Topics

```bash
chmod +x provision.sh
./provision.sh
```

---

# API Endpoints

## Health Check

```http
GET /
```

Response:

```text
Kafka SaaS Audit System Running
```

---

## Publish Audit Event

```http
POST /events
```

Headers:

```text
Content-Type: application/json
X-Tenant-ID: tenant-acme
```

Example Request:

```bash
curl -X POST http://localhost:5000/events \
-H "Content-Type: application/json" \
-H "X-Tenant-ID: tenant-acme" \
-d "{\"action\":\"login\",\"user\":\"john\"}"
```

Example Response:

```json
{
  "message": "accepted",
  "tenant": "tenant-acme",
  "topic": "audit.tenant-acme.events"
}
```

---

# Supported Tenants

- tenant-acme
- tenant-globex
- tenant-initech

---

# Kafka Topics

| Topic Name | Purpose |
|---|---|
| audit.tenant-acme.events | Tenant audit logs |
| audit.tenant-globex.events | Tenant audit logs |
| audit.tenant-initech.events | Tenant audit logs |
| audit.violations | Unauthorized access logs |

---

# Testing

## Test Unauthorized Access

```bash
./test_acl_violation.sh
```

Expected Output:

```json
{"error":"Unauthorized"}
```

---

## Test Quota/Event Load

```bash
./test_quota_violation.sh
```

This script sends multiple audit events to Kafka.

---

# Show Kafka Topics

```bash
docker exec kafka kafka-topics --list --bootstrap-server localhost:9092
```

---

# MinIO Access

MinIO Console:

```text
http://localhost:9001
```

Credentials:

```text
Username: admin
Password: password123
```

---

# Security Model

- Tenant-based topic isolation
- Unauthorized tenant rejection
- Audit violation logging
- Provisioned Kafka quotas
- Docker network isolation

More details available in `SECURITY.md`.

---

# Environment Variables

Example `.env.example`

```env
MINIO_ROOT_USER=admin
MINIO_ROOT_PASSWORD=password123
KAFKA_BOOTSTRAP=kafka:9092
```

---

# Demo Commands

## Start System

```bash
docker-compose up --build -d
```

## Check Containers

```bash
docker ps
```

## Health Check

```bash
curl http://localhost:5000
```

## Valid Tenant Request

```bash
curl -X POST http://localhost:5000/events \
-H "Content-Type: application/json" \
-H "X-Tenant-ID: tenant-acme" \
-d "{\"action\":\"login\"}"
```

## Invalid Tenant Request

```bash
curl -X POST http://localhost:5000/events \
-H "Content-Type: application/json" \
-H "X-Tenant-ID: hacker-company" \
-d "{\"attack\":\"true\"}"
```
---