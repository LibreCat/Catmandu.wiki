Here are some installation hints for various platforms.

### CentOS 6.4
```bash
yum groupinstall "Development Tools"
yum install perl-ExtUtils-MakeMaker
yum install perl-CPAN -y
yum install libyaz-devel -y
yum install gcc -y
yum install tcp_wrappers-devel -y
yum install expat expat-devel -y
yum install libxml2 libxml2-devel -y
yes | cpan YAML
yes | cpan App::cpanminus
/usr/local/bin/cpanm Task::Catmandu
```

### Debian 7 (stable, “Wheezy”)
```bash
sudo apt-get install build-essential libexpat1-dev libssl-dev libxml2-dev
curl -L http://cpanmin.us | perl - App::cpanminus  ## unless you already have cpanm
cpanm Task::Catmandu
```

### openSUSE 12.3
```bash
sudo zypper install --type pattern devel_basis
sudo zypper install libxml2-devel
curl -L http://cpanmin.us | perl - App::cpanminus  ## unless you already have cpanm
cpanm Task::Catmandu
```

### Ubuntu Server 12.04.4 LTS
```bash
apt-get install make
apt-get install libmodule-install-perl
apt-get install libyaz-dev
apt-get install libwrap0-dev
apt-get install libexpat1-dev
apt-get install perl-doc
yes | cpan YAML
yes | cpan App::cpanminus
/usr/local/bin/cpanm Task::Catmandu
```
