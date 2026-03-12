#!/bin/bash
# Скрипт создания ролей (Role, ClusterRole) для RBAC в Kubernetes
# PropDevelopment — ролевая модель доступа к кластеру
# Запуск: ./create-roles.sh

echo "=== Создание Role: secret-reader (namespace secure-space) ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: secure-space
  name: secret-reader
rules:
- apiGroups: [""]
  resources: ["secrets"]
  verbs: ["get", "list"]
EOF

echo "=== Создание ClusterRole: cluster-pod-reader ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-pod-reader
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get", "list", "watch"]
EOF

echo "=== Создание Role: devops-deployer (namespace development) ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: development
  name: devops-deployer
rules:
- apiGroups: [""]
  resources: ["pods", "services", "configmaps"]
  verbs: ["create", "update", "delete", "patch", "get", "list"]
- apiGroups: ["apps"]
  resources: ["deployments"]
  verbs: ["create", "update", "delete", "patch", "get", "list"]
EOF

echo "=== Создание Role: namespace-admin для sales ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: sales
  name: namespace-admin
rules:
- apiGroups: [""]
  resources: ["pods", "services", "configmaps"]
  verbs: ["create", "update", "delete", "patch", "get", "list", "watch"]
- apiGroups: ["apps"]
  resources: ["deployments"]
  verbs: ["create", "update", "delete", "patch", "get", "list", "watch"]
EOF

echo "=== Создание Role: namespace-admin для zhku ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: zhku
  name: namespace-admin
rules:
- apiGroups: [""]
  resources: ["pods", "services", "configmaps"]
  verbs: ["create", "update", "delete", "patch", "get", "list", "watch"]
- apiGroups: ["apps"]
  resources: ["deployments"]
  verbs: ["create", "update", "delete", "patch", "get", "list", "watch"]
EOF

echo "=== Роли созданы ==="
kubectl get roles -n secure-space
kubectl get roles -n development
kubectl get roles -n sales
kubectl get roles -n zhku
kubectl get clusterroles | grep -E "cluster-pod-reader|NAME"
