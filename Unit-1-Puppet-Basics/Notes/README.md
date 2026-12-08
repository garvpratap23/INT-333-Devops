# Unit I – Puppet Basics

## 1. Configuration Management System

Configuration management keeps servers, packages, configuration files, and services in a consistent, known state across environments instead of configuring machines manually one by one.

### Pull vs Push Architecture

| Feature | Pull Model (Puppet) | Push Model (Ansible) |
|---|---|---|
| Initiator | Managed node (Agent) pulls config from Master | Control node pushes config to managed nodes |
| Agent needed | Yes (Puppet Agent on clients, unless using standalone `puppet apply`) | No (agentless over SSH) |
| Periodic enforcement | Agent checks in every 30 min by default to fix drift | Runs when triggered by the admin or pipeline |
| Scalability | Scales smoothly to thousands of nodes | Fast to start with minimal setup |

## 2. Introduction to Puppet

Puppet is an open-source declarative configuration management tool. Instead of writing step-by-step procedural scripts telling a server *how* to do something, you write manifests describing *what* state resources (packages, files, services, users) should be in.

### Why Puppet
- **Idempotence:** Applying the same manifest multiple times produces the exact same end state without breaking anything.
- **Drift Prevention:** Automatically reverts unauthorized manual edits on managed servers.
- **Cross-Platform Abstraction:** Puppet uses the same `package` or `service` syntax across Ubuntu (`apt`), RHEL (`yum`/`dnf`), and others via its Resource Abstraction Layer (RAL).

### Core Components
- **Manifests (`.pp`):** Files written in Puppet DSL describing desired resource states.
- **Modules:** Self-contained directories organizing manifests, static files, and templates.
- **Facter:** Tool that collects system facts (OS, IP address, hostname, memory, CPU) from the client before catalog compilation.
- **Catalog:** Compiled JSON/dependency graph sent to the node containing only the resources meant for that machine.
- **Certificate Authority (CA):** Built-in SSL mechanism verifying trust between Puppet Master and Puppet Agents.

## 3. Puppet Development in Isolation

Before rolling out changes to production nodes, manifests are written and tested locally on an isolated VM or WSL 2 Ubuntu instance using `puppet apply` and `--noop` (dry-run mode).
