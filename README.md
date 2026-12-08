# Memcached Docker Image

The official [Memcached](https://memcached.org/) Docker image with a
healthcheck, which tells Docker how to test that a container is still
working.

The image is public on GitHub Container Registry:

```shell
docker pull ghcr.io/the-little-hackers/memcached:latest
```

## Tags

- `<memcached-version>` (e.g., `1.6.45`): The image derived from this
  version of Memcached.
- `latest`: The image built by the last run of the pipeline.

The argument `MEMCACHED_VERSION` specifies the version of Memcached to
build the image from; it defaults to `1.6.45`.

## Build

```shell
MEMCACHED_VERSION=1.6.45
```

```shell
docker image build \
    --build-arg MEMCACHED_VERSION=$MEMCACHED_VERSION \
    --file ./Dockerfile \
    --no-cache \
    --platform=linux/amd64 \
    --tag ghcr.io/the-little-hackers/memcached:$MEMCACHED_VERSION \
    --tag ghcr.io/the-little-hackers/memcached:latest \
    .
```

## Push

The Jenkins pipeline builds and pushes the image.  To push it manually,
sign in to GitHub Container Registry with a personal access token
(classic) that has the scope `write:packages`:

```shell
docker login ghcr.io --username <github-username>
```

```shell
docker push ghcr.io/the-little-hackers/memcached:$MEMCACHED_VERSION
```

```shell
docker push ghcr.io/the-little-hackers/memcached:latest
```

> [!NOTE]
> GitHub Container Registry creates a new package as private.  After the
> first push, change its visibility to public in the package settings.

## License

This project is released under the [MIT license](LICENSE.md).
