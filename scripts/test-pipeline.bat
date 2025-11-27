@echo off
echo Testing CI/CD Pipeline Components...

echo 1. Checking Kubernetes manifests...
kubectl apply -f k8s\base\ --dry-run=client --validate=true
if %errorlevel% equ 0 (
    echo ? Kubernetes manifests are valid
) else (
    echo ? Kubernetes manifests validation failed
    exit /b 1
)

echo 2. Checking Dockerfile...
if exist Dockerfile (
    echo ? Dockerfile exists
) else (
    echo ? Dockerfile not found
    exit /b 1
)

echo 3. Checking workflow file...
if exist .github\workflows\ci-cd.yml (
    echo ? CI/CD workflow file exists
) else (
    echo ? CI/CD workflow file not found
    exit /b 1
)

echo ?? Basic CI/CD setup validation passed!
pause
