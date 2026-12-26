#!/bin/bash
set -e

BUILD_DIR="/opt/audio.cpp/build"

git config --global --add safe.directory /opt/audio.cpp

if [ ! -f "$BUILD_DIR/bin/audiocpp_server" ] || [ "${REBUILD}" = "1" ]; then
	echo "Building audio.cpp with Vulkan support..."
	rm -rf "$BUILD_DIR"
	cmake -B "$BUILD_DIR" \
            -DGGML_VULKAN=ON \
            -DGGML_NATIVE=ON \
            -DBUILD_SHARED_LIBS=OFF \
            -DCMAKE_BUILD_TYPE=Release \
	    -DAUDIOCPP_BUILD_NATIVE_MODEL_MANAGER=ON
	cmake --build "$BUILD_DIR" --config Release -j$(nproc)
	echo "Build complete."
else
    echo "Using existing build. Set REBUILD=1 to force rebuild."
fi

rm -rf "$BUILD_DIR/bin/models" && ln -sfn /opt/models "$BUILD_DIR/bin/models"

# vulkaninfo --summary

# "$BUILD_DIR/bin/audiocpp_server" --backend vulkan --list-devices

exec "$BUILD_DIR/bin/audiocpp_server" \
	--config /opt/audio.cpp/config/server.json \
	"$@"

