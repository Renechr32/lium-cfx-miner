FROM nvidia/cuda:12.2.0-base-ubuntu22.04

RUN apt-get update && apt-get install -y wget tar ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /miner

RUN wget -q https://github.com && \
    tar -xzf rigel-1.23.2-linux.tar.gz --strip-components=1 && \
    rm rigel-1.23.2-linux.tar.gz
