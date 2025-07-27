# Archipelago Multiworld Docker

This is a Docker container for generating and hosting a single Archipelago
multiworld.

## Building from scratch

Start by cloning this repository:

```
git clone https://codeberg.org/svierne/archipelago-multiworld-docker.git
cd archipelago-multiworld-docker
git submodule update --init
```

Then, build the container image:

```
docker build -t archipelago-multiworld .
```

## Pulling a pre-built Docker image

**Important:** There is currently no CI job in place to rebuild on base image
updates. If you are unsure what this means and want to expose your Archipelago
service to the internet, please **do not** use the pre-built Docker image.

Pre-built Docker images are [available here](https://codeberg.org/svierne/archipelago-multiworld-docker/packages).
You can download them as follows, replacing `TAG` with your desired Archipelago
version:

```
docker pull codeberg.org/svierne/archipelago-multiworld:TAG
```

## Running the container

You can now spin up a new container:

```
docker run \
  #--user archipelago:archipelago \
  --volume ./Archipelago:/.local/share/Archipelago \
  --publish 38281:38281 \
  archipelago-multiworld
```

Uncomment the `--user` line if you want to use a dedicated UID/GID; the
container supports running as non-root. You could, for example, replace this
with your own UID and GID (probably `1000:1000`).

You probably want to replace the volume path with a more appropriate location
on your system. When running as your own user, this may be your existing
Archipelago directory, probably located at `~/Archipelago`. However, you can
also point to an empty directory, which will then be initialized accordingly.

If you want to use SSL encryption, specify the `SSL_CERT_PATH` and
`SSL_CERT_KEY_PATH` environment variables as follows:

```
docker run \
  #--user archipelago:archipelago \
  --volume ./Archipelago:/.local/share/Archipelago \
  --publish 38281:38281 \
  --env SSL_CERT_PATH="/.local/share/Archipelago/cert.pem" \
  --env SSL_CERT_KEY_PATH="/.local/share/Archipelago/key.pem" \
  archipelago-multiworld
```

`grep` through the logs for a line starting with `entrypoint.sh` to determine
if the container has picked up your SSL certificate. You can also verify that
SSL encryption is enabled by manually connecting to your container instance
using the client included in OpenSSL:

```
openssl s_client -connect your_host:38281
```

## Generating and hosting a game

When starting up, the container is deciding whether or not to generate a new
playthrough based on the presence of `.zip` files in the `Archipelago/output`
directory.

If this directory is *empty*, the container will execute
`Generate.py`, which will read in your YAMLs from `Archipelago/Players` and
expect ROMs to be present in `Archipelago`. You should edit your
`Archipelago/host.yaml` before generating the game! For example, you could set
a server password here.

*Otherwise*, the container will host the game contained in the first `.zip`
file found in `Archipelago/output` using Archipelago's `MultiServer.py`. An
`.apsave` save file of the same name will be placed next to the ZIP.

## Issues and pull requests

Any ideas or patches are highly appreciated! Feel free to send in a PR.
