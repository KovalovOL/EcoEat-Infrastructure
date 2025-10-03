#!/bin/bash
set -e
set -o pipefail

echo "Enabling Minikube Ingress..."
minikube addons enable ingress

echo "Waiting for Ingress Controller..." 
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=90s

echo "Deploying base infrastructure..."
kubectl apply -f k8s/base

echo "Deploying apps..."
kubectl apply -f k8s/apps

echo "Checking pods..."
kubectl get pods -n ingress-nginx
kubectl get pods
kubectl get svc --all-namespaces

echo "Infrastructure deployed!"
