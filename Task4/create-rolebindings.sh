#!/bin/bash
# Скрипт создания RoleBinding и ClusterRoleBinding для RBAC в Kubernetes
# PropDevelopment — привязка пользователей к ролям
# Запуск: ./create-rolebindings.sh

echo "=== RoleBinding: secure-operator -> secret-reader ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: read-secrets
  namespace: secure-space
subjects:
- kind: ServiceAccount
  name: secure-operator
  namespace: secure-space
roleRef:
  kind: Role
  name: secret-reader
  apiGroup: rbac.authorization.k8s.io
EOF

echo "=== ClusterRoleBinding: developer -> cluster-pod-reader ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: cluster-read-pods-developer
subjects:
- kind: ServiceAccount
  name: developer
  namespace: development
roleRef:
  kind: ClusterRole
  name: cluster-pod-reader
  apiGroup: rbac.authorization.k8s.io
EOF

echo "=== RoleBinding: devops-engineer -> devops-deployer ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: devops-access
  namespace: development
subjects:
- kind: ServiceAccount
  name: devops-engineer
  namespace: development
roleRef:
  kind: Role
  name: devops-deployer
  apiGroup: rbac.authorization.k8s.io
EOF

echo "=== RoleBinding: product-owner-sales -> namespace-admin ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: namespace-admin-binding
  namespace: sales
subjects:
- kind: ServiceAccount
  name: product-owner-sales
  namespace: sales
roleRef:
  kind: Role
  name: namespace-admin
  apiGroup: rbac.authorization.k8s.io
EOF

echo "=== RoleBinding: product-owner-zhku -> namespace-admin ==="
kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: namespace-admin-binding
  namespace: zhku
subjects:
- kind: ServiceAccount
  name: product-owner-zhku
  namespace: zhku
roleRef:
  kind: Role
  name: namespace-admin
  apiGroup: rbac.authorization.k8s.io
EOF

echo "=== Привязки созданы ==="
kubectl get rolebindings -n secure-space
kubectl get rolebindings -n development
kubectl get rolebindings -n sales
kubectl get rolebindings -n zhku
kubectl get clusterrolebindings | grep cluster-read-pods
