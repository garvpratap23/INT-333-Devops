# Unit III – Nagios Monitoring

## 1. Continuous Monitoring Concepts

Continuous monitoring is the ongoing automated checking of servers, applications, and system metrics (CPU, memory, disk, network ports) to catch outages or resource exhaustion before users are impacted.

**Benefits:**
- Early outage detection instead of waiting for user complaints.
- Historical logs and availability trends for root-cause analysis.
- Faster incident response and optional automated remediation via event handlers.

## 2. Introduction to Nagios Core

Nagios Core is an open-source monitoring engine written in C that schedules plugin checks, tracks state transitions, serves a web dashboard via CGI/Apache, and dispatches alerts or event handlers.

### Architecture
- **Nagios Daemon (`nagios4`):** Core scheduler reading `/etc/nagios4/nagios.cfg` and `/etc/nagios4/conf.d/*.cfg`.
- **Plugins (`monitoring-plugins-basic`):** Standalone executables in `/usr/lib/nagios/plugins/` (`check_http`, `check_disk`, `check_ping`, `check_ssh`, `check_load`).
- **Status Cache (`/var/lib/nagios4/status.dat`):** Real-time state file read by the web CGIs.
- **Web Interface (Apache2):** Protected by HTTP Digest Authentication (`/nagios4/`).

### Plugin Exit Codes

| Exit Code | Status | Meaning |
|---|---|---|
| `0` | **OK** | Service or metric is healthy |
| `1` | **WARNING** | Warning threshold crossed |
| `2` | **CRITICAL** | Service down or critical threshold breached |
| `3` | **UNKNOWN** | Plugin error, missing arguments, or timeout |

## 3. Soft vs Hard States

To filter out temporary network blips without spamming notifications:
- **SOFT state:** A failure occurred, but `current_attempt` is less than `max_check_attempts`. Nagios retries at `retry_interval`. Event handlers run here (useful for self-healing).
- **HARD state:** The failure persisted across all `max_check_attempts` (e.g., 3/3). Nagios confirms the outage, logs a hard alert, and fires contact notifications. Recovery back to `OK` immediately resets to `HARD OK`.

## 4. Built-in Web Interface Features

- **Hosts & Services:** Inspect current state, duration, attempt counter, and plugin output.
- **Comments:** Leave maintenance or troubleshooting notes attached to a host/service.
- **Scheduled Downtime:** Suppress alert notifications during planned lab maintenance.
- **Force Re-check:** Re-schedule the next check immediately from the service detail view.
