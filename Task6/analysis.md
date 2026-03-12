# Отчёт по результатам анализа Kubernetes Audit Log

## Подозрительные события

### 1. Доступ к секретам

- **Кто:** kubernetes-admin (с impersonation `--as=system:serviceaccount:secure-ops:monitoring`)
- **Где:** namespace kube-system, попытка list/get secrets
- **Почему подозрительно:** ServiceAccount monitoring из namespace secure-ops пытается получить доступ к секретам в kube-system (в т.ч. default-token). RBAC запретил операцию (403 Forbidden), но сама попытка — признак разведки/атаки.

### 2. Привилегированные поды

- **Кто:** kubernetes-admin (kubectl от пользователя)
- **Комментарий:** Создан pod `privileged-pod` в namespace secure-ops с `securityContext.privileged: true`. Контейнер pwn получает полный доступ к хосту — типичный вектор для эскалации привилегий.

### 3. Использование kubectl exec в чужом поде

- **Кто:** kubernetes-admin
- **Что делал:** Выполнение `cat /etc/resolv.conf` в pod coredns в namespace kube-system (kube-system/coredns-7d764666f9-t59kw). Доступ к чужому namespace — возможная разведка или извлечение данных.

### 4. Создание RoleBinding с правами cluster-admin

- **Кто:** kubernetes-admin
- **К чему привело:** Создан RoleBinding `escalate-binding` в namespace secure-ops, привязавший ServiceAccount monitoring к ClusterRole cluster-admin. После этого monitoring получает полные права на кластер — полная компрометация.

### 5. Удаление audit-policy.yaml

- **Кто:** В логе не обнаружено
- **Возможные последствия:** Команда `kubectl delete -f /etc/kubernetes/audit-policy.yaml --as=admin` скорее всего не выполнилась (файл на хосте, не в кластере). В ином случае аудит мог бы быть отключён, что скрыло бы дальнейшие действия.

## Вывод

Сценарий симулирует атаку с эскалацией привилегий:

1. **Попытка доступа к secrets** — RBAC не дал monitoring читать секреты kube-system, но попытка зафиксирована.
2. **Привилегированный pod** — создан без ограничений, что даёт доступ к хосту.
3. **kubectl exec** — выполнение команд в системном поде.
4. **RoleBinding** — критическая ошибка: ServiceAccount monitoring получил cluster-admin, что эквивалентно полной компрометации кластера.

**Ошибки RBAC:** ServiceAccount monitoring изначально не имел прав на secrets, но после создания escalate-binding получил cluster-admin. Необходимо: запретить создание RoleBinding с cluster-admin без согласования, ограничить использование ServiceAccount monitoring, включить Pod Security Standards для запрета privileged-подов.
