## Introduction

PostgreSQL is a powerful open-source relational database management system (RDBMS) known for its reliability, scalability, and advanced features. It is widely used across various applications and industries.

## Features

- **Multi-User Support**: PostgreSQL supports multiple users, each with their own accounts and permissions. This allows simultaneous access and management of the database without interference between users.
- **ACID**: PostgreSQL adheres to ACID properties (Atomicity, Consistency, Isolation, Durability), ensuring reliable and consistent database operations, even during system crashes or failures, maintaining data integrity.
- **Rich Data Type Support**: PostgreSQL provides a wide range of built-in data types, including integers, floating points, dates/times, text, and binary data. It also supports user-defined data types, offering flexibility for various use cases.
- **Extensions**: Users can easily add new functions, operators, aggregate functions, and data types to PostgreSQL, making it adaptable to specific application requirements and diverse data processing tasks.
- **Foreign Key Support**: PostgreSQL supports foreign keys to define relationships between tables, ensuring referential integrity and preventing inconsistent data associations.
- **Multi-Version Concurrency Control (MVCC)**: PostgreSQL uses MVCC to handle concurrent database access, allowing multiple transactions to interact simultaneously without data conflicts or locks.
- **Advanced Query Optimization**: PostgreSQL features a powerful query optimizer to efficiently execute complex queries, enhancing performance and reducing query execution time.
- **Backup and Recovery**: PostgreSQL supports online backup and recovery operations, enabling easy database backups and data restoration when needed, ensuring data availability and security.
- **External Data Access**: PostgreSQL allows integration with external data sources, such as other databases, files, and web services, enabling seamless data consolidation and integration.
- **Security**: PostgreSQL offers comprehensive security features, including access controls, SSL support, data encryption, and auditing capabilities, ensuring the protection of sensitive information.
- **JSON and JSONB Data Types**: PostgreSQL supports storing and querying JSON data using JSON and binary JSON (JSONB) data types, making it ideal for managing semi-structured data.
- **Replication and High Availability**: PostgreSQL supports streaming replication and logical replication to enable data replication and high availability configurations, ensuring system resilience and fault tolerance.
- **Community Support and Extensions**: PostgreSQL has an active community and a rich ecosystem of extensions and plugins to meet the needs of various industries and applications.

## Pre-installed Extensions

This patched image includes the following commonly used extensions:

| Extension | Description |
|------|------|
| **pgvector** | Vector similarity search for AI/ML workloads |
| **PostGIS** | Geospatial data types and queries |
| **pg_cron** | Job scheduling inside PostgreSQL |
| **pg_repack** | Online table/index reorganization without heavy locks |
| **pg_hint_plan** | Execution plan hinting |
| **pg_trgm** | Trigram-based fuzzy text search |
| **pgcrypto** | Cryptographic functions |
| **hstore** | Key-value pair storage |
| **pg_stat_statements** | Execution statistics tracking |
| **auto_explain** | Automatic logging of slow query plans |
| **pg_prewarm** | Relation buffer prewarming |
| **pg_visibility** | Visibility map inspection |
| **pg_freespacemap** | Free space map inspection |
| **pageinspect** | Low-level page inspection |

## Version Matrix

| PostgreSQL Version | pgvector Version | PostGIS Version | Image Tag | Data Volume Mount |
|---|---|---|---|---|
| 12.22 | 0.7.4 | 3.5.3 | `12.22-alpine` | `./data:/var/lib/postgresql/data` |
| 13.23 | 0.8.2 | 3.5.3 | `13.23-alpine` | `./data:/var/lib/postgresql/data` |
| 14.25 | 0.8.2 | 3.5.3 | `14.25-alpine` | `./data:/var/lib/postgresql/data` |
| 15.20 | 0.8.2 | 3.5.3 | `15.20-alpine` | `./data:/var/lib/postgresql/data` |
| 16.16 | 0.8.2 | 3.5.3 | `16.16-alpine` | `./data:/var/lib/postgresql/data` |
| 17.12 | 0.8.2 | 3.5.3 | `17.12-alpine` | `./data:/var/lib/postgresql/data` |
| 18.7 | 0.8.2 | 3.5.3 | `18.7-alpine` / `latest` | `./data:/var/lib/postgresql` |

> Note: Starting with PostgreSQL 18, the official Docker image uses `/var/lib/postgresql/18/docker` as `PGDATA`, so `18.7-alpine` mounts `./data:/var/lib/postgresql` to stay 100% compatible with the official 1Panel appstore template.

## Docker Image

```bash
docker pull ghcr.io/restart-game-lab/1panel-appstore-patch/postgresql-patch:18.7-alpine
```
