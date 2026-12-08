# Ansible Playbooks and CLI Reference

## Running Playbooks

```bash
ansible-playbook -i inventory.ini site.yml --syntax-check
ansible-playbook -i inventory.ini site.yml --check
ansible-playbook -i inventory.ini site.yml
ansible-playbook -i inventory.ini site.yml --tags deploy
ansible-playbook -i inventory.ini site.yml -e "web_pkg=nginx"
```

## Role Creation

```bash
ansible-galaxy init roles/webserver
```

## Block / Rescue / Always Pattern

```yaml
- name: Safe deployment block
  block:
    - name: Deploy updated config
      ansible.builtin.copy:
        src: app.conf
        dest: /etc/nginx/conf.d/app.conf
  rescue:
    - name: Log failure notice
      ansible.builtin.debug:
        msg: "Config deployment failed, keeping existing setup"
  always:
    - name: Confirm nginx service is up
      ansible.builtin.service:
        name: nginx
        state: started
```
