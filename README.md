# Automated Infrastructure Validation - CI/CD Pipeline

## Project Overview

This project integrates Git, GitHub Actions, Terraform,
and Docker into an automated CI/CD pipeline.

It deploys an Nginx web server and an Alpine Linux test
client using Terraform. Both containers communicate
through a custom Docker network called validation-net.

The project extends the previous Terraform and Docker
Infrastructure as Code assignment (Option 4).

## Deployment Environment

Option A: Docker

The pipeline uses a GitHub-hosted Ubuntu 24.04 runner
with Docker. Terraform uses the kreuzwerker/docker
provider to build the custom Nginx image and deploy
the infrastructure directly on the runner.

No AWS credentials or self-hosted runner are required.
The infrastructure is temporary and is destroyed
automatically after verification.

## CI/CD Pipeline

The workflow is located at:

.github/workflows/ci-cd.yml

The pipeline automatically runs when changes are pushed
to the main branch. It can also be triggered manually
from the GitHub Actions tab.

The workflow performs the following operations:

1. Checks out the GitHub repository.
2. Sets up Terraform and verifies Docker.
3. Initializes and validates Terraform configuration.
4. Generates an infrastructure plan.
5. Builds the custom Docker image.
6. Deploys both containers and the Docker network.
7. Verifies container communication.
8. Executes automated infrastructure tests.
9. Confirms that Terraform reports no changes.
10. Destroys the infrastructure.

## Automated Testing

The test.sh script verifies:

- Web server connectivity.
- Correct webpage content.
- Health-check page functionality.

The script returns exit code 0 when all tests pass
and a nonzero exit code if a test fails.

## Running the Pipeline

Push changes to the main branch:

    git add .
    git commit -m "Update project"
    git push origin main

Open the Actions tab on GitHub to view the workflow
execution and verification results.

## Local Deployment

Prerequisites: Terraform, Docker, Git, and Bash.

    terraform init
    terraform fmt
    terraform validate
    terraform plan
    terraform apply

Verify the infrastructure:

    docker ps
    docker network inspect validation-net
    docker exec test-client wget -qO- http://web
    bash test.sh
    terraform plan

Clean up:

    terraform destroy

## Industry Application

This project demonstrates how DevOps teams automate
infrastructure deployment and application verification
to reduce manual work and identify deployment failures.

## Technologies Used

- Git and GitHub
- GitHub Actions
- Terraform
- Docker
- Nginx
- Alpine Linux
- Bash
