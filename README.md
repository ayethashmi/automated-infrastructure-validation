# Automated Infrastructure Validation

## Selected Option

Option 4: Automated Infrastructure Validation

## Overview

This project uses Terraform and Docker to deploy an Nginx
web server and an Alpine Linux test client. Both containers
communicate through a custom Docker network called
validation-net.

The web server uses a custom index.html file through a
read-only bind mount. A custom Docker image also includes
a health-check page.

## Industry Application

Automated infrastructure validation is used in DevOps to
verify that deployed services are accessible and functioning
correctly before software releases.

## Prerequisites

- Terraform
- Docker Desktop or Docker Engine
- Git
- Bash (Git Bash on Windows)

## Deployment

Run the following commands from the project directory:

    terraform init
    terraform fmt
    terraform validate
    terraform plan
    terraform apply

Enter yes when prompted.

## Verification

    docker ps
    docker network inspect validation-net
    docker exec test-client wget -qO- http://web

Run the automated tests using Bash:

    bash test.sh
    echo $?

An exit code of 0 indicates that all tests passed.
A nonzero exit code indicates a failure.

The website is also accessible at:

http://localhost:8080

Verify that Terraform reports no changes:

    terraform plan

## Cleanup

    terraform destroy

Enter yes when prompted.

## Technologies Used

Terraform, Docker, Nginx, Alpine Linux, Git, and Bash.
