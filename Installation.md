To get Catmandu running on your system you need to download and install the CPAN [Catmandu](http://search.cpan.org/search?query=Catmandu&mode=all) module. See also the overview Catmandu-related modules on [MetaCPAN](https://metacpan.org/release/Catmandu).

As Catmandu has numerous dependencies, we recommend installing them fully automatically, which can be done as follows.

```bash
$ cpanm Task::Catmandu
```

Here are some Catmandu installation hints for various platforms.

### CentOS 6.4
```bash
yum groupinstall "Development Tools"
yum install perl-ExtUtils-MakeMaker
yum install perl-CPAN -y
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
sudo apt-get install build-essential libexpat1-dev libssl-dev libxml2-dev libxslt1-dev libgdbm-dev
curl -L http://cpanmin.us | perl - App::cpanminus  ## unless you already have cpanm
cpanm Task::Catmandu
```

### openSUSE 12.3
```bash
sudo zypper install --type pattern devel_basis
sudo zypper install libxml2-devel xsltproc
curl -L http://cpanmin.us | perl - App::cpanminus  ## unless you already have cpanm
cpanm Task::Catmandu
```

### Raspbian GNU/Linux 7 on the Raspberry Pi (armhf)
Since Raspbian is based on Debian stable, you could follow the [instructions there](#debian-7-stable-wheezy). Unfortunately, you will run into timeouts, so it is advisable to install some prerequisites via apt-get first:
```bash
sudo apt-get install libboolean-perl libdevel-repl-perl libnet-twitter-perl libxml-easy-perl libxslt1-dev libgdbm-dev
```

### Ubuntu Server 12.04.4 LTS
```bash
apt-get install make
apt-get install libmodule-install-perl
apt-get install libyaz-dev
apt-get install libwrap0-dev
apt-get install libxml2-dev zlib1g zlib1g-dev
apt-get install libexpat1-dev
apt-get install libxslt1-dev
apt-get install libssl-dev
apt-get install perl-doc
yes | cpan YAML
yes | cpan App::cpanminus
/usr/local/bin/cpanm Task::Catmandu
```
### OpenBSD 53
```bash
cpan App::cpanminus
cpanm Catmandu
```
