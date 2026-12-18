#
# macos-specific shell config
#

# aliases
alias attr-quarantine-remove="sudo xattr -r -d com.apple.quarantine"

#
# ollama
#

# Context window: 64K tokens for coding agents, file reads, and tool calls
# (On a 48 GB Mac, Ollama defaults to 32K because macOS reports < 48 GiB usable VRAM)
export OLLAMA_CONTEXT_LENGTH=65536

# KV cache & attention: Halves context memory usage with near-zero quality los
export OLLAMA_FLASH_ATTENTION=1
export OLLAMA_KV_CACHE_TYPE=q8_0

# Single-user memory efficiency
# Prevents reserving extra KV cache slots & keeps only 1 model loaded
export OLLAMA_NUM_PARALLEL=1
export OLLAMA_MAX_LOADED_MODELS=1

# Increases idle retention to 15m so the model stays warm during brief pauses
export OLLAMA_KEEP_ALIVE=15m
