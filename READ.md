# Banking Microservice System

A microservices-based banking application built with Java and Spring Boot to explore five categories of microservice design patterns in practice.

## Microservice Design Patterns

### Category 1: Service Communication & Discovery [Completed]
- **Service Registry (1.a):** `eureka-server` tracks active service instances via periodic heartbeats.
- **API Gateway (1.b) & Service Discovery (1.c):** External clients hit port `8083`, and the gateway resolves target instances using logical service IDs (`lb://ACCOUNT-SERVICE`, `lb://TRANSACTION-SERVICE`) via Eureka.
- **Client-Side Load Balancing (Verified):** Tested running two instances of `account-service` behind Eureka—requests routed through the API Gateway were automatically distributed across both instances.

### Category 2: Data and Transaction Management [2.a Done | 2.b & 2.c In Progress]
- **Database-per-Service (2.a):** `account-service` uses Oracle SQL (`1521`), while `transaction-service` uses PostgreSQL (`5432`).
- **Saga Pattern (2.b):** Multi-step money transfers using Choreography (Kafka events) / Orchestration with compensating rollbacks on failure.
- **CQRS (2.c):** Splitting command write models from read query projections for fast account statement lookups.

### Category 3: Resilience and Fault Handling [Planned]
- **Circuit Breaker (3.a):** Prevents cascading failures when downstream services experience high latency.
- **Bulkhead (3.b):** Isolates execution threads so heavy report queries do not starve core fund-transfer threads.

### Category 4: Architecture and Integration [Planned]
- **BFF (4.a):** Custom route rules for Mobile clients versus Web dashboards.
- **Entity & Aggregate (4.b):** Domain-Driven Design (DDD) boundaries where `Account` acts as the aggregate root.
- **Strangler Pattern (4.c):** Gradual migration of legacy routes from Oracle monolithic paths to microservices.

### Category 5: Event and Communication [Planned]
- **Event-Driven Architecture (5.a):** Asynchronous communication via Apache Kafka topics (`transfer-events`).
- **Sidecar (5.b):** Auxiliary monitoring and log containers running alongside core microservices.
- **Adapter Microservices (5.c):** Translation adapters converting internal domain events into external payment gateway formats.

## HLD on following services links

```text
                        [ Mobile / Web Client ]
                                   │
                                   ▼
                       API Gateway (Port 8083)
                   (Category 1.b & 4.a: BFF / Routing)
                                   │
             ┌─────────────────────┴─────────────────────┐
             ▼                                           ▼
  Account Service (Port 8081)               Transaction Service (Port 8082)
    [ Oracle DB - account_db ]                [ PostgreSQL - transaction_db ]
   (Category 2.a: DB-per-Service)            (Category 2.a: DB-per-Service)
             │                                           │
             └─────────────────────┬─────────────────────┘
                                   │
                         Apache Kafka Event Broker
                        (Category 5.a: Event-Driven)
                                   │
         ┌─────────────────────────┼─────────────────────────┐
         ▼                         ▼                         ▼
┌─────────────────┐       ┌─────────────────┐       ┌─────────────────┐
│Notification Svc │       │Audit & Ledger   │       │Fraud Detection  │
└─────────────────┘       └─────────────────┘       └─────────────────┘
```

## Services
- **account-service** — handles account creation (`SAVINGS` & `BUSINESS`), management, deposits, withdrawals, deletions, and fund transfers.
- **transaction-service** — consumes transaction events from Kafka and serves transaction history.
- **api-gateway** — single entry point with Eureka-based routing and load balancing.
- **eureka-server** — service registry and discovery server.

## Tech Stack
- Java 25 / Spring Boot 4.0.0
- Spring Cloud Gateway & Netflix Eureka
- Oracle SQL & PostgreSQL
- Apache Kafka
- Docker & Docker Compose
- Maven & Postman (sample scripts available in `postman_testing/`)

## Run Locally
```bash
docker-compose up
```

## Author
Smita Mishra — Senior Java Backend Engineer  
[LinkedIn](https://linkedin.com/in/smita-mishra-3993a7135)
