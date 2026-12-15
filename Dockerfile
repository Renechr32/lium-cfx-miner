FROM nvidia/cuda:12.8.0-runtime-ubuntu22.04

RUN apt-get update && apt-get install -y wget tar ca-certificates bsdutils && rm -rf /var/lib/apt/lists/*

WORKDIR /miner

ENV HOST="https://github.com"
ENV RIGEL_VER="1.23.2"
ENV SRB_VER="3.9.6"
ENV SRB_VER_DASH="3-9-6"

ENV RIGEL_PATH="/rigelminer/rigel/releases/download/${RIGEL_VER}/rigel-${RIGEL_VER}-linux.tar.gz"
ENV SRB_PATH="/doktor83/SRBMiner-Multi/releases/download/${SRB_VER}/SRBMiner-Multi-${SRB_VER_DASH}-Linux.tar.gz"

RUN wget -q "${HOST}${RIGEL_PATH}" && \
    tar -xzf "rigel-${RIGEL_VER}-linux.tar.gz" --strip-components=1 && \
    rm "rigel-${RIGEL_VER}-linux.tar.gz"

RUN wget -q "${HOST}${SRB_PATH}" && \
    tar -xzf "SRBMiner-Multi-${SRB_VER_DASH}-Linux.tar.gz" --strip-components=1 && \
    rm "SRBMiner-Multi-${SRB_VER_DASH}-Linux.tar.gz"

RUN printf '#!/bin/sh\nscript -q -e -c "/miner/SRBMiner-MULTI $*" /dev/null\nsleep 15\n' > /miner/start-srb.sh && \
    chmod +x /miner/start-srb.sh -q -e -c "/miner/SRBMiner-MULTI $*" /dev/null\nsleep 15\n' > /miner/start-srb.sh && \
    chmod +x /miner/start-srb.sh
