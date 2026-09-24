#!/bin/bash

# Start Ollama in the background.
/bin/ollama serve &
# Record Process ID.
pid=$!

# Pause for Ollama to start.
sleep 5

echo "🔴 Retrieve tinyllama:1.1b model..."
ollama pull tinyllama:1.1b
echo "🟢 Done!"

echo "🔴 Retrieve llama3.1:8b model..."
ollama pull llama3.1:8b
echo "🟢 Done!"

echo "🔴 Retrieve mxbai-embed-large embeddings..."
ollama pull mxbai-embed-large
echo "🟢 Done!"

# Wait for Ollama process to finish.
wait $pid