Employee Management System | AWS EKS Three-Tier Application

https://img.shields.io/badge/AWS-EKS-orange https://img.shields.io/badge/IaC-Terraform-purple https://img.shields.io/badge/Orchestration-Kubernetes-blue https://img.shields.io/badge/Containers-Docker-blue https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-green

📌 Project Overview

This project demonstrates the design, deployment and automation of a containerized three-tier Employee Management application on Amazon Elastic Kubernetes Service (EKS).

The application provides complete CRUD functionality:

Create: Add employee records.
Read: Retrieve employee information.
Update: Modify employee details.
Delete: Remove employee records.

The infrastructure was provisioned using Terraform, application components were containerized using Docker, and Kubernetes was used to orchestrate workloads.

GitHub Actions automates frontend validation, Docker image builds, image publishing to Amazon ECR and deployment to Amazon EKS.

🏗️ Architecture

The application consists of three tiers.

1. Presentation Tier

Technologies: HTML, CSS, JavaScript and NGINX

NGINX serves static frontend files.
JavaScript communicates with Flask REST APIs.
Frontend containers run as Kubernetes Pods.
A Kubernetes Service provides internal connectivity.
2. Application Tier

Technologies: Python, Flask and Gunicorn

Flask implements RESTful CRUD endpoints.
Gunicorn serves the Flask application.
Backend containers run on Amazon EKS.
Kubernetes Services provide connectivity between components.
3. Database Tier

Technology: MySQL

MySQL runs as a Kubernetes StatefulSet.
Amazon EBS provides persistent database storage.
Kubernetes PersistentVolumeClaims manage storage requests.
The database is accessible through an internal Kubernetes Service.
Application Request Flow

Frontend request:

Browser → AWS ALB → Frontend Service → NGINX Pod

Backend API request:

Browser → AWS ALB → Backend Service → Flask/Gunicorn → MySQL

The AWS Application Load Balancer uses path-based routing:

