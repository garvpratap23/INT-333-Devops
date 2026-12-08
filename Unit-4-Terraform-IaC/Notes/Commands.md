# Terraform Commands Reference

## Setup & Formatting
```bash
terraform version
terraform init
terraform fmt
terraform validate
```

## Planning & Applying
```bash
terraform plan
terraform apply
terraform apply -auto-approve
```

## Inspecting State & Outputs
```bash
terraform state list
terraform show
terraform output
```

## Workspaces
```bash
terraform workspace list
terraform workspace new dev
terraform workspace select dev
```

## Cleanup
```bash
terraform destroy
```
