#!/bin/bash
# Скрипт создания пользователей (ServiceAccount) для RBAC в Kubernetes
# PropDevelopment — ролевая модель доступа к кластеру
# Запуск: ./create-users.sh


echo "=== Создание namespaces ==="
kubectl create namespace secure-space --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace development --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace sales --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace zhku --dry-run=client -o yaml | kubectl apply -f -

echo "=== Создание пользователей (ServiceAccount) ==="

# Специалист по ИБ — доступ к секретам
kubectl create serviceaccount secure-operator -n secure-space --dry-run=client -o yaml | kubectl apply -f -

# Разработчик — только просмотр
kubectl create serviceaccount developer -n development --dry-run=client -o yaml | kubectl apply -f -

# DevOps-инженер — настройка кластера
kubectl create serviceaccount devops-engineer -n development --dry-run=client -o yaml | kubectl apply -f -

# Владелец продукта (домен Продажи)
kubectl create serviceaccount product-owner-sales -n sales --dry-run=client -o yaml | kubectl apply -f -

# Владелец продукта (домен ЖКУ)
kubectl create serviceaccount product-owner-zhku -n zhku --dry-run=client -o yaml | kubectl apply -f -

echo "=== Пользователи созданы ==="
kubectl get serviceaccounts -n secure-space
kubectl get serviceaccounts -n development
kubectl get serviceaccounts -n sales
kubectl get serviceaccounts -n zhku
