FROM ubuntu:24.04

# Install dependencies
RUN apt-get update && \
    apt-get install --no-install-recommends -y \
        build-essential \
        ca-certificates \
        cmake \
        gcc-arm-none-eabi \
        git \
        libnewlib-arm-none-eabi \
        libstdc++-arm-none-eabi-newlib \
        python3 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Pico SDK
ENV PICO_SDK_PATH=/opt/pico-sdk
ARG PICO_SDK_URL="https://github.com/raspberrypi/pico-sdk.git"
ARG PICO_SDK_TAG=2.2.0
RUN git clone --recurse-submodules $PICO_SDK_URL --branch $PICO_SDK_TAG $PICO_SDK_PATH

# Picotool
ARG PICOTOOL_SRC_PATH=/opt/picotool
ARG PICOTOOL_SRC_URL="https://github.com/raspberrypi/picotool.git"
ARG PICOTOOL_TAG=2.2.0
RUN git clone $PICOTOOL_SRC_URL --branch $PICOTOOL_TAG $PICOTOOL_SRC_PATH \
    && cd $PICOTOOL_SRC_PATH \
    && mkdir build \
    && cd build \
    && cmake .. \
    && make -j$(nproc) \
    && make install \
    && rm -rf $PICOTOOL_SRC_PATH

ADD build.sh /opt/build.sh
RUN chmod +x /opt/build.sh

RUN mkdir -p /project
WORKDIR /project

ENTRYPOINT ["/opt/build.sh"]
