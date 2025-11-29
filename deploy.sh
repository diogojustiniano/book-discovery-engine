#!/bin/bash

echo "📚 Book Discovery Engine - Quick Deploy Script"
echo "=============================================="
echo ""

# Check if npm is installed
if ! command -v npm &> /dev/null
then
    echo "❌ npm is not installed. Please install Node.js first:"
    echo "   Visit: https://nodejs.org/"
    exit 1
fi

echo "✅ npm found"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo "✅ Dependencies installed"
echo ""

# Ask user which platform
echo "Where would you like to deploy?"
echo "1) Vercel (Recommended - Fastest)"
echo "2) Netlify"
echo "3) Just build locally (no deploy)"
echo ""
read -p "Enter your choice (1-3): " choice

case $choice in
    1)
        echo ""
        echo "🚀 Deploying to Vercel..."
        if ! command -v vercel &> /dev/null
        then
            echo "Installing Vercel CLI..."
            npm install -g vercel
        fi
        vercel
        ;;
    2)
        echo ""
        echo "🚀 Deploying to Netlify..."
        if ! command -v netlify &> /dev/null
        then
            echo "Installing Netlify CLI..."
            npm install -g netlify-cli
        fi
        netlify deploy --prod
        ;;
    3)
        echo ""
        echo "🔨 Building locally..."
        npm run build
        echo ""
        echo "✅ Build complete! Files are in the 'dist' folder"
        echo "   You can upload these to any web host"
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "✅ Done! Your Book Discovery Engine is ready!"
echo ""
