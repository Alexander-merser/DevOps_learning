# 06. Kubernetes

## Что изучить

- Архитектура: control plane, kubelet, kube-proxy
- Объекты: Pod, Deployment, Service, ConfigMap, Secret, Ingress
- Namespaces, Labels, Selectors
- Probes: liveness, readiness, startup
- Resources: requests/limits
- StatefulSet, DaemonSet, Job, CronJob
- RBAC, ServiceAccount
- Helm (обзорно)

## Манифесты

- [deployment.yaml](./manifests/deployment.yaml)
- [service.yaml](./manifests/service.yaml)
- [configmap.yaml](./manifests/configmap.yaml)

## Локальный кластер

```bash
kind create cluster --name devops-lab
kubectl apply -f manifests/
kubectl get pods,svc
```
