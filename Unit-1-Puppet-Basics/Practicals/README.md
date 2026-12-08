# Unit I – Practicals

Exercises covering Practicals 1 to 6 of the INT333 syllabus.

## Practical 1 – Virtualization Platform Setup

**Aim:** Install VirtualBox (or configure WSL 2 Ubuntu) to run an isolated Linux lab machine.

1. Enable WSL 2 (`wsl --install -d Ubuntu`) or install Oracle VirtualBox and import the Ubuntu VM image.
2. Verify OS release and host details:
   ```bash
   lsb_release -a
   uname -r
   hostname
   ```

## Practical 2 – Puppet Installation and Setup

**Aim:** Install Puppet on Ubuntu and inspect system facts with Facter.

```bash
sudo apt update
sudo apt install -y puppet
puppet --version
facter os.name os.release.major
```

## Practical 3 – Develop and Apply a Basic Puppet Manifest

**Aim:** Create [`first.pp`](first.pp), validate syntax, run a dry-run, and apply it locally.

```bash
puppet parser validate first.pp
puppet apply --noop first.pp
sudo puppet apply first.pp
cat /tmp/int333-first-manifest.txt
```

Running `sudo puppet apply first.pp` a second time outputs `0` changes, confirming idempotency.

## Practical 4 – Custom Puppet Module Layout

**Aim:** Create a module directory structure (`manifests/init.pp` and `files/`) and test applying it with `--modulepath`:

```bash
mkdir -p my_lab/manifests my_lab/files
puppet apply --modulepath . -e 'include my_lab'
```

## Practical 5 – Puppet Master–Agent Certificate Exchange

**Aim:** Configure Master–Agent communication between two nodes (`master.lab` and `agent1.lab`).

1. Configure `/etc/hosts` on both nodes with each node's IP and hostname.
2. On the agent, request a certificate:
   ```bash
   sudo puppet agent --test
   ```
3. On the master, list and sign the pending CSR:
   ```bash
   sudo puppetserver ca list
   sudo puppetserver ca sign --certname agent1.lab
   ```
4. Re-run `sudo puppet agent --test` on the agent to pull and apply the catalog.

## Practical 6 – Dynamic Configuration Using Facter

**Aim:** Read a system fact (`$facts['os']['name']` or `$facts['networking']['hostname']`) inside a manifest or template so the output adapts automatically to the target host.
