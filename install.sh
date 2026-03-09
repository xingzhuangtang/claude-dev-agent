#!/bin/bash
set -e

echo "Installing Manus-level Claude Dev Stack..."

brew install \
ripgrep \
fd \
universal-ctags \
tree \
jq \
git \
node \
python \
tree-sitter-cli

npm install -g @anthropic-ai/claude-code

pip3 install \
sentence-transformers \
faiss-cpu \
networkx \
tree_sitter \
gitpython \
pytest

mkdir -p ~/.ai-tools
mkdir -p ~/.ai-index

cp tools/* ~/.ai-tools/

chmod +x ~/.ai-tools/*

echo 'export PATH="$HOME/.ai-tools:$PATH"' >> ~/.zshrc

echo "Install complete"
