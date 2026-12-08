# Unit V – Ansible Basics Practicals

Exercise covering Practical 11 from the INT333 syllabus.

## Practical 11 – Install and Configure Ansible

**Aim:** Install Ansible on Ubuntu (WSL 2), configure an inventory file, and test connectivity with ad-hoc commands.

1. Install Ansible:
   ```bash
   sudo apt update
   sudo apt install -y ansible
   ansible --version
   ```

2. Inspect the local inventory in [`inventory.ini`](inventory.ini):
   ```bash
   ansible-inventory -i inventory.ini --graph
   ```

3. Run ad-hoc connectivity and system checks locally:
   ```bash
   ansible all -i inventory.ini -m ping
   ansible local -i inventory.ini -m command -a "hostname"
   ansible local -i inventory.ini -m setup -a "filter=ansible_distribution*"
   ```

## Guided Extension – Ansible with Vagrant

1. Create a `Vagrantfile` using `ubuntu/jammy64`.
2. Add the Vagrant provisioner block:
   ```ruby
   config.vm.provision "ansible" do |ansible|
     ansible.playbook = "site.yml"
   end
   ```
3. Run `vagrant up` and verify Vagrant launches the VM and runs Ansible automatically.
