#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

eval "$(minikube docker-env)"

docker build -t banking-customer-service:latest "$ROOT_DIR/banking-customer-service"
docker build -t banking-account-service:latest "$ROOT_DIR/banking-account-service"
docker build -t banking-transaction-service:latest "$ROOT_DIR/banking-transaction-service"
docker build -t banking-notification-service:latest "$ROOT_DIR/banking-notification-service"

kubectl apply -f "$ROOT_DIR/banking-platform-infra/k8s/"
kubectl get pods -n banking
kubectl get svc -n banking

