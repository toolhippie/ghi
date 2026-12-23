FROM ghcr.io/dockhippie/ruby:latest@sha256:d9d861a06ef685409c1dc2d1cd5e590fce9bc8c84950fd8e508a1cc740fd47ff
ENTRYPOINT [""]

# renovate: datasource=rubygems depName=ghi
ENV GHI_VERSION=1.2.0

RUN apk update && \
  apk upgrade && \
  gem install ghi:${GHI_VERSION} && \
  rm -rf /var/cache/apk/*
