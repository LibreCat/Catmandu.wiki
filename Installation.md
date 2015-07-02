To get Catmandu running on your system you need to download and install at least the CPAN [Catmandu](https://metacpan.org/pod/Catmandu) module. Additional modules add support for more input and output formats, databases, and processing options.

To install all recommended modules and select optional extension just install [Task::Catmandu](https://metacpan.org/release/Task-Catmandu):

```bash
$ cpanm --interactive Task::Catmandu
```

Here are some Catmandu installation hints for various platforms.

### Debian

Several Catmandu packages are being packages as Debian packages but not in the stable branch yet (see [[Voting Catmandu packages to be included in Debian]]).

Try [this search](https://packages.debian.org/search?keywords=libcatmandu&searchon=names&suite=all&section=all) to get a list of all current Catmandu packages in Debian unstable and testing.

At Debian 7 (stable, “Wheezy”) Catmandu can be installed this way:

```bash
sudo apt-get install build-essential libexpat1-dev libssl-dev libxml2-dev libxslt1-dev libgdbm-dev
curl -L http://cpanmin.us | perl - App::cpanminus  ## unless you already have cpanm
cpanm --interactive Task::Catmandu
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
yes | cpan Test::More
yes | cpan YAML
yes | cpan App::cpanminus
/usr/local/bin/cpanm Task::Catmandu
```

### CentOS 6.4

```bash
yum groupinstall "Development Tools"
yum install perl-ExtUtils-MakeMaker
yum install perl-CPAN -y
yum install gcc -y
yum install gdbm gdbm-devel -y
yum install openssl-devel -y
yum install tcp_wrappers-devel -y
yum install expat expat-devel -y
yum install libxml2 libxml2-devel libxslt libxslt-devel -y
yes | cpan YAML
yes | cpan App::cpanminus
/usr/local/bin/cpanm Task::Catmandu
```

### CentOS 7

```bash
yum group install "Development Tools"
yum install perl-devel perl-YAML perl-CPAN perl-App-cpanminus -y
yum install openssl-devel tcp_wrappers-devel expat expat-devel libxml2 libxml2-devel libxslt libxslt-devel -y
cpanm Test::More Task::Catmandu
```
### openSUSE

```bash
sudo zypper install --type pattern devel_basis
sudo zypper install libxml2-devel libxslt-devel
curl -L http://cpanmin.us | perl - App::cpanminus  ## unless you already have cpanm
cpanm Task::Catmandu
```

### Raspbian GNU/Linux 7 on the Raspberry Pi (armhf)

Since Raspbian is based on Debian stable, you could follow the [instructions there](#debian). Unfortunately, you will run into timeouts, so it is advisable to install some prerequisites via apt-get first:

```bash
sudo apt-get install libboolean-perl libdevel-repl-perl libnet-twitter-perl libxml-easy-perl libxslt1-dev libgdbm-dev
```

### OpenBSD 53

```bash
cpan App::cpanminus
cpanm Catmandu
```

### Windows, Mac OSX, Linux 
via [ActivePerl](http://www.activestate.com/activeperl/downloads)
```bash
ppm install Catmandu
```

### Docker

A [docker image of Catmandu](https://registry.hub.docker.com/u/librecat/catmandu/) is build with each release. After [installation of docker](https://docs.docker.com/installation/#installation) get and use the Catmandu image like this:

```bash
$ sudo docker pull librecat/catmandu
$ sudo docker run -it librecat/catmandu
root@{docker-container-id} $ catmandu help
```
