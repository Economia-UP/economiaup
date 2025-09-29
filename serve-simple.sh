#!/bin/bash

# Script simple para Jekyll
cd "$(dirname "$0")"

# Configurar bundle para usar gems locales
export BUNDLE_GEMFILE="$(pwd)/Gemfile"
export BUNDLE_PATH="$(pwd)/vendor/bundle"
export BUNDLE_DISABLE_SHARED_GEMS=true

# Limpiar Ruby options problemáticas
env -i HOME="$HOME" USER="$USER" PATH="/usr/bin:/bin" \
    BUNDLE_GEMFILE="$BUNDLE_GEMFILE" \
    BUNDLE_PATH="$BUNDLE_PATH" \
    BUNDLE_DISABLE_SHARED_GEMS="$BUNDLE_DISABLE_SHARED_GEMS" \
    /usr/bin/bundle exec jekyll serve --host 127.0.0.1 --port 4000