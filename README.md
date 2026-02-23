# `quemot-dev/base` container image

This is a very, very simple base image for use with various quemot.dev services. It's almost not worth doing but since we're doing an `apt update` the images are always doing a full rebuild and this is a very straightforward solution for that.

## Building

It's all in the [Dockerfile](./Dockerfile); script/`make` is used for reading [image versions](./version.txt) and tagging correctly.

```bash
make

# OR

./build.sh
```

This upserts two tags:

- `quemot-dev/base:latest`
- `quemot-dev/base:<version-in-version.txt>`

## Versioning

Purely in [version.txt](./version.txt), done as `major.minor`. There is no rhyme or reason and that version might never get updated.