Path	Destination
/	Frontend Service
/api/*	Backend Service
🛠️ Technology Stack
Category	Technologies
Cloud Provider	AWS
Infrastructure as Code	Terraform
Containerization	Docker
Container Registry	Amazon ECR
Container Orchestration	Amazon EKS
Load Balancing	AWS Application Load Balancer
Frontend	HTML, CSS, JavaScript
Web Server	NGINX
Backend	Python Flask
Application Server	Gunicorn
Database	MySQL
Persistent Storage	Amazon EBS
Version Control	Git
Source Repository	GitHub
CI/CD	GitHub Actions
Authentication	GitHub OIDC and AWS IAM
Kubernetes Authorization	RBAC
📂 Repository Structure
employee-management-eks/
│
├── frontend/
│   ├── index.html
│   ├── style.css
│   ├── app.js
│   ├── nginx.conf
│   └── Dockerfile
│
├── backend/
│   ├── app.py
│   ├── requirements.txt
│   ├── .dockerignore
│   └── Dockerfile
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   └── modules/
│       ├── vpc/
│       ├── eks/
│       └── nodegroup/
│
├── kubernetes/
│   ├── namespace/
│   ├── frontend/
│   ├── backend/
│   ├── database/
│   ├── configmap/
│   ├── ingress/
│   └── github-actions-rbac.yaml
│
└── .github/
    └── workflows/
        ├── frontend-ci.yml
        └── frontend-cd.yml
🚀 Infrastructure Provisioning

Terraform provisions the underlying AWS infrastructure.

Terraform Modules

VPC Module

Virtual Private Cloud
Public and private subnets
Route tables and networking components
Internet and NAT connectivity

EKS Module

Amazon EKS cluster
Cluster networking configuration
Kubernetes API access configuration

Node Group Module

Managed worker nodes
EC2 compute resources
Worker-node IAM configuration
Terraform Commands

Initialize Terraform:

terraform init

Review infrastructure changes:

terraform plan

Provision infrastructure:

terraform apply

Destroy Terraform-managed infrastructure:

terraform destroy

Important: Terraform operations require appropriate AWS permissions, configuration values and state management. Kubernetes-managed resources such as ALBs should be cleaned up before destroying the EKS cluster.

🐳 Containerization

The frontend and backend applications use separate Docker images.

Frontend

The frontend image uses NGINX to serve HTML, CSS and JavaScript.

docker build -t employee-frontend:v1 ./frontend
Backend

The backend image packages the Flask application and Gunicorn.

docker build -t employee-backend:v1 ./backend

Images are stored in Amazon Elastic Container Registry (ECR).

☸️ Kubernetes Deployment

The application uses Kubernetes resources including:

Namespace
Deployments
Services
ConfigMaps
Secrets
StatefulSet
PersistentVolumeClaim
Ingress
Roles and RoleBindings
Frontend

The frontend Deployment runs two NGINX replicas.

Backend

The backend Deployment runs two Flask/Gunicorn replicas.

Database

MySQL runs as a StatefulSet with EBS-backed persistent storage.

Kubernetes Services enable communication between the application components.

🔄 CI/CD Pipeline

GitHub Actions automates the frontend build and deployment process.

Git Branching Strategy

The project follows a feature-branch workflow.

main

Contains the integrated application code.
Triggers the frontend deployment workflow.

feature/delete-employee

Used to implement DELETE functionality.
Validated through a Pull Request before merging.
Continuous Integration

Workflow: .github/workflows/frontend-ci.yml

Triggered by Pull Requests targeting main, subject to configured path filters.

CI performs:

Repository checkout.
Node.js environment setup.
JavaScript syntax validation.
Docker image build.
Continuous Deployment

Workflow: .github/workflows/frontend-cd.yml

Triggered by matching pushes to main.

CD performs:

Repository checkout.
AWS authentication using GitHub OIDC.
Docker image build.
Push to Amazon ECR.
Configure EKS access.
Update the frontend Kubernetes Deployment.
Verify the rollout.

Docker images are tagged using the Git commit SHA to support deployment traceability.

🔐 Security Implementation

The project demonstrates several security practices.

GitHub OIDC Authentication

GitHub Actions authenticates to AWS using OpenID Connect and temporary credentials.

This avoids storing long-lived AWS access keys in GitHub Actions secrets.

IAM Least Privilege

The deployment role has permissions scoped to the required ECR repository and EKS cluster operations.

Kubernetes RBAC

A namespace-scoped Role and RoleBinding authorize the GitHub Actions identity to update the frontend Deployment.

Secrets Management

Database credentials are supplied to application containers using Kubernetes Secrets.

Sensitive values, Terraform state and credential files are excluded from the public Git repository.

Kubernetes Secrets should be protected using appropriate access controls and encryption. Secret manifests containing real credentials must not be committed to public repositories.

🔌 REST API Endpoints
HTTP Method	Endpoint	Description
GET	/api/employees	Retrieve employees
POST	/api/employees	Create employee
PUT	/api/employees/<id>	Update employee
DELETE	/api/employees/<id>	Delete employee
GET	/health	Backend health check
🧪 Testing and Validation

The following functionality was tested during project implementation:

Frontend HTML served successfully through NGINX.
ALB routed frontend and backend requests.
Flask retrieved employee records from MySQL.
Employee creation succeeded through the browser.
Employee information was updated successfully.
Employee deletion succeeded.
GitHub Actions CI completed successfully.
The updated frontend was deployed through the CI/CD workflow.
Example Kubernetes Verification Commands
kubectl get pods -n three-tier
kubectl get deployments -n three-tier
kubectl get services -n three-tier
kubectl get ingress -n three-tier
kubectl rollout status deployment/frontend -n three-tier
🐛 Troubleshooting Experience

Several real-world issues were investigated and resolved.

1. ECR Push Authorization Failure

Problem: Docker push returned HTTP 403 Forbidden.

Cause: IAM permissions did not cover all required ECR repository operations.

Resolution: Updated repository-scoped IAM permissions.

2. Kubernetes RBAC Authorization Failure

Problem: Kubernetes denied certain API operations.

Cause: The authenticated IAM identity lacked the required Kubernetes RBAC permissions.

Resolution: Configured appropriate Kubernetes Roles and RoleBindings.

3. GitHub OIDC Authentication Failure

Problem:

Not authorized to perform sts:AssumeRoleWithWebIdentity

Cause: The GitHub OIDC subject claim did not match the IAM role's trust policy.

Resolution: Inspected the actual OIDC token claims and updated the trust policy to match the authorized repository identity and branch.

4. GitHub Actions ECR Push Failure

Problem: Image publishing failed with HTTP 403.

Resolution: Investigated ECR manifest access permissions and corrected the deployment role's authorization.

5. Frontend API Integration

Problem: Frontend changes were not immediately reflected in the browser.

Investigation: Verified deployed image versions, browser caching, HTTP requests and application responses.

📈 Project Outcomes

Through this project, I gained hands-on experience with:

Modular Terraform infrastructure provisioning
AWS networking and EKS
Kubernetes Deployments, Services and StatefulSets
Persistent storage using Amazon EBS
Docker image creation and publishing
NGINX static content delivery
Flask REST API integration
Git branching and Pull Requests
GitHub Actions CI/CD
AWS IAM and OIDC federation
Kubernetes RBAC
Troubleshooting cloud infrastructure and application deployment issues
💰 Cost Management

The project was developed as a hands-on learning environment.

To control AWS costs, the infrastructure was designed to be removed when testing was complete.

Potential chargeable resources include:

Amazon EKS
EC2 worker nodes
Application Load Balancers
NAT Gateways
Amazon EBS volumes

Infrastructure teardown should be verified to ensure no unused chargeable resources remain.

🔮 Future Improvements

Potential enhancements include:

HTTPS using AWS Certificate Manager
Custom domain configuration
Automated backend CI/CD
Application monitoring with Prometheus and Grafana
Centralized logging
Automated integration tests
GitHub branch protection
Container vulnerability scanning
Improved secrets management using AWS Secrets Manager
Remote Terraform state management
Automated infrastructure deployment pipelines
👨‍💻 Author

Brahmaiah Kukatlapalle

AWS Cloud & DevOps Engineering Enthusiast

GitHub: https://github.com/brahmaiah-cloud-projects
