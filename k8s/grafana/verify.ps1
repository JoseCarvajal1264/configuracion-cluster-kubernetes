$ErrorActionPreference = "Stop"

$namespace = "grafana-lab"

Write-Host "=== DEPLOYMENT ==="
kubectl get deployment grafana -n $namespace

Write-Host "`n=== REPLICASET ==="
kubectl get rs -n $namespace -l app=grafana

Write-Host "`n=== PODS ==="
kubectl get pods -n $namespace -l app=grafana -o wide

Write-Host "`n=== SERVICE ==="
kubectl get service grafana -n $namespace

Write-Host "`n=== HEALTH ==="
kubectl run grafana-health -n $namespace --image=curlimages/curl:8.12.1 --restart=Never --rm -i --quiet -- -s http://grafana.grafana-lab.svc.cluster.local:3000/api/health
