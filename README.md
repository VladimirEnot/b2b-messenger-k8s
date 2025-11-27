# B2B Messenger - Production Kubernetes Deployment

🚀 Enterprise-grade messaging platform deployed on Kubernetes

## Architecture

- **Frontend**: Nginx with health checks
- **Database**: PostgreSQL with persistence
- **Cache**: Redis for sessions
- **CI/CD**: GitHub Actions validation
- **Monitoring**: Health checks, readiness/liveness probes

## Quick Start

\\\ash
# Deploy to Kubernetes
kubectl apply -f k8s/base/ -n messenger-bank
\\\

## Project Structure

\\\
k8s/base/
├── 01-namespace.yaml       # Client isolation
├── 02-configmap.yaml       # Application config
├── 03-secret.yaml          # Sensitive data
├── 04-deployment.yaml      # API deployment
├── 05-service.yaml         # Internal networking
├── 06-ingress.yaml         # External access
├── 08-postgresql.yaml      # Database
└── 09-redis.yaml           # Caching
\\\

