# Minikube Deployment

These manifests deploy the banking microservices stack to Minikube.

## Build images inside Minikube

```bash
eval $(minikube docker-env)
docker build -t banking-customer-service:latest ../banking-customer-service
docker build -t banking-account-service:latest ../banking-account-service
docker build -t banking-transaction-service:latest ../banking-transaction-service
docker build -t banking-notification-service:latest ../banking-notification-service
```

## Deploy

```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get svc
```

Or use the helper script from this repository:

```bash
chmod +x k8s/deploy-minikube.sh
./k8s/deploy-minikube.sh
```

## NodePort URLs

```bash
minikube service customer-service -n banking --url
minikube service account-service -n banking --url
minikube service transaction-service -n banking --url
minikube service notification-service -n banking --url
minikube service rabbitmq -n banking --url
```

Use the generated URLs for Swagger and API tests.
