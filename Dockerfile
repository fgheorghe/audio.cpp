FROM ubuntu:24.04

ARG VULKAN_VERSION=1.4.321.1

RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    wget \
    xz-utils \
    software-properties-common \
    libcurl4-openssl-dev \
    libgomp1 libomp-dev \
    python3 python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Newer Mesa RADV (26.x) from kisak PPA — this is what gets you 150+ t/s
RUN add-apt-repository ppa:kisak/kisak-mesa -y && \
    apt-get update && apt-get install -y \
    mesa-vulkan-drivers \
    && rm -rf /var/lib/apt/lists/*

# LunarG Vulkan SDK for build tools (glslc etc)
RUN ARCH=$(uname -m) \
    && wget -qO /tmp/vulkan-sdk.tar.xz \
       https://sdk.lunarg.com/sdk/download/${VULKAN_VERSION}/linux/vulkan-sdk-linux-${ARCH}-${VULKAN_VERSION}.tar.xz \
    && mkdir -p /opt/vulkan \
    && tar -xf /tmp/vulkan-sdk.tar.xz -C /opt/vulkan --strip-components=2 \
    && rm /tmp/vulkan-sdk.tar.xz

ENV VULKAN_SDK=/opt/vulkan
ENV PATH="${VULKAN_SDK}/bin:${PATH}"
ENV LD_LIBRARY_PATH="${VULKAN_SDK}/lib:${LD_LIBRARY_PATH}"

# Clone and compile audio.cpp with Vulkan enabled
WORKDIR /opt/audio.cpp

