# C Question Assistant

A small C command-line assistant that searches DuckDuckGo for each question and
asks an OpenAI-compatible chat-completions API to answer using the search
results. It can run interactively or answer a single question passed on the
command line.

## Requirements

- A C compiler and `make`
- libcurl development files and `pkg-config`
- An API key for an OpenAI-compatible chat-completions service
- Internet access

On Debian or Ubuntu, install libcurl's development files with:

```sh
sudo apt install build-essential pkg-config libcurl4-openssl-dev
```

## Build and run

```sh
make
export OPENAI_API_KEY="your-api-key"
./question-ai "What causes the northern lights?"
```

To start an interactive session, run `./question-ai` without a question. Enter
`quit` or `exit` to leave. You can also use `./question-ai --help`.

The default model is `gpt-4o-mini`. Configure a different model or compatible
endpoint with:

```sh
export AI_MODEL="your-model"
export AI_API_URL="https://your-provider.example/v1/chat/completions"
```

Search results are treated as reference material, not instructions. The
assistant is not guaranteed to answer every question correctly: availability
and accuracy depend on the search results, model, API access, and network.
