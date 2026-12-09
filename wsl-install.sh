#!/usr/bin/bash -i

# Temporarily make installations non-interactive
export DEBIAN_FRONTEND=noninteractive

# Install and setup ranger + other useful stuff
sudo apt update
sudo apt-get install -y ranger tesseract-ocr ffmpeg zstd
echo "alias ranger='. ranger'" >> ~/.bashrc

# Install Ollama
echo "Installing Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

# Get some Ollama models
echo "Getting some Ollama models..."
ollama pull moondream
ollama pull dolphin-phi
ollama pull deepseek-r1:7b
ollama pull glm4:latest
ollama list

# Install pixi
curl -fsSL https://pixi.sh/install.sh | sh
source $HOME/.local/bin/env

# Setup environment
pixi install

export HF_XET_HIGH_PERFORMANCE=1
export HF_XET_NUM_CONCURRENT_RANGE_GETS=32

pixi run download-hf-models
