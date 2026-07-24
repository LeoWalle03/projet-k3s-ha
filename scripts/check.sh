#!/bin/bash

echo "=== Nodes ==="
kubectl get nodes -o wide

echo
echo "=== Pods ==="
kubectl get pods -A

echo
echo "=== Application ==="
kubectl get all,hpa,ingress -n projet-app

echo
echo "=== Monitoring ==="
kubectl get pods -n monitoring

echo
echo "=== Velero ==="
kubectl get pods -n velero
