FROM ghcr.io/dockhippie/ruby:latest@sha256:e36d6026f82334eee3ac5b0e48fe3d025417c4469fb22f812cd1f63db338212d
ENTRYPOINT [""]

# renovate: datasource=rubygems depName=ghi
ENV GHI_VERSION=1.2.0

RUN apk update && \
  apk upgrade && \
  gem install ghi:${GHI_VERSION} && \
  rm -rf /var/cache/apk/*
