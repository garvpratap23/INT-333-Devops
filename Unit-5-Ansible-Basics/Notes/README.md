# Unit V – Introduction to Ansible

## 1. Ansible and Configuration Management

Ansible is an open-source, agentless automation tool backed by Red Hat used for configuration management, application deployment, and task orchestration.

### How Ansible Works
- Uses a **Push** model from a Linux control node to managed nodes.
- Connects over standard **SSH** (Linux) or WinRM (Windows)—no background agent daemon needs to be installed on managed hosts.
- Pushes small Python modules over SSH, runs them on the target, and removes temporary files once done.

## 2. Ansible Architecture

- **Control Node:** Any Linux machine (Ubuntu/WSL 2) with Ansible installed that stores inventories and playbooks.
- **Managed Nodes:** Target servers controlled over SSH.
- **Inventory:** INI or YAML file grouping target hosts (`[webservers]`, `[db]`).
- **Modules:** Built-in task units (`apt`, `yum`, `service`, `copy`, `template`, `user`).
- **Playbooks:** YAML files mapping host groups to lists of idempotent tasks.

## 3. From Shell Scripts to Ansible

| Aspect | Shell Scripts | Ansible Playbooks |
|---|---|---|
| Style | Imperative step-by-step commands | Declarative YAML desired state |
| Idempotence | Must manually write `if [ ! -f ... ]` guards | Built-in; safe to re-run repeatedly |
| Multi-server execution | Requires manual SSH loops | Built-in inventory + parallel execution |
| Cross-OS packages | Separate logic for `apt` vs `dnf` | Unified modules (`ansible.builtin.package`) |

## 4. Ansible with Vagrant

Vagrant automates spinning up local VirtualBox VMs from a `Vagrantfile`. Using `config.vm.provision "ansible"`, Vagrant boots the VM, exposes its SSH port and private key, generates an inventory automatically, and executes your playbook against the VM cleanly.
