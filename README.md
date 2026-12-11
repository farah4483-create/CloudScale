# CloudScale - Cloud Computing & DevOps Project

## 1. Project Information

**University:** Libyan International University  
**Course:** Cloud Computing & DevOps Engineering  
**Instructor:** M.Sc. Abdelhakim Rashid  

### Team Members

- Farah Aref - 4483
- Rowaid Elfallah - 4461

## 2. Project Description

CloudScale is a containerized web application deployed on Microsoft Azure using Infrastructure as Code (IaC).

The project demonstrates automated application building, testing, infrastructure provisioning, and cloud deployment using Docker, OpenTofu, and GitHub Actions.

## 3. Technologies Used

- HTML and CSS
- Docker
- Docker Hub
- Terraform / OpenTofu
- Microsoft Azure
- Azure Container Instances (ACI)
- GitHub Actions
- Azure CLI
- OpenID Connect (OIDC)

## 4. System Architecture

```mermaid
flowchart TD
    A[Developers] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Build and Test]
    D --> E[Terraform Plan on PR]
    D --> F[Production Approval]
    F --> G[Docker Build and Push]
    G --> H[Docker Hub]
    F --> I[OpenTofu Apply]
    I --> J[Azure Resource Group]
    I --> M[Azure Storage - Remote State]
    J --> K[Azure Container Instance]
    H --> K
    K --> L[Public Web Application]
```

## 5. Project Structure

```text
CloudScale/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── .gitignore
├── .terraform.lock.hcl
├── Dockerfile
├── backend.tf
├── main.tf
├── variables.tf
├── index.html
├── style.css
└── README.md
```

## 6. Docker Implementation

Build the Docker image:

```bash
docker build -t cloudscale:test .
```

Run the container locally:

```bash
docker run -d -p 8080:80 --name cloudscale cloudscale:test
```

Open the application:

http://localhost:8080

Login to Docker Hub:

```bash
docker login
```

Tag and push the image:

```bash
docker tag cloudscale:test farah4483/cloudscale:latest
docker push farah4483/cloudscale:latest
```

Docker Hub Repository:

https://hub.docker.com/r/farah4483/cloudscale

## 7. Infrastructure as Code

OpenTofu is used to provision and manage Azure infrastructure.

### Azure Resources

- Resource Group: cloudscale-rg
- Container Instance: cloudscale-container
- Container Location: France Central
- Operating System: Linux
- CPU: 1
- Memory: 1.5 GB
- Public Port: 80
- Remote State: Azure Storage

### OpenTofu Commands

Authenticate with Azure:

```bash
az login
```

Initialize the configuration:

```bash
tofu init
```

Validate the configuration:

```bash
tofu validate
```

Preview infrastructure changes:

```bash
tofu plan
```

Apply infrastructure changes after reviewing the plan:

```bash
tofu apply
```

Required authentication, backend access, and input variables must be configured securely before running these commands.

## 8. GitHub Actions CI/CD Pipeline

The pipeline automates the build, testing, planning, and deployment processes.

### Continuous Integration (CI)

1. Checkout the source code.
2. Build the Docker image.
3. Run the Docker container.
4. Test the website using curl.
5. Execute Terraform Plan on pull requests.

### Continuous Deployment (CD)

1. Trigger the workflow after changes are merged into main.
2. Require manual production approval.
3. Authenticate with Docker Hub.
4. Build and push the Docker image.
5. Initialize and validate OpenTofu.
6. Generate an infrastructure plan.
7. Apply the infrastructure changes.
8. Verify the deployed website.

## 9. Security

The project uses GitHub Secrets to protect authentication information.

Azure authentication uses OpenID Connect (OIDC).

Production deployment requires manual approval.

Terraform state files and sensitive local configuration files are excluded from Git using .gitignore.

## 10. Step-by-Step Implementation

1. Create the CloudScale web application.
2. Develop the HTML and CSS files.
3. Create the Dockerfile.
4. Build and test the container locally.
5. Push the Docker image to Docker Hub.
6. Configure Microsoft Azure authentication.
7. Create the OpenTofu infrastructure configuration.
8. Configure the remote state backend.
9. Configure GitHub Secrets.
10. Create the CI/CD workflow.
11. Configure production deployment approval.
12. Create a pull request to test infrastructure planning.
13. Merge the successful pull request into main.
14. Approve the production deployment.
15. Execute OpenTofu Apply.
16. Verify the deployed application.

## 11. Screenshots

### 1. Docker Build
![Docker Build](screenshots/docker-build.png)

### 2. Docker Push
![Docker Push](screenshots/docker-push.png)

### 3. Terraform Plan
![Terraform Plan](screenshots/terraform-plan.png.jpg)

### 4. Terraform Apply
![Terraform Apply](screenshots/terraform-apply.jpg)

### 5. Pull Request Plan
![Pull Request Plan](screenshots/pull-request-plan.png)

### 6. CI/CD Pipeline Success
![Pipeline Success](screenshots/pipeline-success.jpg)

### 7. Live Website
![Live Website](screenshots/live-website.png)

### 8. Azure Resource Group
![Azure Resource Group](screenshots/azure-resource-group.png)


## 12. Results

The CloudScale application was successfully built, tested, and deployed to Azure.

GitHub Actions successfully executed the OpenTofu planning and deployment stages.

## 13. Conclusion

This project demonstrates the practical implementation of containerization, Infrastructure as Code, cloud computing, secure authentication, and automated CI/CD deployment.

## 14. GitHub Repository

https://github.com/farah4483-create/CloudScale
