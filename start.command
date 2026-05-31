#!/bin/bash
# Move to the directory where this script is located
cd "$(dirname "$0")"

echo "========================================"
echo "🎯 Starting Shishir's Focus App..."
echo "========================================"

# Set PATH for Node/NPM
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

# Install dependencies if needed
if [ ! -d "client/node_modules" ]; then
    echo "📦 Installing client dependencies..."
    cd client && npm install && cd ..
fi

echo "✅ Environment ready."
echo "🌐 Launching Dashboard..."

cd client && npm run dev
