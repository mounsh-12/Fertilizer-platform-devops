
# Sri Byraweswara Traders

A cloud-native fertilizer business management application built using React, Node.js, Express, MySQL, Docker, Kubernetes, Terraform, Prometheus, Grafana, Loki, and security automation.

The project focuses on digitizing fertilizer-business operations while implementing modern DevOps, DevSecOps, monitoring, centralized logging, and AIOps practices.

> **Project status:** Core application deployment and infrastructure setup have been implemented. Frontend and backend health checks previously returned HTTP 200 OK. MySQL authentication and transaction persistence remain unresolved and must be verified before declaring the application production-ready.

---

## Table of Contents

1. Project Overview
2. Project Objectives
3. Features
4. Technology Stack
5. System Architecture
6. Project Structure
7. Prerequisites
8. Local Development Setup
9. Docker Implementation
10. Kubernetes Deployment
11. Terraform Infrastructure
12. Monitoring and Observability
13. Centralized Logging
14. Security Implementation
15. AIOps Implementation
16. CI/CD
17. Application Verification
18. Troubleshooting
19. Security Considerations
20. Final Acceptance Checklist
21. Future Improvements
22. Conclusion

---

## 1. Project Overview

Sri Byraweswara Traders is a fertilizer business management application designed to digitize business operations that were previously managed manually.

The project combines a business management application with a cloud-native infrastructure and DevOps ecosystem.

The application uses:

- React for the frontend.
- Node.js and Express for backend APIs.
- MySQL for database storage.
- Docker for containerization.
- Kubernetes for application orchestration.
- Terraform for infrastructure automation.
- Prometheus and Grafana for monitoring.
- Loki and Grafana Alloy for centralized logging.
- Gitleaks, npm audit, and Trivy for security scanning.
- Python Isolation Forest for AIOps anomaly detection.

The application is deployed on a local Kubernetes environment using Docker Desktop.

---

## 2. Project Objectives

The main objectives are:

- Digitize fertilizer business operations.
- Provide an administrative web interface.
- Develop REST APIs for business operations.
- Store application information in MySQL.
- Containerize the frontend and backend.
- Deploy application components using Kubernetes.
- Automate infrastructure provisioning using Terraform.
- Monitor application and infrastructure health.
- Centralize application logs.
- Identify security vulnerabilities.
- Implement automated anomaly detection using AIOps.

---

## 3. Features

### Application Features

- Administrative dashboard.
- Fertilizer management.
- Supplier management.
- Inventory management.
- Purchase management.
- Farmer management.
- Sales management.
- Payment management.
- Farmer credit management.
- Invoice management.
- Reports.

The availability of each business workflow should be confirmed through end-to-end application testing.

### DevOps Features

- Docker-based containerization.
- Kubernetes deployments.
- Kubernetes services.
- Persistent storage for MySQL.
- Terraform infrastructure management.
- Application health checks.
- Container resource limits.
- Non-root container execution.

### Monitoring Features

- Prometheus metrics collection.
- Grafana dashboards.
- Alertmanager integration.
- Node Exporter.
- Kubernetes resource monitoring.

### Logging Features

- Grafana Loki.
- Grafana Alloy.
- Centralized container log collection.
- Log querying and investigation.

### Security Features

- Gitleaks secret scanning.
- npm audit dependency scanning.
- Trivy container image scanning.
- Non-root containers.
- Read-only root filesystems where configured.
- Linux capability restrictions.
- Seccomp security profiles.
- Disabled privilege escalation.

### AIOps Features

- Python-based anomaly detection.
- Isolation Forest algorithm.
- Automated monitoring workflow.

---

## 4. Technology Stack

| Category | Technology |
|---|---|
| Frontend | React |
| Frontend Build Tool | Vite |
| Styling | Tailwind CSS |
| Backend | Node.js |
| Backend Framework | Express.js |
| Database | MySQL 8.4 |
| Web Server | Nginx |
| Containerization | Docker |
| Orchestration | Kubernetes |
| Infrastructure as Code | Terraform |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Alerting | Alertmanager |
| Metrics Exporter | Node Exporter |
| Logging | Grafana Loki |
| Log Collection | Grafana Alloy |
| Security Scanning | Gitleaks |
| Dependency Scanning | npm audit |
| Image Scanning | Trivy |
| AIOps | Python |
| Anomaly Detection | Isolation Forest |
| CI/CD | GitHub Actions |

---

## 5. System Architecture

### Application Architecture

    Administrator
         |
         v
    React Frontend
         |
         v
    Nginx Container
         |
         v
    Node.js / Express Backend
         |
         v
    MySQL Database
         |
         v
    Persistent Storage

### DevOps Architecture

    Source Code
         |
         v
    GitHub Repository
         |
         v
    GitHub Actions
         |
         v
    Security Checks
         |
         v
    Docker Images
         |
         v
    Kubernetes
         |
         v
    Application Deployment

