#!/usr/bin/env bash
# Build the Jekyll site into the public document root served by Nginx.
set -euo pipefail
cd "$(dirname "$0")/.."

JEKYLL_ENV=production bundle exec jekyll build --destination /var/www/daokunhu.com

echo "Built: /var/www/daokunhu.com (Nginx serves it directly, no restart needed)"
