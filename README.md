# Declarative setup

Personal repository to setup my environment machines.

It relies on the (pretty recent) `nami` tool :

- [Official website](https://namios.dev/)
- [github repository](https://github.com/shiolabs/nami)

## Prerequisites

Update dependencies:

```shell
sudo apt update
sudo apt install curl
```

Install [nami](https://namios.dev/):

```shell
curl -fsSL https://namios.dev/install | sh
```

> Installed version: 0.47.0, which was using YAML.

Link the nami configurations to the local machine:

```shell
ln -sfn $(pwd)/nami-config/shared/user.nami.yaml ~/.config/nami/user.nami.yaml

sudo ln -sfn $(pwd)/nami-config/shared/system.nami.yaml /etc/nami/system.nami.yaml
```

## Synchronization

```shell
./nami-config/shared/files/pre-script.sh
```

To synchronize my declarative setup and my local machine:

```shell
# To sync up my home directory and user packages:
nami apply
```

```shell
# To sync up my / directories and system-wide packages:
sudo nami apply
```

## Post-script

Some tasks couldn't be automated through `nami`, so there is a script which runs after the sync:

```shell
./nami-config/shared/files/post-script.sh
```
