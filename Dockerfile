FROM ghcr.io/dockhippie/ruby:latest@sha256:816362868eae2339d5555c8ada8ab60a83a5bd655ae9e7cb980458ef07abb018
ENTRYPOINT [""]

# renovate: datasource=rubygems depName=ghi
ENV GHI_VERSION=1.2.0

RUN apk update && \
  apk upgrade && \
  gem install ghi:${GHI_VERSION} && \
  rm -rf /var/cache/apk/*
