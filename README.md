# Wisecow Application – DevOps Assignment

A containerized Wisecow application deployed on Kubernetes with an automated Docker build and push pipeline using GitHub Actions.

## Technologies Used

- Docker
- Kubernetes
- Git and GitHub
- GitHub Actions
- GitHub Container Registry (GHCR)
- Ubuntu
- Bash Scripting

## Project Structure

```text
wisecow/
├── .github/workflows/docker-build.yml
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
├── scripts/
│   ├── system_health.sh
│   └── app_health_check.sh
├── Dockerfile
├── wisecow.sh
└── README.md
```

## 1. Docker Setup

Build the image:

```bash
docker build -t wisecow:v1 .
```

Run the container:

```bash
docker run -d --name wisecow-app -p 4499:4499 wisecow:v1
```

Access: http://localhost:4499

## 2. Kubernetes Deployment

```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
```

Verify:

```bash
kubectl get pods
kubectl get services
```

Access using port forwarding:

```bash
kubectl port-forward service/wisecow-service 18080:4499
```

Open http://localhost:18080

## 3. GitHub Actions CI Pipeline

The workflow runs when changes are pushed to the main branch.

Pipeline steps:

1. Checkout source code.
2. Set up Docker Buildx.
3. Authenticate with GitHub Container Registry.
4. Build the Docker image.
5. Push the image to GHCR.

Docker image:

```text
ghcr.io/josh-202323/accuknox-devops-assignment:latest
```

## 4. Bash Scripts

### System Health Monitoring

File: `scripts/system_health.sh`

Displays CPU, memory, disk usage and system uptime.

Run:

```bash
bash scripts/system_health.sh
```

### Application Health Check

File: `scripts/app_health_check.sh`

Checks whether the application is responding.

Run:

```bash
bash scripts/app_health_check.sh http://localhost:4499
```

## 5. GitHub Repository

Repository: https://github.com/Josh-202323/accuknox-devops-assignment

GHCR Package: https://github.com/users/Josh-202323/packages/container/package/accuknox-devops-assignment

## 6. Implementation Status

- Docker image build and container execution completed.
- Kubernetes deployment with two replicas configured.
- Kubernetes service configured.
- Local application access verified using port forwarding.
- GitHub Actions build and push workflow successful.
- Docker image published to GHCR.
- Bash monitoring and health-check scripts included.

## Note

TLS configuration and automatic deployment to a remote Kubernetes cluster are not implemented in this version.