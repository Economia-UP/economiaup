#!/bin/bash

# Script para ejecutar Jekyll sin problemas de configuración de Ruby
cd "$(dirname "$0")"

# Limpiar variables de entorno problemáticas
unset RUBYOPT
unset RUBY_DEBUG
unset RUBY_ENGINE
unset RUBY_ROOT
unset RUBY_VERSION

# Usar Ruby del sistema con configuración limpia
export GEM_HOME="$(pwd)/vendor/bundle/ruby/3.2.0"
export GEM_PATH="$(pwd)/vendor/bundle/ruby/3.2.0"
export PATH="$(pwd)/vendor/bundle/ruby/3.2.0/bin:$PATH"

echo "Iniciando Jekyll..."
echo "GEM_HOME: $GEM_HOME"
echo "GEM_PATH: $GEM_PATH"

# Ejecutar Jekyll directamente
ruby -I "$(pwd)/vendor/bundle/ruby/3.2.0/gems/jekyll-4.3.3/lib" \
     "$(pwd)/vendor/bundle/ruby/3.2.0/gems/jekyll-4.3.3/exe/jekyll" serve \
     --host 127.0.0.1 \
     --port 4000 \
     --livereload \
     --trace