# Terraform Mini Lab (Docker + Terraform)

This repository demonstrates the Terraform workflow you would normally run against Azure using only **Docker** as the provider. It shows how to:

- Define providers, modules, variables, and outputs.
- Keep state locally (no remote backend).
- Map Azure concepts (VNets, VMs, storage) to Docker resources.
- Create multiple environments (`dev` and `prod`) with different tfvars.

## Architecture

```
                  +-------------------------------+
                  |              Nginx            |
                  |    (gateway / Azure App GW)   |
                  +-------+---------------+-------+
                          | (Docker network)
             +------------+--------------+------------+
             |            |              |            |
        +----v----+  +----v----+    +----v----+  +----v----+
        |  httpd   |  | httpd 2  | ... | httpd n|  (API tier)
        |(Azure App|  |(Vm/AppSvc|    |(AppSvc) |  (simulated)
        +---------+  +---------+    +--------+           
             |
        +----v----+
        | PostgreSQL |
        | (Azure DB) |
        +-----------+
```

All containers share a Docker network (analogous to an Azure VNet) and mount Docker volumes (analogous to managed disks/storage).

## Azure ↔ Docker Concept Mapping

| Azure Concept                | Docker Equivalent             | Terraform Resource            |
|------------------------------|-------------------------------|-------------------------------|
| Virtual Network / Subnet     | Docker network                | `docker_network`              |
| Virtual Machine / App Service| Docker container              | `docker_container`            |
| Managed Disk / Azure Storage | Docker volume                 | `docker_volume`               |
| Container Registry + Image   | Docker image                  | `docker_image`                |
| NSG / Load Balancer Rules     | Container ports/labels        | Container `ports` and `labels`|
| Public IP / App Gateway       | Host port published by Nginx  | Container `ports`             |

## Prerequisites

1. [Terraform](https://www.terraform.io) ≥ 1.0 installed and on your `PATH`.
2. Docker daemon running locally (Linux/macOS: `unix:///var/run/docker.sock`, Windows: WSL2 or Docker Desktop).

## Quickstart

```bash
# Install modules
terraform init

# Preview changes (defaults to `terraform.tfvars`)
terraform plan

# Apply using the default (dev) environment
terraform apply

# To target prod-like settings
terraform apply -var-file=environments/prod.tfvars
```

The Terraform state (`terraform.tfstate`) and lock file (`.terraform.lock.hcl`) live in this directory for easy inspection.

## Environment Workflows

- **Default / Dev** (`terraform.tfvars` or `environments/dev.tfvars`): app ports 8080/8081, Postgres on 15432, safe passwords.
- **Prod** (`environments/prod.tfvars`): ports 8090/8091, different Postgres password, newer Nginx image tag for demonstration.

Apply them with:

```bash
terraform apply -var-file=terraform.tfvars
terraform apply -var-file=environments/dev.tfvars
terraform apply -var-file=environments/prod.tfvars
```

## Outputs

After `terraform apply`, Terraform exposes:

- `nginx_endpoint`: Gateway URL (e.g., `http://localhost:8080`).
- `api_endpoint`: API placeholder (e.g., `http://localhost:8081`).
- `postgres_endpoint`: Host:port for PostgreSQL (`localhost:15432`).
- Volume names and network information for debugging.

## Cleanup

```bash
terraform destroy --var-file=environments/dev.tfvars
```

This will stop/delete containers, remove volumes, and delete state when you also remove the `.terraform/` folder and `terraform.tfstate`.