### Monitoring Architecture

    Kubernetes Workloads
         |
         v
    Prometheus
         |
         v
    Grafana
         |
         v
    Monitoring Dashboards

    Application Logs
         |
         v
    Grafana Alloy
         |
         v
    Loki
         |
         v
    Grafana Log Exploration

---

## 6. Project Structure

The following is a logical overview of the repository. Adjust the optional directories to match the actual files in your repository.

    sri-byraweswara-traders/
    |
    |-- frontend/
    |   |-- src/
    |   |-- public/
    |   |-- package.json
    |   |-- Dockerfile
    |   |-- nginx.conf
    |   |-- vite.config.js
    |   |-- index.html
    |
    |-- backend/
    |   |-- server.js
    |   |-- routes/
    |   |-- controllers/
    |   |-- models/
    |   |-- middleware/
    |   |-- package.json
    |   |-- Dockerfile
    |
    |-- infrastructure/
    |   |-- terraform/
    |
    |-- .github/
    |   |-- workflows/
    |
    |-- README.md
    |-- .gitignore

Additional directories may contain Kubernetes manifests, monitoring configurations, AIOps scripts, and security configurations.

---

## 7. Prerequisites

Install the following tools:

- Git
- Node.js
- npm
- Docker Desktop
- Kubernetes
- kubectl
- Terraform
- MySQL client
- Python 3

Verify installations:

    node --version
    npm --version
    docker --version
    kubectl version --client
    terraform version
    python3 --version

Check Kubernetes:

    kubectl config current-context

    kubectl get nodes

The commands in this README assume Docker Desktop Kubernetes is the active cluster.

---

## 8. Local Development Setup

### Frontend Setup

Navigate to the frontend directory:

    cd frontend

Install dependencies:

    npm install

Start the development server:

    npm run dev

Create a production build:

    npm run build

The production build is generated inside:

    frontend/dist/

### Backend Setup

Open another terminal.

Navigate to the backend directory:

    cd backend

Install dependencies:

    npm install

Start the development server:

    npm run dev

The backend Kubernetes service uses port 5001.

The backend health endpoint used during project verification is:

    /api/health

Create a local `.env` file containing the required development environment variables.

Never commit actual credentials or secrets to Git.

---

## 9. Docker Implementation

Docker is used to package the frontend and backend into independent container images.

### Frontend Image

Build the frontend image from the repository root:

    docker build -t fertilizer-frontend:local ./frontend

The frontend production image uses an unprivileged Nginx runtime.

Its container listening port is 8080.

### Backend Image

Build the backend image:

    docker build -t fertilizer-backend:local ./backend

The backend container listens on port 5001.

### Verify Docker Images

    docker images

### Check Running Containers

    docker ps

### Inspect Container Logs

    docker logs <container-name>

The Kubernetes cluster must have access to the built images. Local Docker image availability should not be assumed to guarantee availability inside every Kubernetes runtime.

---

## 10. Kubernetes Deployment

The application is deployed in the following namespace:

    fertilizer-platform

### Check Namespace

    kubectl get namespace fertilizer-platform

### View Application Resources

    kubectl get deployments -n fertilizer-platform

    kubectl get pods -n fertilizer-platform

    kubectl get services -n fertilizer-platform

### Check StatefulSets and Storage

    kubectl get statefulsets -n fertilizer-platform

    kubectl get pvc -n fertilizer-platform

### Check Deployment Status

    kubectl rollout status deployment/frontend -n fertilizer-platform

    kubectl rollout status deployment/backend -n fertilizer-platform

### Check MySQL Deployment

    kubectl rollout status statefulset/mysql -n fertilizer-platform

### Frontend Access

Forward the frontend service:

    kubectl port-forward svc/frontend 8080:80 -n fertilizer-platform

Open the application:

    http://localhost:8080

### Backend Access

Forward the backend service:

    kubectl port-forward svc/backend 5001:5001 -n fertilizer-platform

Check the health endpoint:

    curl -i http://localhost:5001/api/health

A successful response should return:

    HTTP 200 OK

This verifies the health endpoint response but does not establish that database operations are working.

### Application Logs

Frontend:

    kubectl logs deployment/frontend -n fertilizer-platform --tail=100

Backend:

    kubectl logs deployment/backend -n fertilizer-platform --tail=100

MySQL:

    kubectl logs mysql-0 -n fertilizer-platform --tail=100

---

## 11. Terraform Infrastructure

Terraform is used to manage infrastructure configuration.

The Terraform configuration in:

    infrastructure/terraform/

manages the project's local Docker network.

Network name:

    sri-byraweswara-terraform-network

### Initialize Terraform

    terraform -chdir=infrastructure/terraform init

