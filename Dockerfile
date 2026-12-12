FROM debian:bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends tini ca-certificates \
 && rm -rf /var/lib/apt/lists/*

COPY easytier-linux-x86_64/easytier-web-embed /usr/local/bin/
COPY easytier-linux-x86_64/easytier-web /usr/local/bin/

EXPOSE 11211
EXPOSE 22020/udp

ENTRYPOINT ["/usr/sbin/tini", "--"]
CMD ["easytier-web-embed"]
