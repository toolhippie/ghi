FROM ghcr.io/dockhippie/ruby:latest@sha256:ee5ae8540f24b93d3e8721a4d50ce19f0c2879bd5b52f3aef700e24014677026
ENTRYPOINT [""]

# renovate: datasource=rubygems depName=ghi
ENV GHI_VERSION=1.2.0

RUN apk update && \
  apk upgrade && \
  gem install ghi:${GHI_VERSION} && \
  rm -rf /var/cache/apk/*
