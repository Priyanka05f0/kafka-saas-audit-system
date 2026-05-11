# Security Model

## Multi-Tenant Isolation
Each tenant writes events to a dedicated Kafka topic.

## Tenant Validation
The API validates X-Tenant-ID headers before accepting events.

## Unauthorized Access Handling
Unauthorized tenants are rejected and logged to audit.violations topic.

## Kafka Topics
- audit.tenant-acme.events
- audit.tenant-globex.events
- audit.tenant-initech.events
- audit.violations

## Object Storage
MinIO is used as S3-compatible object storage.

## Quotas
Kafka user quotas are configured in provision.sh.