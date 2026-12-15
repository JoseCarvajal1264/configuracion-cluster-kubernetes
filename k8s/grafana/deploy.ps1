$ErrorActionPreference = "Stop"

$namespace = "grafana-lab"
$root = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $root

Set-Location $PSScriptRoot

kubectl apply -k .
kubectl rollout status deployment/grafana -n $namespace --timeout=180s

Write-Host ""
Write-Host "Grafana disponible en: http://localhost:30030"
Write-Host "Usuario: admin"
Write-Host "Password: grafana-lab-2026"

kubectl get deployments,pods,rs,svc -n $namespace -o wide
