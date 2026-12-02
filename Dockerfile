FROM ghcr.io/dockhippie/ruby:latest@sha256:e431c67f3c848246f168f3881bd1eef5fbe697372a9d28b01ae58b6d291c6e29
ENTRYPOINT [""]

# renovate: datasource=rubygems depName=ghi
ENV GHI_VERSION=1.2.0

RUN apk update && \
  apk upgrade && \
  gem install ghi:${GHI_VERSION} && \
  rm -rf /var/cache/apk/*
