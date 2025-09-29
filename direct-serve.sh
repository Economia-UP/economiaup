#!/bin/bash

# Script para ejecutar Jekyll directamente sin bundle
cd "$(dirname "$0")"

# Configurar rutas de gems
GEM_DIR="$(pwd)/vendor/bundle/ruby/3.2.0"
export GEM_HOME="$GEM_DIR"
export GEM_PATH="$GEM_DIR"

# Configurar Ruby load path
RUBY_LIBS=""
for gem in $(find "$GEM_DIR/gems" -name "lib" -type d); do
    RUBY_LIBS="$RUBY_LIBS:$gem"
done
export RUBYLIB="$RUBY_LIBS"

# Ejecutar Jekyll directamente
echo "Ejecutando Jekyll directamente..."
/usr/bin/ruby -I "$GEM_DIR/gems/jekyll-4.3.3/lib" \
              -I "$GEM_DIR/gems/mercenary-0.4.0/lib" \
              -I "$GEM_DIR/gems/safe_yaml-1.0.5/lib" \
              -I "$GEM_DIR/gems/rouge-4.2.1/lib" \
              -I "$GEM_DIR/gems/kramdown-2.4.0/lib" \
              -I "$GEM_DIR/gems/liquid-4.0.4/lib" \
              "$GEM_DIR/gems/jekyll-4.3.3/exe/jekyll" serve --host 127.0.0.1 --port 4000