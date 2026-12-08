# MIT License
#
# Copyright (C) 2026 The Little Hackers.  All rights reserved.
#
# Permission is hereby granted, free of charge, to any person obtaining
# a copy of this software and associated documentation files (the
# "Software"), to deal in the Software without restriction, including
# without limitation the rights to use, copy, modify, merge, publish,
# distribute, sublicense, and/or sell copies of the Software, and to
# permit persons to whom the Software is furnished to do so, subject to
# the following conditions:
#
# The above copyright notice and this permission notice shall be
# included in all copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
# EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
# MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
# IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
# CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
# TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
# SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

# Define the build argument that specifies which version of Memcached
# to use.
ARG MEMCACHED_VERSION=1.6.45

# Use the official Memcached image as the base image.
FROM memcached:${MEMCACHED_VERSION}

LABEL maintainer="The Little Hackers"
LABEL description="Memcached server with healthcheck capability"
# GitHub Container Registry uses this label to connect the image to its
# repository.
LABEL org.opencontainers.image.source="https://github.com/the-little-hackers/ci-cd_memcached-docker-image"

# Switch to the root user to install packages.
USER root

# Install netcat.
RUN apt-get update && apt-get install -y netcat-openbsd

# Copy the healthcheck script.
COPY healthcheck.sh /usr/local/bin/healthcheck.sh
RUN chmod +x /usr/local/bin/healthcheck.sh

# Switch back to the default user.
USER memcache

# Define the health check.
HEALTHCHECK \
    --interval=30s \
    --retries=3 \
    --start-period=10s \
    --timeout=10s \
    CMD /usr/local/bin/healthcheck.sh

# Memcached will be started by the default entry point provided by the
# base image.
