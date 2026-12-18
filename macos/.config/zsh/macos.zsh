#
# macos-specific shell config
#

# aliases
alias attr-quarantine-remove="sudo xattr -r -d com.apple.quarantine"

#
# ollama
#

# Context window
# The default on my machine should be 32k. Tweak it if necessary.
# export OLLAMA_CONTEXT_LENGTH=32768

# cache type q8_0 is a memory-saving choice for longer contexts
# select it when memory is a concern
# export OLLAMA_KV_CACHE_TYPE=q8_0
# export OLLAMA_FLASH_ATTENTION=1 # required by cache type q8_0. it should be already enabled by default

# Prevents reserving extra KV cache slots & keeps only 1 model loaded
export OLLAMA_NUM_PARALLEL=1
export OLLAMA_MAX_LOADED_MODELS=1

# The default should be fine, increase to 15 minutes or more if necessary
# export OLLAMA_KEEP_ALIVE=15m
