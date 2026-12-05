FROM ghcr.io/dockhippie/ruby:latest@sha256:8ab8df01645fd1e127ec13f1fdbccd12a897cf5f16c3eda7634ba80c426d0084
ENTRYPOINT [""]

# renovate: datasource=rubygems depName=ghi
ENV GHI_VERSION=1.2.0

RUN apk update && \
  apk upgrade && \
  gem install ghi:${GHI_VERSION} && \
  rm -rf /var/cache/apk/*
