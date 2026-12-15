# Informe: Configuración de cluster con Deployment y ReplicaSet

**Repositorio público:** https://github.com/JoseCarvajal1264/configuracion-cluster-kubernetes

## 1. Plataforma seleccionada

Se seleccionó **Grafana**, una plataforma de observabilidad usada para visualizar métricas, registros y paneles operativos. Es adecuada para demostraciones de alta disponibilidad porque puede ejecutarse con varias réplicas detrás de un Service.

### Usos

- Crear paneles de CPU, memoria y actividad de contenedores.
- Integrarse con Prometheus, Loki, Elasticsearch y bases de datos.
- Visualizar indicadores operativos y técnicos.
- Configurar alertas por correo, Teams, Slack o webhooks.
- Centralizar la supervisión de aplicaciones y microservicios.

## 2. Conceptos aplicados

### Deployment

El objeto `Deployment/grafana` administra el ciclo de vida de los Pods, aplica la configuración declarativa y mantiene el número deseado de réplicas. La política `RollingUpdate` reemplaza Pods gradualmente y permite una actualización sin interrupción.

### ReplicaSet

El Deployment crea un **ReplicaSet** que vigila la cantidad de Pods y reemplaza automáticamente aquellos que fallan o se eliminan. El campo `spec.replicas: 3` solicita tres Pods.

### Service

El `Service/grafana` usa `NodePort` y el puerto externo `30030`. Selecciona todos los Pods con la etiqueta `app: grafana` y distribuye las solicitudes entre las réplicas.

## 3. Instalación

Ejecutar desde PowerShell:

```powershell
Set-Location ".\k8s\grafana"
.\deploy.ps1
```

Comprobar el estado:

```powershell
.\verify.ps1
```

Abrir `http://localhost:30030`.

Credenciales iniciales:

- Usuario: `admin`
- Contraseña: `grafana-lab-2026`

## 4. Evidencia de funcionamiento

### Evidencia A: objetos creados

```powershell
kubectl get deployments,pods,rs,svc -n grafana-lab -o wide
```

- 1 Deployment.
- 1 ReplicaSet activo.
- 3 Pods `grafana-*` disponibles.
- 1 Service con puerto `30030`.

![Objetos Kubernetes](docs/evidencias/01-objetos-kubernetes.png)

### Evidencia B: plataforma expuesta

Abrir `http://localhost:30030` e iniciar sesión con el usuario `admin`.

![Grafana dashboard](docs/evidencias/02-grafana-dashboard.png)

### Evidencia C: prueba de autorrecuperación

Eliminar uno de los Pods:

```powershell
$pod = kubectl get pods -n grafana-lab -l app=grafana -o jsonpath='{.items[0].metadata.name}'
kubectl delete pod $pod -n grafana-lab
kubectl get pods -n grafana-lab -w
```

El ReplicaSet debe crear otro Pod y volver a dejar 3 réplicas disponibles.

![Autorrecuperación](docs/evidencias/04-autorreparacion.png)

### Evidencia D: prueba de escalamiento

```powershell
kubectl scale deployment grafana --replicas=5 -n grafana-lab
kubectl get deployment,pods,rs -n grafana-lab
```

Luego regresar a tres réplicas:

```powershell
kubectl scale deployment grafana --replicas=3 -n grafana-lab
```

![Escalamiento](docs/evidencias/05-escalamiento.png)

## 5. Limpieza

```powershell
kubectl delete -k k8s/grafana
kubectl delete namespace grafana-lab
```
