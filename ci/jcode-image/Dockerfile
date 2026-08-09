FROM node:20.18.2-bookworm-slim AS dependencies
RUN apt-get update \
  && apt-get install -y --no-install-recommends build-essential libkrb5-dev pkg-config python3 \
  && rm -rf /var/lib/apt/lists/*
ENV PYTHON=/usr/bin/python3
WORKDIR /usr/lib/code-server
COPY release/ ./
RUN npm install --unsafe-perm --omit=dev

FROM node:20.18.2-bookworm-slim
RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    ca-certificates curl dumb-init git git-lfs openssh-client procps \
  && rm -rf /var/lib/apt/lists/*
RUN usermod --login coder --home /home/coder --move-home node \
  && groupmod --new-name coder node \
  && usermod --shell /bin/bash coder
COPY --from=dependencies --chown=coder:coder /usr/lib/code-server /usr/lib/code-server
COPY ci/jcode-image/code-server-entrypoint.sh /usr/local/bin/code-server
RUN chmod 755 /usr/local/bin/code-server \
  && mkdir -p /home/coder/project \
  && chown -R coder:coder /home/coder
USER coder
WORKDIR /home/coder/project
EXPOSE 8080
ENTRYPOINT ["/usr/bin/dumb-init", "--", "code-server"]
CMD ["--bind-addr", "0.0.0.0:8080", "--auth", "none", "--restrict-workspace-root", "/home/coder/project", "/home/coder/project"]
