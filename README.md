# 🏗️ Vodafone Demo: Cloud Solutions Inc

This project demonstrates the deployment of a robust, scalable, and secure AWS infrastructure using **Terraform**. Designed for Cloud Solutions Inc., it leverages modern DevOps practices to support a global web application serving thousands of users.

---

## 📋 Project Scope
The goal was to design a production-ready environment focusing on:
* **Compute Resources:** Managed Kubernetes (EKS).
* **Network Layer:** Highly available VPC design.
* **Load Balancing:** Automated ingress management.
* **Storage:** Persistent volume management for containers.
* **Monitoring & Logging:** Full-stack observability.

---

## 🛠️ Tech Stack & Architecture

| Component | Technology | Description |
| :--- | :--- | :--- |
| **State Management** | AWS S3 | Stores the Terraform state file securely. |
| **Network Layer** | [AWS VPC Module](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws/latest) | Multi-AZ setup with public/private subnets. |
| **Compute** | [AWS EKS Module](https://registry.terraform.io/modules/terraform-aws-modules/eks/aws/latest) | Managed Kubernetes cluster for scalability. |
| **Addons** | [AWS EKS Blueprint Addons](https://registry.terraform.io/modules/aws-ia/eks-blueprints-addons/aws/latest) | Managed Kubernetes cluster addons. |
| **Scaling** | Karpenter | Just-in-time node provisioning based on pod load. |
| **Ingress** | AWS Load Balancer Controller | Manages ALBs/NLBs automatically. |
| **Monitoring** | Prometheus & Grafana | Real-time metrics and visualization. |
| **Logging** | AWS CloudWatch | Centralized log management. |

---

## 🚀 Getting Started

### 1. Prerequisites
* [Terraform](https://www.terraform.io/downloads.html) installed.
* [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) installed.
* An active [AWS Account](https://signin.aws.amazon.com/signup?request_type=register).

### 2. Configure Credentials
First you need to create you [AWS Access Key](https://repost.aws/knowledge-center/create-access-key) with the permissions necessaries for each component then you can authenticate using one of the following methods:

**Method A: AWS Configure** \
Use `aws configure` and put the values from your recent access key

**Method B: AWS Credentials File** \
Update your `~/.aws/credentials` file:
```ini
[default]
aws_access_key_id = YOUR_ACCESS_KEY
aws_secret_access_key = YOUR_SECRET_KEY
```

**Method C: Terraform Variables** \
Create a file named terraform.tfvars in the terraform folder:
```ini

aws_access_key = "YOUR_ACCESS_KEY"
aws_secret_key = "YOUR_SECRET_KEY"
```

### 3. Deployment
Run the following commands in order:
```ini


# Initialize the project and download modules
terraform init

# Preview the infrastructure changes
terraform plan

# Deploy the infrastructure
terraform apply
```
### ***IMPORTANT !*** 
To avoid unnecessary AWS costs, remember to run `terraform destroy` when the project is no longer needed.

---

## 💡 Design Decisions
Elastic Kubernetes Service (EKS): Chosen over standard EC2 instances to provide a robust, cloud-native environment that handles high-traffic container orchestration more efficiently.

Modular Approach: Utilized industry-standard modules (VPC, EKS, EKS-Blueprints) to ensure the code is maintainable and follows AWS Best Practices.

Observability: Integrated the EKS Blueprints Add-ons to centralize management of Prometheus and Grafana.

Flexibility: Used a combination of locals and variables to demonstrate best practices in Terraform configuration management.

---

## 🔧 Add-ons Included
The cluster is pre-configured with the following essential controllers:

Karpenter: For efficient node auto-scaling.

CoreDNS / Kube-Proxy / VPC CNI: Core networking.

EBS CSI Driver: For persistent storage support.

Nginx Ingress: For managing external traffic.



