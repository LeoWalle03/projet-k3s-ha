#!/bin/bash

kubectl apply -f kubernetes/00-namespace.yaml
kubectl apply -f kubernetes/01-deployment.yaml
kubectl apply -f kubernetes/02-service.yaml
kubectl apply -f kubernetes/03-ingress.yaml
kubectl apply -f kubernetes/04-hpa.yaml

kubectl get all,hpa,ingress -n projet-app
