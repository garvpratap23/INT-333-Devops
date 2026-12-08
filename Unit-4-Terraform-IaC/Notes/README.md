# Unit IV – Infrastructure as Code with Terraform

## 1. Introduction to Terraform

Terraform is an open-source Infrastructure as Code (IaC) tool created by HashiCorp. You define cloud and local infrastructure declaratively in HashiCorp Configuration Language (`.tf` files), version-control it in Git, and let Terraform create, update, or destroy resources consistently.

**Benefits & Use Cases:**
- Multi-cloud support (AWS, Azure, GCP) plus local/container providers using one workflow.
- Repeatable dev, staging, and production environments with zero manual console clicking.
- Previewing changes before making them (`terraform plan`) prevents accidental deletions.

## 2. Terraform Architecture and Workflow

- **Terraform Core:** Reads `.tf` files, builds the resource dependency graph, compares desired configuration against state, and computes execution plans.
- **Providers:** Plugins communicating with target APIs (`hashicorp/aws`, `hashicorp/azurerm`, `hashicorp/google`, `hashicorp/local`).

### Core Workflow
1. **Write** `.tf` configuration files.
2. **Initialize** working directory and download providers (`terraform init`).
3. **Plan** and inspect changes (`terraform plan`).
4. **Apply** infrastructure changes (`terraform apply`).
5. **Destroy** lab resources cleanly when done (`terraform destroy`).

## 3. Resources, Dependencies, and State Management

- **Implicit Dependencies:** Referencing one resource attribute inside another (e.g., `aws_instance.web.subnet_id = aws_subnet.public.id`) lets Terraform infer build order automatically.
- **Explicit Dependencies:** Using `depends_on = [...]` forces strict ordering when no direct attribute is referenced.
- **Terraform State (`terraform.tfstate`):** Maps real-world resource IDs to your `.tf` definitions. In teams, state is stored remotely (e.g., S3 + locking) instead of committing `terraform.tfstate` to Git.

## 4. Modules, Workspaces, and Security

- **Modules:** Reusable directories (`main.tf`, `variables.tf`, `outputs.tf`) called with `module "..." { source = "./modules/vpc" }`.
- **Workspaces:** Manage isolated state files for environments (`terraform workspace new staging`) using one codebase.
- **Terraform + Ansible:** Terraform provisions VMs/networks (`aws_instance`), exports IPs via `output`, and passes them to Ansible to configure software and deploy applications.
- **Security Best Practices:** Never hardcode cloud access keys in `.tf` files, add `.terraform/` and `*.tfstate*` to `.gitignore`, and follow least-privilege IAM policies.
