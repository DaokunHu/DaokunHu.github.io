#!/usr/bin/env bash
# The site is now served by Nginx with a Let's Encrypt certificate.
# Jekyll only compiles static files into _site/; run this after editing content.
exec "$(dirname "$0")/deploy/build.sh"
