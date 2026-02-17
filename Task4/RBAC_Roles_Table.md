# Таблица ролей RBAC для PropDevelopment

| Роль | Права роли | Группы пользователей |
|------|------------|----------------------|
| secret-reader | get, list для secrets в namespace secure-space | Специалист по ИБ |
| cluster-pod-reader | get, list, watch для pods во всём кластере | Разработчики, аналитики, менеджеры (только просмотр) |
| devops-deployer | create, update, delete, patch, get, list для pods, deployments, services в namespace development | DevOps-инженеры |
| namespace-admin | Полный доступ (create, update, delete, patch, get, list, watch) к pods, deployments, services, configmaps в своём namespace | Владельцы продуктов, инженеры по эксплуатации (по доменам: sales, zhku, finance, data) |
