# Changelog
All notable changes to this project will be documented in this file.

The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-12-08

### Added
- Docker image `ghcr.io/the-little-hackers/memcached`, derived from the
  official Memcached image (version 1.6.45 by default), with a
  healthcheck.
- Jenkins pipeline that builds the image and pushes it to GitHub
  Container Registry with the tags `<memcached-version>` and `latest`.
