# Unit III – Nagios Monitoring Practicals

Exercises covering Practicals 7 to 10 of the INT333 syllabus.

## Practical 7 – Install and Configure Nagios Core

**Aim:** Install Nagios Core, configure Apache2 authentication, and verify pre-flight checks.

```bash
sudo apt install -y nagios4 monitoring-plugins-basic apache2 apache2-utils
sudo nagios4 -v /etc/nagios4/nagios.cfg
sudo systemctl start apache2 nagios4
```

## Practical 8 – Create a Custom Nagios Plugin

**Aim:** Write a Bash plugin ([`check_file.sh`](check_file.sh)) returning standard Nagios exit codes (`0` OK, `2` CRITICAL, `3` UNKNOWN).

```bash
chmod +x check_file.sh
./check_file.sh /var/www/html/index.html
echo $?
./check_file.sh /tmp/missing-file.txt
echo $?
```

## Practical 9 – Monitor a Web Server (Nginx) with Nagios

**Aim:** Deploy a web page on Nginx port `8000` and monitor it with `check_http` ([`web_check.cfg`](web_check.cfg)).

```bash
/usr/lib/nagios/plugins/check_http -H 127.0.0.1 -p 8000
sudo nagios4 -v /etc/nagios4/nagios.cfg
sudo systemctl restart nagios4
```

Simulate an outage with `sudo systemctl stop nginx` and verify Nagios transitions from `OK` through `SOFT CRITICAL` to `HARD CRITICAL` (or auto-recovers via the Event Handler in the [College Lab Server Monitoring Project](https://github.com/garvpratap23/College-Lab-Server-Monitoring-System)).

## Practical 10 – Using the Built-in Web Interface

**Aim:** Manage hosts, services, comments, downtimes, and alerts in the Nagios Web UI (`http://localhost:8080/nagios4/`).

1. Log in as `nagiosadmin`.
2. Open **Services** -> select a service to inspect attempt count (`1/3`, `2/3`, `3/3`) and plugin output.
3. Click **Add a new comment** and verify it shows under **Comments**.
4. Click **Schedule downtime** for a 10-minute maintenance test, then delete the test downtime and comment afterward.
5. Inspect **Event Log** and **Alert History** to trace state transitions.
