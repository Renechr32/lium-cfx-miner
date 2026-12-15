FROM nvidia/cuda:12.8.0-runtime-ubuntu22.04

RUN apt-get update && apt-get install -y wget tar ca-certificates bsdutils && rm -rf /var/lib/apt/lists/*

WORKDIR /miner

ENV HOST="https://github.com"
ENV RIGEL_PATH="/rigelminer/rigel/releases/download/1.23.2/rigel-1.23.2-linux.tar.gz"
ENV SRB_PATH="/doktor83/SRBMiner-Multi/releases/download/3.9.6/SRBMiner-Multi-3-9-6-Linux.tar.gz"

RUN wget -q "${HOST}${RIGEL_PATH}" && \
    tar -xzf rigel-1.23.2-linux.tar.gz --strip-components=1 && \
    rm rigel-1.23.2-linux.tar.gz

RUN wget -q "${HOST}${SRB_PATH}" && \
    tar -xzf SRBMiner-Multi-3-9-6-Linux.tar.gz --strip-components=1 && \
    rm SRBMiner-Multi-3-9-6-Linux.tar.gz

RUN printf '#!/bin/sh\nscript -q -e -c "/miner/SRBMiner-MULTI $*" /dev/null\nsleep 15\n' > /miner/start-srb.sh && \
    chmod +x /miner/start-srb.sh
