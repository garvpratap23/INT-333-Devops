terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

resource "local_file" "lab_note" {
  filename = "${path.module}/terraform-lab.txt"
  content  = "INT333 Unit 4 Terraform Practical - Garv Pratap Singh\n"
}

output "created_file" {
  value = local_file.lab_note.filename
}
