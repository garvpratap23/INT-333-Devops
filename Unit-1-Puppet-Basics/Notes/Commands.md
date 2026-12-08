# Unit I – Essential Puppet & Facter Commands

## Version & Validation
```bash
puppet --version
puppet parser validate manifest.pp
puppet apply --noop manifest.pp
```

## Applying Manifests Locally
```bash
sudo puppet apply manifest.pp
sudo puppet apply --modulepath ./modules -e 'include my_module'
sudo puppet apply --debug manifest.pp
```

## Inspecting System Facts with Facter
```bash
facter
facter os
facter networking.ip
facter memory.system.total
```

## Inspecting Live Resources with RAL
```bash
puppet resource user
puppet resource service nginx
puppet resource package apache2
```

## Master–Agent Certificate Commands
```bash
sudo puppet agent --test
sudo puppetserver ca list --all
sudo puppetserver ca sign --certname agent1.lab.local
```
