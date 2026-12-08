# Unit II – Advanced Puppet Practicals

Hands-on exercises covering package/service management, modules, Facter facts, and `puppet apply`.

## Lab 1 – Manage Web Server Package and Service (`webserver.pp`)

**Aim:** Install Nginx and guarantee the service stays running and enabled using `require`.

```bash
puppet parser validate webserver.pp
puppet apply --noop webserver.pp
sudo puppet apply webserver.pp
systemctl is-active nginx
```

See [`webserver.pp`](webserver.pp).

## Lab 2 – Dynamic Manifest with Facter Facts (`facts_demo.pp`)

**Aim:** Use `$facts['os']['name']`, `$facts['os']['release']['full']`, and `$facts['networking']['hostname']` to generate a host-specific file dynamically.

```bash
facter os.name networking.hostname
puppet parser validate facts_demo.pp
sudo puppet apply facts_demo.pp
cat /tmp/host-info.txt
```

See [`facts_demo.pp`](facts_demo.pp).

## Lab 3 – Reusable Puppet Module with Drift Correction

**Aim:** Package web server configuration, virtual host, and HTML into a module (`lab_service`) and verify idempotence + drift correction.

This complete module is implemented in the [College Lab Server Monitoring Project](https://github.com/garvpratap23/College-Lab-Server-Monitoring-System) (`puppet/modules/lab_service/`):

```bash
sudo puppet apply --modulepath puppet/modules -e 'include lab_service'
sudo sh -c 'echo "TAMPERED" > /var/www/html/index.html'
sudo puppet apply --modulepath puppet/modules -e 'include lab_service'
```

First apply after tampering restores `/var/www/html/index.html` and refreshes Nginx; running it again applies `0` changes.
