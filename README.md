# Terraform & Docker IaC Applied Practice Assignment

## Option 4: Automated Infrastructure Validation

## Overview
- Terraform is used to provision an Nginx container named `web` with a bind-mounted `site/index.html` file, as well as an Alpine container named `test-client` and a custom Docker network named `usf-app-net`. Then `test.sh` verifies the container-name HTTP communication and then returns exit code 0 if successful, or exit code 1 if unsuccessful.
- `.github/workflows/ci-cd.yml` now automates, builds, and tests the Terraform & Docker IaC project using GitHub Actions.

## Prerequisites
- Terraform
- Docker (with Docker Desktop running)

## Usage
1. Clone the repository to your local machine.
2. Navigate to the project directory.
3. Run `terraform init` to initialize the Terraform configuration.
4. Run `terraform apply` to create the necessary infrastructure.
5. Run `docker ps` to verify that the Docker containers are running.
6. Run `./test.sh` to validate the HTTP communication between the containers.
7. Run `terraform destroy` to clean up the infrastructure when done.
