# Banking Platform Infra

Shared local infrastructure for running the four independent banking microservices.

## Run all services locally

```bash
docker compose up --build
```

## Swagger URLs

- Customer Service: `http://localhost:8001/docs`
- Account Service: `http://localhost:8002/docs`
- Transaction Service: `http://localhost:8003/docs`
- Notification Service: `http://localhost:8004/docs`

Each service has its own MySQL database. No service shares tables with another service.

## RabbitMQ and Prometheus

- RabbitMQ UI: `http://localhost:15672` (`guest` / `guest`)
- Prometheus: `http://localhost:9090`
