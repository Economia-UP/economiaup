#!/bin/bash

# Script con environment completamente limpio
cd "$(dirname "$0")"

GEM_DIR="$(pwd)/vendor/bundle/ruby/3.2.0"

echo "Intentando ejecutar Jekyll con environment limpio..."

# Ejecutar con environment completamente limpio
env -i \
    HOME="$HOME" \
    USER="$USER" \
    PATH="/usr/bin:/bin:/usr/local/bin" \
    GEM_HOME="$GEM_DIR" \
    GEM_PATH="$GEM_DIR" \
    PWD="$(pwd)" \
    /usr/bin/ruby \
    -I "$GEM_DIR/gems/jekyll-4.3.3/lib" \
    -I "$GEM_DIR/gems/mercenary-0.4.0/lib" \
    -I "$GEM_DIR/gems/safe_yaml-1.0.5/lib" \
    -I "$GEM_DIR/gems/rouge-4.2.1/lib" \
    -I "$GEM_DIR/gems/kramdown-2.4.0/lib" \
    -I "$GEM_DIR/gems/kramdown-parser-gfm-1.1.0/lib" \
    -I "$GEM_DIR/gems/liquid-4.0.4/lib" \
    -I "$GEM_DIR/gems/pathutil-0.16.2/lib" \
    -I "$GEM_DIR/gems/addressable-2.8.6/lib" \
    -I "$GEM_DIR/gems/public_suffix-5.0.5/lib" \
    -I "$GEM_DIR/gems/colorator-1.1.0/lib" \
    -I "$GEM_DIR/gems/concurrent-ruby-1.2.3/lib" \
    -I "$GEM_DIR/gems/i18n-1.14.4/lib" \
    -I "$GEM_DIR/gems/jekyll-sass-converter-3.0.0/lib" \
    -I "$GEM_DIR/gems/sass-embedded-1.74.1-x86_64-linux-gnu/lib" \
    -I "$GEM_DIR/gems/google-protobuf-4.26.1-x86_64-linux/lib" \
    -I "$GEM_DIR/gems/jekyll-watch-2.2.1/lib" \
    -I "$GEM_DIR/gems/listen-3.9.0/lib" \
    -I "$GEM_DIR/gems/rb-fsevent-0.11.2/lib" \
    -I "$GEM_DIR/gems/rb-inotify-0.10.1/lib" \
    -I "$GEM_DIR/gems/ffi-1.16.3/lib" \
    -I "$GEM_DIR/gems/forwardable-extended-2.6.0/lib" \
    -I "$GEM_DIR/gems/em-websocket-0.5.3/lib" \
    -I "$GEM_DIR/gems/eventmachine-1.2.7/lib" \
    -I "$GEM_DIR/gems/http_parser.rb-0.8.0/lib" \
    -I "$GEM_DIR/gems/jekyll-bookshop-3.9.0/lib" \
    -I "$GEM_DIR/gems/dry-inflector-0.3.0/lib" \
    -I "$GEM_DIR/gems/jekyll-sitemap-1.4.0/lib" \
    -I "$GEM_DIR/gems/jekyll-tagging-1.1.0/lib" \
    -I "$GEM_DIR/gems/nuggets-1.6.1/lib" \
    "$GEM_DIR/gems/jekyll-4.3.3/exe/jekyll" serve --host 127.0.0.1 --port 4000 --livereload