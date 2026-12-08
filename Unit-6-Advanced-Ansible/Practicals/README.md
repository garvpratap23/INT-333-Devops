# Unit VI – Advanced Ansible Practicals

Exercises covering Practicals 12 and 13 from the INT333 syllabus.

## Practical 12 – Write and Execute Ansible Playbooks

**Aim:** Build a playbook using variables, handlers, tags, and blocks to install and configure Nginx.

1. Validate playbook syntax:
   ```bash
   ansible-playbook -i ../../Unit-5-Ansible-Basics/Practicals/inventory.ini site.yml --syntax-check
   ```
2. Dry-run with `--check`:
   ```bash
   ansible-playbook -i ../../Unit-5-Ansible-Basics/Practicals/inventory.ini site.yml --check
   ```
3. Execute locally:
   ```bash
   ansible-playbook -i ../../Unit-5-Ansible-Basics/Practicals/inventory.ini site.yml --ask-become-pass
   ```
4. Test variables, facts, prompts, tags, and blocks using [`vars_and_tags.yml`](vars_and_tags.yml):
   ```bash
   ansible-playbook -i ../../Unit-5-Ansible-Basics/Practicals/inventory.ini vars_and_tags.yml --tags info
   ```

## Practical 13 – Deploy Applications Using Ansible with AWS

**Aim:** Deploy a web application onto an AWS EC2 instance using an Ansible playbook.

See [`AWS-Deployment/README.md`](../AWS-Deployment/README.md) and [`AWS-Deployment/deploy-app.yml`](../AWS-Deployment/deploy-app.yml).
