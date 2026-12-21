#!/bin/bash
BRANCH=$(git rev-parse --abbrev-ref HEAD)
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
# -E: full rebuild, so sitemap.xml lists every page and not only the changed ones.
sphinx-build -E -b html . _build/html/$BRANCH