# Unit VI – Advanced Ansible

## 1. Playbook Structure

Ansible playbooks are YAML files containing one or more plays. Each play maps a host group to variables, tasks, roles, and handlers.

```yaml
- name: Configure web server
  hosts: webservers
  become: true
  vars:
    web_pkg: nginx
  tasks:
    - name: Install web package
      ansible.builtin.apt:
        name: "{{ web_pkg }}"
        state: present
      notify: Restart nginx
  handlers:
    - name: Restart nginx
      ansible.builtin.service:
        name: nginx
        state: restarted
```

## 2. Variables, Facts, and Environment Variables

- **Variables (`vars:` / `vars_files:` / `-e`):** Parameterize playbooks across environments (`app_port: 8000`).
- **Facts (`ansible_facts`):** System properties automatically gathered at playbook start (`ansible_facts['os_family']`, `ansible_facts['default_ipv4']['address']`).
- **Environment Variables (`environment:`):** Pass proxy or runtime variables (`PATH`, `APP_ENV`) directly to specific tasks.
- **Prompts (`vars_prompt:`):** Ask the operator for non-hardcoded inputs at runtime (set `private: true` for passwords).

## 3. Handlers, Tags, and Blocks

- **Handlers:** Run only at the end of a play when notified by a task that actually made a change.
- **Tags (`tags:`):** Allow running (`--tags setup`) or skipping (`--skip-tags test`) specific tasks inside large playbooks.
- **Blocks (`block` / `rescue` / `always`):** Provide structured error handling (`try/catch/finally` equivalent in Ansible).

## 4. Ansible Roles

Roles split large playbooks into reusable folders created with `ansible-galaxy init <role_name>`:

```text
roles/webserver/
├── defaults/main.yml
├── files/
├── handlers/main.yml
├── tasks/main.yml
├── templates/
└── vars/main.yml
```
