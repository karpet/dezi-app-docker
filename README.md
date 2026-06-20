# Dezi in a Docker image

This project packages the full [Dezi](dezi.org) system as a single convenient Docker image.

I found this necessary because [Lucy](https://metacpan.org/pod/Lucy)'s [Clownfish](https://metacpan.org/pod/Clownfish)
component does not play nicely with `clang` compiler on MacOS.

## Get started

```
git clone https://github.com/karpet/dezi-app-docker.git
cd dezi-app-docker
make build
make start
```
