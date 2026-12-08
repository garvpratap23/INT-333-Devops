# Installing and Configuring Nagios Core on Ubuntu

## 1. Installation via APT Package Manager

```bash
sudo apt update
sudo apt install -y nagios4 monitoring-plugins-basic apache2 apache2-utils
```

Enable Apache CGI and authentication modules:

```bash
sudo a2enmod auth_digest cgi
sudo systemctl restart apache2
```

Create Digest credentials for `nagiosadmin`:

```bash
sudo htdigest -c /etc/nagios4/htdigest.users Nagios4 nagiosadmin
sudo chown www-data:nagios /etc/nagios4/htdigest.users
sudo chmod 640 /etc/nagios4/htdigest.users
```

## 2. Source Installation Overview (Reference)

On distributions without prebuilt packages, Nagios Core can be compiled from source:

```bash
sudo apt install -y build-essential libgd-dev openssl libssl-dev unzip apache2 php
wget https://assets.nagios.com/downloads/nagioscore/releases/nagios-4.4.14.tar.gz
tar xzf nagios-*.tar.gz
cd nagios-*
./configure --with-httpd-conf=/etc/apache2/sites-enabled
make all
sudo make install-groups-users
sudo make install install-daemoninit install-commandmode install-config install-webconf
```

## 3. Validation & Service Control

Always validate configuration syntax before restarting Nagios:

```bash
sudo nagios4 -v /etc/nagios4/nagios.cfg
sudo systemctl restart nagios4
```
