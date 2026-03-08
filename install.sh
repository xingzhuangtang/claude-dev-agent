#!/bin/bash

echo "Installing Claude Dev Agent Stack..."

# install brew
if ! command -v brew &> /dev/null
then
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

brew install ripgrep fd universal-ctags tree jq git node python tree-sitter

npm install -g @anthropic-ai/claude-code

pip3 install sentence-transformers faiss-cpu gitpython pytest

mkdir -p ~/.claude/rules
mkdir -p ~/.claude/commands
mkdir -p ~/.ai-tools
mkdir -p ~/.ai-index

BASE_URL="https://raw.githubusercontent.com/xingzhuangtang/claude-dev-agent/main"

curl -fsSL $BASE_URL/rules/debugging.md -o ~/.claude/rules/debugging.md
curl -fsSL $BASE_URL/rules/repository.md -o ~/.claude/rules/repository.md
curl -fsSL $BASE_URL/rules/ralph_loop.md -o ~/.claude/rules/ralph_loop.md

curl -fsSL $BASE_URL/commands/ralph.md -o ~/.claude/commands/ralph.md
curl -fsSL $BASE_URL/commands/autopilot.md -o ~/.claude/commands/autopilot.md

curl -fsSL $BASE_URL/tools/repo-map.sh -o ~/.ai-tools/repo-map.sh
curl -fsSL $BASE_URL/tools/debug-search.sh -o ~/.ai-tools/debug-search.sh

chmod +x ~/.ai-tools/*

echo 'export PATH="$HOME/.ai-tools:$PATH"' >> ~/.zshrc

echo "Installation complete"