### Validate Configuration

    terraform -chdir=infrastructure/terraform validate

### Review Execution Plan

    terraform -chdir=infrastructure/terraform plan

### Apply Infrastructure

    terraform -chdir=infrastructure/terraform apply

### Check Terraform State

    terraform -chdir=infrastructure/terraform show

The infrastructure apply was previously successful, with Terraform reporting that the configuration matched the existing infrastructure.

Do not run `terraform destroy` unless intentional infrastructure removal is required.

---

## 12. Monitoring and Observability

Prometheus and Grafana are used for infrastructure and application monitoring.

Monitoring namespace:

    monitoring

### Prometheus

Prometheus collects and stores metrics from configured monitoring targets.

### Grafana

Grafana provides dashboards and visualization for monitoring data.

### Alertmanager

Alertmanager manages alert notifications generated by Prometheus alert rules.

### Node Exporter

Node Exporter provides host-level metrics.

### kube-state-metrics

kube-state-metrics provides Kubernetes resource and object-state metrics.

### Check Monitoring Resources

    kubectl get pods -n monitoring

    kubectl get services -n monitoring

Monitoring workloads were previously confirmed running.

Dashboard, datasource, alert-rule, and notification-route configuration must be validated separately.

---

## 13. Centralized Logging

The project uses Grafana Loki and Grafana Alloy.

### Loki

Loki is used for centralized log storage and querying.

### Grafana Alloy

Alloy collects and forwards logs to Loki.

### Check Running Containers

    docker ps

### Check Loki Logs

    docker logs loki --tail=100

### Check Alloy Logs

    docker logs alloy --tail=100

Loki log ingestion was previously verified through returned log entries.

---

## 14. Security Implementation

Security controls are implemented at application, container, dependency, and infrastructure levels where configured.

### Gitleaks

Gitleaks detects accidentally committed secrets.

Run:

    gitleaks detect --source . --redact

### npm audit

Run inside the frontend and backend directories:

    npm audit

Review reported dependency vulnerabilities and apply compatible updates.

### Trivy

Scan the frontend image:

    trivy image fertilizer-frontend:local

Scan the backend image:

    trivy image fertilizer-backend:local

Scan the MySQL image:

    trivy image mysql:8.4

### Container Hardening

The application containers use security controls where configured:

- Non-root users.
- Read-only root filesystem.
- Dropped Linux capabilities.
- Disabled privilege escalation.
- RuntimeDefault seccomp profile.
- Explicit writable temporary directories and application storage.

### Kubernetes Security

Security contexts are configured for application workloads, including non-root execution and restricted container privileges.

---

## 15. AIOps Implementation

The project includes an AIOps anomaly-detection workflow using Python and the Isolation Forest algorithm.

Isolation Forest is an unsupervised machine-learning algorithm used to identify unusual patterns in data.

The workflow is intended to:

1. Collect system or application monitoring data.
2. Prepare metrics for analysis.
3. Apply the anomaly-detection model.
4. Identify unusual observations.
5. Support investigation of potential operational problems.

The implementation includes an automated scheduled workflow.

Actual alerting and isolation actions should be validated independently before being treated as production incident-response automation.

---

## 16. CI/CD

GitHub Actions is included in the project's CI/CD technology stack.

The intended pipeline covers:

1. Source-code checkout.
2. Dependency installation.
3. Application build.
4. Security checks.
5. Docker image build.
6. Deployment workflow.

The actual workflow configuration in `.github/workflows/` defines which of these stages are automated.

Do not assume that every stage is automatically deployed until the workflow has been successfully executed.

---

## 17. Application Verification

The following results were recorded during project implementation.

| Component | Verification | Result |
|---|---|---|
| Frontend | Production build | Successful |
| Frontend | HTTP health/access check | HTTP 200 OK previously confirmed |
| Backend | API health endpoint | HTTP 200 OK previously confirmed |
| Kubernetes | Node readiness | Ready previously confirmed |
| Terraform | Infrastructure apply | Successful |
| Prometheus | Workload status | Running previously confirmed |
| Grafana | Workload status | Running previously confirmed |
| Alertmanager | Workload status | Running previously confirmed |
| Loki | Log ingestion | Previously verified |
| Alloy | Container status | Running previously confirmed |
| MySQL | Server response | Responded to mysqladmin ping |
| MySQL | SQL authentication | Unsuccessful |
| Transactions | Database persistence | Not verified |
| Trivy | Final remediation scan | Pending confirmation |

---

## 18. Troubleshooting

### Frontend Is Not Accessible

Check the frontend pod:

    kubectl get pods -n fertilizer-platform

Check frontend logs:

    kubectl logs deployment/frontend -n fertilizer-platform

Check the frontend service:

    kubectl get svc frontend -n fertilizer-platform

### Backend Health Endpoint Is Not Responding

