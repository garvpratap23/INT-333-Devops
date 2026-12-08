# Ansible Inventory and Ad-Hoc Commands

## Installing Ansible on Ubuntu

```bash
sudo apt update
sudo apt install -y ansible
ansible --version
```

## Sample Inventory (`inventory.ini`)

```ini
[local]
localhost ansible_connection=local

[webservers]
web1 ansible_host=192.168.56.10 ansible_user=ubuntu
```

## Inspecting Inventory

```bash
ansible-inventory -i inventory.ini --list
ansible-inventory -i inventory.ini --graph
```

## Ad-Hoc Commands

```bash
ansible all -i inventory.ini -m ping
ansible all -i inventory.ini -m setup
ansible webservers -i inventory.ini -m command -a "uptime"
ansible webservers -i inventory.ini -b -m apt -a "name=nginx state=present"
ansible webservers -i inventory.ini -b -m service -a "name=nginx state=started"
```
