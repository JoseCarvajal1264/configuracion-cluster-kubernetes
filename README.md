# Laboratorio Kubernetes: Deployment y ReplicaSet con Grafana

Repositorio público: https://github.com/JoseCarvajal1264/configuracion-cluster-kubernetes

Este repositorio incluye un laboratorio práctico que despliega **Grafana** en Kubernetes mediante un **Deployment** con tres réplicas.

## Contenido

- Manifiestos Kubernetes: `k8s/grafana/`
- Informe: `Informe.md`
- Evidencias: `docs/evidencias/`
- Script de despliegue: `k8s/grafana/deploy.ps1`
- Script de comprobación: `k8s/grafana/verify.ps1`

## Despliegue rápido

Requisitos:

- Docker Desktop con Kubernetes habilitado
- `kubectl` configurado

```powershell
Set-Location ".\k8s\grafana"
.\deploy.ps1
```

Acceso:

- URL: `http://localhost:30030`
- Usuario: `admin`
- Contraseña: `grafana-lab-2026`

## Comprobación

```powershell
.\verify.ps1
```
