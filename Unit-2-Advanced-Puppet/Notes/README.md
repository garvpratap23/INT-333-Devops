# Unit II – Advanced Puppet

## 1. Puppet Configuration

Main configuration settings live in `/etc/puppet/puppet.conf` (or `/etc/puppetlabs/puppet/puppet.conf`), organized into sections:
- `[main]`: Shared settings (`certname`, `server`, `runinterval`).
- `[server]`: Master settings (`autosign`, `dns_alt_names`).
- `[agent]`: Client polling settings (`environment = production`).

Check active configuration via CLI:
```bash
puppet config print modulepath
puppet config print runinterval
```

## 2. Managing Packages, Files, and Services

Resources follow a `type { 'title': attribute => value }` format. Dependencies are controlled using metaparameters:
- **`require`:** Ensures a dependency is applied *before* the current resource.
- **`before`:** Ensures the current resource is applied *before* the target.
- **`notify` / `subscribe`:** Triggers a service restart/reload only when a watched config file or web page actually changes.

## 3. Puppet Modules

A module keeps manifests, static files, and templates together in a predictable layout:

```text
lab_service/
├── manifests/
│   └── init.pp
├── files/
│   ├── lab-service-nginx.conf
│   └── index.html
└── templates/
    └── config.epp
```

Classes inside `manifests/init.pp` are applied via `include lab_service` (implemented in the [College Lab Server Monitoring Project](https://github.com/garvpratap23/College-Lab-Server-Monitoring-System)).

## 4. Monitoring Web Servers & Load Balancing Clusters

- Puppet enforces that web server packages (`nginx` or `apache2`), virtual host files, firewall rules, and health-check endpoints exist consistently across every web node.
- For load-balanced clusters, exported resources (`@@haproxy::balancermember`) or Hiera data allow multiple backend web nodes to automatically register themselves behind an HAProxy or Nginx load balancer as the fleet scales.

## 5. Making Configuration Dynamic & Extending Puppet

- **Facts:** `$facts['os']['family']` handles OS differences (`Debian` vs `RedHat`) inside one conditional block (`if / case`).
- **Hiera:** Separates environment-specific data (ports, passwords, URLs) from Puppet code.
- **Classes & Parameterized Classes:** Accept arguments with defaults (`class web ($port = 8000) { ... }`).
- **Functions & Custom Functions:** Built-in functions (`lookup()`, `epp()`, `notice()`) or custom Ruby/Puppet functions (`Puppet::Functions.create_function`) extend catalog compilation logic.

## 6. Scaling & Connecting Agent with Master

- In small labs, `puppet apply` runs standalone without a master.
- In multi-node setups, multiple Puppet Server instances sit behind a load balancer and pull modules from Git via `r10k` across environments (`production`, `staging`, `dev`).
