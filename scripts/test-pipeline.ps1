Write-Host "🚀 Testing CI/CD Pipeline Components..." -ForegroundColor Cyan

Write-Host "1. Checking Kubernetes manifests..." -ForegroundColor Yellow
kubectl apply -f k8s\base\ --dry-run=client --validate=true
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Kubernetes manifests are valid" -ForegroundColor Green
} else {
    Write-Host "❌ Kubernetes manifests validation failed" -ForegroundColor Red
    exit 1
}

Write-Host "2. Checking Dockerfile..." -ForegroundColor Yellow
if (Test-Path "Dockerfile") {
    Write-Host "✅ Dockerfile exists" -ForegroundColor Green
} else {
    Write-Host "❌ Dockerfile not found" -ForegroundColor Red
    exit 1
}

Write-Host "3. Checking workflow file..." -ForegroundColor Yellow
if (Test-Path ".github\workflows\ci-cd.yml") {
    Write-Host "✅ CI/CD workflow file exists" -ForegroundColor Green
} else {
    Write-Host "❌ CI/CD workflow file not found" -ForegroundColor Red
    exit 1
}

Write-Host "🎉 Basic CI/CD setup validation passed!" -ForegroundColor Green
Read-Host "Press Enter to continue"
