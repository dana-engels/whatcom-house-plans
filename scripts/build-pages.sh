#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
staging=$(mktemp -d .pages-dist.XXXXXXXX)
trap 'rm -rf "$staging"' 0
trap 'exit 1' HUP INT TERM

# Only the website and its Pages routing files belong in the deployment.
mkdir "$staging/stock-plans-1"
cp index.html 404.html script.js styles.css robots.txt sitemap.xml _headers _redirects "$staging/"
cp stock-plans-1/index.html "$staging/stock-plans-1/"
cp -R assets "$staging/"

rm -rf dist
mv "$staging" dist
