# Automated Cloud Infrastructure Pipeline

A full end-to-end infrastructure pipeline built to mirror and practice the tools used in my day-to-day work environment. Provisions a complete AWS environment using Infrastructure as Code and deploys a containerized application behind a reverse proxy.

## Overview

This project was built to get hands-on with the core tools used in modern cloud infrastructure — Terraform for provisioning, Ansible for configuration management, and Docker for containerized deployments. The architecture mirrors patterns used in real enterprise AWS environments.

## Architecture

```
Terraform → Provisions AWS infrastructure
Ansible   → Configures EC2 over SSH
Docker    → Runs the application container
NGINX     → Reverse proxy on port 80
S3        → Remote Terraform state backend
```

## Stack

| Tool | Purpose |
|------|---------|
| Terraform | Provisions VPC, EC2, security groups, networking |
| Ansible | Installs Docker and NGINX, deploys app container |
| Docker | Containerizes the Flask application |
| NGINX | Reverse proxy — receives traffic on port 80, forwards to container on port 3000 |
| AWS EC2 | Ubuntu 22.04 t2.micro instance |
| S3 | Remote state backend with versioning enabled |

## Infrastructure

- Custom VPC with public subnet, internet gateway, and route table
- Security group allowing ports 22 (SSH) and 80 (HTTP)
- EC2 instance running Ubuntu 22.04 LTS
- IAM key pair for SSH access
- Terraform state stored remotely in S3

## Project Structure

```
infra_lab/
├── terraform/
│   ├── main.tf          # VPC, EC2, security groups, networking
│   ├── providers.tf     # AWS provider + S3 remote state backend
│   ├── variables.tf     # Input variables
│   └── outputs.tf       # EC2 public IP output
├── ansible/
│   ├── inventory.ini    # EC2 connection settings
│   ├── playbook.yml     # Orchestrates roles
│   └── roles/
│       ├── docker/      # Installs Docker CE and NGINX
│       └── app/         # Deploys container and configures proxy
└── app/
    ├── Dockerfile       # Builds the Flask container image
    └── server.py        # Flask app served on port 3000
```

## How to Use

**Prerequisites:**
- Terraform installed
- Ansible installed
- AWS CLI configured
- SSH key pair

**Provision infrastructure:**
```bash
cd terraform/
terraform init
terraform apply
```

**Configure the server:**
```bash
cd ansible/
ansible-playbook -i inventory.ini playbook.yml
```

**Destroy when done:**
```bash
cd terraform/
terraform destroy
```

## Notes

- Built and tested from WSL on Windows
- Mirrors infrastructure patterns used in a defense-focused cloud environment
- State file stored in S3 with versioning enabled for rollback capability