Check backend pods:

    kubectl get pods -n fertilizer-platform

Check backend logs:

    kubectl logs deployment/backend -n fertilizer-platform

Check backend service:

    kubectl get svc backend -n fertilizer-platform

### MySQL Pod Status

Check MySQL:

    kubectl get pods -n fertilizer-platform

Inspect MySQL logs:

    kubectl logs mysql-0 -n fertilizer-platform

Check persistent storage:

    kubectl get pvc -n fertilizer-platform

### Kubernetes Node Status

    kubectl get nodes

    kubectl describe node desktop-control-plane

### Monitoring Issues

    kubectl get pods -n monitoring

    kubectl get services -n monitoring

Check Loki and Alloy:

    docker ps

    docker logs loki --tail=100

    docker logs alloy --tail=100

---

## 19. Security Considerations

- Do not commit `.env` files.
- Do not expose database credentials.
- Do not store passwords directly in source code.
- Use Kubernetes Secrets for sensitive configuration.
- Keep container images updated.
- Review Trivy and npm audit findings.
- Restrict unnecessary container privileges.
- Back up persistent database storage.
- Protect access to Grafana and monitoring services.
- Review Kubernetes network exposure before public deployment.

### Important MySQL Recovery Note

During final verification, SQL authentication failed for both the root account and the application account `sbt_admin`.

The observed error was:

    ERROR 1045 (28000): Access denied

The MySQL StatefulSet uses the Kubernetes Secret:

    mysql-secret

The database also uses persistent storage.

Do not delete the MySQL PVC or database data directory as an initial troubleshooting action.

Before attempting credential recovery:

1. Back up the existing database data.
2. Verify the credentials stored in `mysql-secret`.
3. Compare those credentials with the accounts initialized in the existing MySQL data directory.
4. Recover authentication without destroying existing data.
5. Verify SQL login and expected tables.
6. Test a complete application-level create/read transaction.

A successful `mysqladmin ping` only indicates that the MySQL server responds. It does not prove SQL authentication or application database access.

---

## 20. Final Acceptance Checklist

### Application

- [ ] Administrator login works.
- [ ] Fertilizer catalogue works.
- [ ] Supplier management works.
- [ ] Inventory operations work.
- [ ] Farmer management works.
- [ ] Sales operations work.
- [ ] Payment operations work.
- [ ] Invoice generation works.
- [ ] Reports display correct information.

### Database

- [ ] MySQL root authentication verified.
- [ ] Application database authentication verified.
- [ ] Expected database tables exist.
- [ ] Application can create transactions.
- [ ] Application can retrieve transactions.
- [ ] Transaction persistence verified after a controlled pod restart.
- [ ] Database backup and restore tested.

### DevOps

- [ ] Frontend production build successful.
- [ ] Backend health check successful.
- [ ] Docker images built successfully.
- [ ] Kubernetes deployments healthy.
- [ ] Persistent storage verified.
- [ ] Terraform state verified.

### Monitoring

- [ ] Prometheus metrics verified.
- [ ] Grafana datasource verified.
- [ ] Grafana dashboards verified.
- [ ] Loki log ingestion verified.
- [ ] Alloy log forwarding verified.
- [ ] Alertmanager alert routing tested.

### Security

- [ ] Gitleaks scan reviewed.
- [ ] npm audit findings reviewed.
- [ ] Frontend Trivy scan reviewed.
- [ ] Backend Trivy scan reviewed.
- [ ] MySQL Trivy scan reviewed.
- [ ] Remaining vulnerabilities documented.
- [ ] Kubernetes security contexts reviewed.

---

## 21. Future Improvements

Possible improvements after the current acceptance blockers are resolved:

- Deploy the application to a managed cloud Kubernetes environment.
- Configure a production database with tested backups.
- Configure HTTPS and a custom domain.
- Add automated database backup and recovery.
- Configure production-grade secret management.
- Add complete Grafana dashboards and alert notifications.
- Improve CI/CD deployment automation.
- Add application-level integration testing.
- Configure external SMS delivery and invoice notifications.
- Introduce disaster recovery procedures.

These are future enhancements, not claims that they are already implemented.

---

## 22. Conclusion

Sri Byraweswara Traders combines a fertilizer business management application with a modern DevOps and cloud-native platform.

The project demonstrates the integration of frontend and backend development, database infrastructure, Docker, Kubernetes, Terraform, Prometheus, Grafana, Loki, security scanning, and AIOps.

The infrastructure and monitoring foundation has been implemented, and the frontend and backend health endpoints were previously verified.

Final production acceptance depends on resolving MySQL authentication, confirming transaction persistence, completing the remaining security scans, and validating monitoring dashboards and alerting.

**Current deployment environment:** Docker Desktop Kubernetes (local environment).

**Production readiness:** Pending final application and database acceptance checks.
