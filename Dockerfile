FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    neofetch \
    && rm -rf /var/lib/apt/lists/*

RUN curl -sSf https://sshx.io/get | sh

CMD ["sshx"]
