# Installing Puppet on Ubuntu

## Option 1: Ubuntu Default Repository (Used in WSL 2 Lab)

```bash
sudo apt update
sudo apt install -y puppet
puppet --version
facter --version
```

## Option 2: Official Puppet Platform Repository

```bash
wget https://apt.puppet.com/puppet8-release-jammy.deb
sudo dpkg -i puppet8-release-jammy.deb
sudo apt update
sudo apt install -y puppet-agent
```

Add the Puppet binary directory to `PATH` if using `puppet-agent`:

```bash
export PATH=/opt/puppetlabs/bin:$PATH
puppet --version
```

## Post-Install Verification

```bash
puppet --version
facter os.family os.release.full
puppet resource package nginx
```
