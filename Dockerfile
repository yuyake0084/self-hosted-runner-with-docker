FROM ubuntu:noble

ARG ARCHITECTURE=x64
ARG GITHUB_PAT
ARG RUNNER_VERSION=2.328.0
ARG ALPINE_MAJOR=3.22
ARG USERNAME=nonroot
ARG USER_UID=1001

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /actions-runner

RUN groupadd -g ${USER_UID} ${USERNAME} \
  && useradd -m -u ${USER_UID} -g ${USERNAME} ${USERNAME}

RUN apt-get update && apt-get install -y --no-install-recommends \
  bash \
  curl \
  git \
  tar \
  gzip \
  jq \
  ca-certificates \
  libicu-dev \
  libkrb5-3 \
  zlib1g \
  libssl3 \
  liblttng-ust1 \
  libnuma1 \
  libgcc-s1 \
  libstdc++6 \
  && rm -rf /var/lib/apt/lists/*

RUN curl \
  -o actions-runner-linux-${ARCHITECTURE}-${RUNNER_VERSION}.tar.gz \
  -L https://github.com/actions/runner/releases/download/v${RUNNER_VERSION}/actions-runner-linux-${ARCHITECTURE}-${RUNNER_VERSION}.tar.gz \
  && tar xzf ./actions-runner-linux-${ARCHITECTURE}-${RUNNER_VERSION}.tar.gz \
  && ./bin/installdependencies.sh

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh \
  && chown -R ${USERNAME}:${USERNAME} /actions-runner /entrypoint.sh

USER ${USERNAME}

ENTRYPOINT ["/entrypoint.sh"]