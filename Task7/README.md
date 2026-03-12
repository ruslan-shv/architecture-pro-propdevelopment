kubectl create namespace audit-zone
kubectl label namespace audit-zone pod-security.kubernetes.io/enforce=restricted
kubectl apply -f insecure-manifests/01-privileged-pod.yaml

[//]: # (Error from server &#40;Forbidden&#41;: error when creating "insecure-manifests/01-privileged-pod.yaml": pods "pod-privileged" is forbidden: violates PodSecurity "restricted:latest": privileged &#40;container "nginx" must not set securityContext.privileged=true&#41;, allowPrivilegeEscalation != false &#40;container "nginx" must set securityContext.allowPrivilegeEscalation=false&#41;, unrestricted capabilities &#40;container "nginx" must set securityContext.capabilities.drop=["ALL"]&#41;, runAsNonRoot != true &#40;pod or container "nginx" must set securityContext.runAsNonRoot=true&#41;, seccompProfile &#40;pod or container "nginx" must set securityContext.seccompProfile.type to "RuntimeDefault" or "Localhost"&#41;)
kubectl apply -f insecure-manifests/02-hostpath-pod.yaml

[//]: # (Error from server &#40;Forbidden&#41;: error when creating "insecure-manifests/02-hostpath-pod.yaml": pods "pod-hostpath" is forbidden: violates PodSecurity "restricted:latest": allowPrivilegeEscalation != false &#40;container "nginx" must set securityContext.allowPrivilegeEscalation=false&#41;, unrestricted capabilities &#40;container "nginx" must set securityContext.capabilities.drop=["ALL"]&#41;, restricted volume types &#40;volume "host-data" uses restricted volume type "hostPath"&#41;, runAsNonRoot != true &#40;pod or container "nginx" must set securityContext.runAsNonRoot=true&#41;, seccompProfile &#40;pod or container "nginx" must set securityContext.seccompProfile.type to "RuntimeDefault" or "Localhost"&#41;)

kubectl apply -f insecure-manifests/03-root-user-pod.yaml

[//]: # (Error from server &#40;Forbidden&#41;: error when creating "insecure-manifests/03-root-user-pod.yaml": pods "pod-root-user" is forbidden: violates PodSecurity "restricted:latest": allowPrivilegeEscalation != false &#40;container "nginx" must set securityContext.allowPrivilegeEscalation=false&#41;, unrestricted capabilities &#40;container "nginx" must set securityContext.capabilities.drop=["ALL"]&#41;, runAsNonRoot != true &#40;container "nginx" must not set securityContext.runAsNonRoot=false&#41;, runAsUser=0 &#40;container "nginx" must not set runAsUser=0&#41;, seccompProfile &#40;pod or container "nginx" must set securityContext.seccompProfile.type to "RuntimeDefault" or "Localhost"&#41;)

## secure-manifests

kubectl apply -f secure-manifests/01-secure.yaml

[//]: # (pod/pod-privileged created)

kubectl apply -f secure-manifests/02-secure.yaml

[//]: # (pod/pod-hostpath created)

kubectl apply -f secure-manifests/03-secure.yaml

[//]: # (pod/pod-root-user created)

kubectl get pods -n audit-zone

[//]: # (NAME             READY   STATUS    RESTARTS   AGE)
[//]: # (pod-hostpath     1/1     Running   0          10s)
[//]: # (pod-privileged   1/1     Running   0          15s)
[//]: # (pod-root-user    1/1     Running   0          5s)

