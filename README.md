# INT333 – DevOps Advance Configuration Management

**Student:** Garv Pratap Singh (12315700)  
**Course:** INT333 (L:2 T:0 P:2, Credits: 3)

This repository contains unit-wise class notes, command references, configuration files, and practical exercises completed across all six units of INT333 (Puppet, Nagios, Terraform, and Ansible).

## Course Outcomes

- **CO1:** Understand the basics of Puppet.
- **CO2:** Demonstrate configuration management skills using Puppet.
- **CO3:** Learn how to install and configure Nagios for continuous monitoring.
- **CO4:** Understand and implement infrastructure automation using Terraform.
- **CO5:** Describe the fundamentals of Ansible and its installation process.
- **CO6:** Construct Ansible playbooks to automate multiple system administration tasks.

## Repository Structure

```text
INT-333-Devops/
├── README.md
├── SYLLABUS.md
├── Unit-1-Puppet-Basics/
│   ├── Notes/
│   └── Practicals/
├── Unit-2-Advanced-Puppet/
│   ├── Notes/
│   └── Practicals/
├── Unit-3-Nagios-Monitoring/
│   ├── Notes/
│   └── Practicals/
├── Unit-4-Terraform-IaC/
│   ├── Notes/
│   └── Practicals/
├── Unit-5-Ansible-Basics/
│   ├── Notes/
│   └── Practicals/
└── Unit-6-Advanced-Ansible/
    ├── AWS-Deployment/
    ├── Notes/
    └── Practicals/
```

## Units and Study Material

| Unit | Topic | Notes | Practicals |
|---|---|---|---|
| Unit I | Puppet Basics | [Notes](Unit-1-Puppet-Basics/Notes/README.md) | [Practicals](Unit-1-Puppet-Basics/Practicals/README.md) |
| Unit II | Advanced Puppet | [Notes](Unit-2-Advanced-Puppet/Notes/README.md) | [Practicals](Unit-2-Advanced-Puppet/Practicals/README.md) |
| Unit III | Nagios Monitoring | [Notes](Unit-3-Nagios-Monitoring/Notes/README.md) | [Practicals](Unit-3-Nagios-Monitoring/Practicals/README.md) |
| Unit IV | Terraform and IaC | [Notes](Unit-4-Terraform-IaC/Notes/README.md) | [Practicals](Unit-4-Terraform-IaC/Practicals/README.md) |
| Unit V | Ansible Basics | [Notes](Unit-5-Ansible-Basics/Notes/README.md) | [Practicals](Unit-5-Ansible-Basics/Practicals/README.md) |
| Unit VI | Advanced Ansible | [Notes](Unit-6-Advanced-Ansible/Notes/README.md) | [Practicals](Unit-6-Advanced-Ansible/Practicals/README.md) |

## Practicals Covered

1. Virtualization environment setup (VirtualBox / WSL 2 Ubuntu)
2. Puppet installation and initial setup
3. Writing and applying Puppet manifests (`puppet apply`)
4. Creating and applying custom Puppet modules (`manifests/`, `files/`)
5. Puppet Master–Agent setup and SSL certificate signing
6. Dynamic configurations using Facter facts and templates
7. Installing and configuring Nagios Core with Apache2
8. Writing custom Bash monitoring plugins for Nagios
9. Monitoring Nginx/Apache web servers (`check_http`) and disk space (`check_disk`)
10. Managing hosts, services, downtimes, and comments in the Nagios Web UI
11. Installing and configuring Ansible with static inventories and ad-hoc commands
12. Writing and executing Ansible playbooks with handlers, variables, tags, and blocks
13. Deploying a sample application to AWS EC2 using Ansible
14. Installing and configuring Terraform (`init`, `plan`, `apply`, `destroy`)
15. Combining Terraform provisioning with Ansible configuration

See [SYLLABUS.md](SYLLABUS.md) for the complete INT333 syllabus.  
Course Project Repository: [College Lab Server Health Monitoring System](https://github.com/garvpratap23/College-Lab-Server-Monitoring-System)
