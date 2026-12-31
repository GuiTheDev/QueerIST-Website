#!/usr/bin/env bash
set -euo pipefail
if [ -f .env ]; then echo ".env already exists"; exit 0; fi
key=$(python3 -c "import secrets; print(secrets.token_urlsafe(50))")
sed "s|^SECRET_KEY=.*|SECRET_KEY=$key|" .env.example > .env
echo "Created .env"
