#!/bin/sh
cd "$(dirname "$0")"
python3 -m pip install -q -r server/requirements.txt
(sleep 2; (xdg-open http://localhost:5000 || open http://localhost:5000) >/dev/null 2>&1) &
python3 server/app.py
