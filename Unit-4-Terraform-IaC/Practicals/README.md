# Unit IV – Terraform Practicals

Exercises covering Practicals 14 and 15 from the INT333 syllabus.

## Practical 14 – Install and Configure Terraform

**Aim:** Install Terraform and apply a local `.tf` configuration to verify the `init -> plan -> apply -> destroy` lifecycle.

1. Install Terraform on Ubuntu:
   ```bash
   sudo apt update
   sudo apt install -y gnupg software-properties-common wget
   wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
   echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
   sudo apt update && sudo apt install -y terraform
   terraform version
   ```

2. Run the sample configuration in [`main.tf`](main.tf):
   ```bash
   terraform init
   terraform fmt
   terraform validate
   terraform plan
   terraform apply -auto-approve
   cat terraform-lab.txt
   terraform destroy -auto-approve
   ```

## Practical 15 – Terraform with Ansible for End-to-End Automation

**Aim:** Provision a cloud server (AWS EC2) with Terraform and configure it automatically using Ansible.

1. Write Terraform HCL defining `aws_vpc`, `aws_security_group` (ports 22 and 80), and `aws_instance`.
2. Export the instance public IP using an `output "server_ip"` block.
3. Run `terraform apply` to create the VM and read the IP via `terraform output -raw server_ip`.
4. Populate an Ansible inventory file with the generated IP (or pass it with `local-exec`).
5. Run `ansible-playbook -i inventory.ini site.yml` to install Nginx and deploy the web app.
6. Verify HTTP access in the browser, then run `terraform destroy` to clean up AWS resources.
