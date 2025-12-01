#  Microservice Deployment on AWS ECS using Terraform & GitHub Actions

This project demonstrates a fully automated **CI/CD pipeline** deploying a **Node.js microservice** to **Amazon ECS Fargate** using **Terraform** and **GitHub Actions**.

---

## What’s Inside?

-  **Node.js Microservice** (`app.js`)  
-  **Dockerfile** to containerize the app  
-  **Terraform** infrastructure-as-code for AWS  
-  **GitHub Actions CI/CD** workflow  
-  **CloudWatch Observability** setup  

---

# 1.  Infrastructure Overview

Terraform provisions the following AWS resources:

###  Core Components

- **ECR Repository** – stores Docker images  
- **ECS Cluster (Fargate)**  
- **ECS Task Definition** – references image from ECR  
- **ECS Service** behind an **Application Load Balancer (ALB)**  
- **IAM Roles** for ECS, Execution Role, Task Role  
- **CloudWatch Log Group**  
- **Security Groups** following least-privilege  

---

# 2.  Deploying Infrastructure With Terraform

##  Prerequisites

Ensure you have:

- Terraform **v1.1+**  
- AWS CLI installed & configured  
- IAM permissions:  
  - `AmazonEC2ContainerRegistryFullAccess`  
  - `AmazonECSFullAccess`  
  - `IAMFullAccess`  
  - `CloudWatchFullAccess`  

---

##  Deployment Steps

```bash
# 1. Clone the repository
git clone https://github.com/<your repo>
cd <project>

# 2. Initialize Terraform
terraform init

# 3. Validate configuration
terraform validate

# 4. Preview changes
terraform plan

# 5. Deploy infrastructure
terraform apply -auto-approve



------------------------------------------------------------------------
## 📤 Terraform Output

After deployment, Terraform provides the following values:

- **ECR Repository URL**
- **ALB DNS Name**
- **ECS Cluster Name**
- **CloudWatch Log Group Name**

These values are required for configuring the CI/CD pipeline.

---

# 3. 🔄 CI/CD with GitHub Actions

📁 Workflow file:  
**`.github/workflows/deploy.yml`**

### The CI/CD pipeline performs:

✔ Checkout source code  
✔ Login to AWS  
✔ Build & tag Docker image  
✔ Push image to Amazon ECR  
✔ Register a new ECS Task Definition  
✔ Trigger ECS Service deployment  

---

## 3.1 🔐 Required GitHub Secrets

Navigate to:

**GitHub Repo → Settings → Secrets → Actions → New Repository Secret**

Add the following:

| Secret Name | Purpose |
|-------------|----------|
| `AWS_ACCESS_KEY_ID` | AWS access key |
| `AWS_SECRET_ACCESS_KEY` | AWS secret key |
| `AWS_REGION` | e.g., `ap-south-1` |
| `ECR_REPOSITORY` | Your ECR repo name |
| `ECS_CLUSTER` | Output from Terraform |
| `ECS_SERVICE` | Output from Terraform |
| `CONTAINER_NAME` | Container name used in task definition |

---

# 4. ▶️ Running the CI/CD Pipeline

Once secrets are configured, simply **push code to the `main` or `master` branch`.**

GitHub Actions will automatically:

1. Build Docker image  
2. Push image to ECR  
3. Update ECS task definition  
4. Redeploy ECS service  

✨ **No manual deployment required!**

---

# 5. 🌐 Accessing the Microservice

Use the ALB DNS output from Terraform:


Expected response:



---

# 6. 📡 Observability & Monitoring

Terraform configures complete observability using **Amazon CloudWatch**.

---

## 6.2  ECS Metrics

| Metric | Description |
|--------|-------------|
| **CPUUtilization** | Helps scale tasks based on CPU load |
| **MemoryUtilization** | Detects memory leaks or overuse |
| **RunningTaskCount** | Indicates service/task health |
| **ALB 4XX / 5XX errors** | Tracks application-level issues |

---

## 6.3  ALB Target Group Health

Monitor:

- Healthy hosts  
- Unhealthy hosts  

If any task becomes unhealthy → ECS automatically replaces it.

---

## 6.4  Optional Dashboards

You can create CloudWatch dashboards for:

- ECS CPU & Memory  
- ALB traffic  
- Error logs  
- Task restart count  

---

## 6.5  Optional Alerts & Alarms

Create CloudWatch alarms for:

- High CPU (>70%)  
- High Memory (>80%)  
- ALB 5xx errors  
- Unhealthy ECS tasks  

Alerting options:

- SNS Email  
- Slack Webhook  
- PagerDuty / Opsgenie  

---

# 7.  Local Testing Before Deployment

Run the microservice locally:

```bash
npm install
npm start


Then do 
curl localhost:3000



