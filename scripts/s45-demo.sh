#!/bin/bash
set -euo pipefail

az aks get-credentials --resource-group rg-staging-devops --name aks-staging-devops

kubectl apply -f AKS_Resources/namespaces.yaml

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

helm upgrade --install prometheus prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace \
  -f monitoring/values.yaml

kubectl apply -f monitoring/crashloop-production.yaml

kubectl get pods -n monitoring
kubectl get pods -n staging
kubectl get pods -n production
kubectl get svc -n staging
kubectl get svc -n production
