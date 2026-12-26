# audio.cpp (Vulkan)

Dockerized audio.cpp server running on Vulkan. Builds with Vulkan support on first start.

Clone audio.cpp:

`git clone git@github.com:0xShug0/audio.cpp.git audio.cpp`

## Configure

Create a `.env` file next to `docker-compose.yml`:

NOTE: if HF_TOKEN is already configured as a global variable in your shell skip configuring it in .env.

```
HF_TOKEN=hf_your_token            # required, Hugging Face token
MODELS_DIR=/path/to/models        # optional, defaults to ./models
GGML_VK_VISIBLE_DEVICES=1         # optional, defaults to 1 (0-based index)
```

Never commit `.env` (add it to `.gitignore`).

Find your GPU index with:

`docker compose run --rm --entrypoint vulkaninfo audio-cpp --summary`

## Start

```bash
docker compose up -d
```

First start compiles audio.cpp with Vulkan (~a few minutes). Later starts
reuse the existing build. Follow progress with:

```bash
docker logs -f audio_cpp_vulkan
```

## Rebuild after updating the source

The build is cached, so new code in `./audio.cpp` is not picked up
automatically. Force a recompile with either:

```bash
docker compose run --rm -e REBUILD=1 audio-cpp
# or
rm -rf ./audio.cpp/build && docker compose up -d
```
