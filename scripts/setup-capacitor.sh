#!/bin/bash
# setup-capacitor.sh — Full Capacitor setup for Next.js project

set -e

echo "🚀 Setting up Capacitor for Next.js..."

# Check if we're in a Next.js project
if [ ! -f "package.json" ]; then
  echo "❌ Error: No package.json found. Run this in your Next.js project root."
  exit 1
fi

# Install Capacitor dependencies
echo "📦 Installing Capacitor..."
npm install @capacitor/core @capacitor/cli
npm install @capacitor/ios @capacitor/android

# Create/update next.config.js for static export
echo "⚙️ Configuring Next.js for static export..."
if [ -f "next.config.js" ]; then
  echo "⚠️ next.config.js exists. Please manually add: output: 'export', distDir: 'dist'"
else
  cat > next.config.js << 'EOF'
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'export',
  distDir: 'dist',
  images: {
    unoptimized: true
  }
}

module.exports = nextConfig
EOF
fi

# Initialize Capacitor
echo "🔧 Initializing Capacitor..."
read -p "App name (e.g., MyApp): " APP_NAME
read -p "App ID (e.g., com.example.myapp): " APP_ID

npx cap init "$APP_NAME" "$APP_ID" --web-dir dist

# Add platforms
echo "📱 Adding iOS and Android platforms..."
npx cap add ios
npx cap add android

# Build the project
echo "🏗️ Building Next.js..."
npm run build

# Sync to platforms
echo "🔄 Syncing to native platforms..."
npx cap sync

echo ""
echo "✅ Capacitor setup complete!"
echo ""
echo "Next steps:"
echo "  1. Configure app icons in ios/App/App/Assets.xcassets"
echo "  2. Configure app icons in android/app/src/main/res"
echo "  3. Run: npx cap open ios     (opens Xcode)"
echo "  4. Run: npx cap open android (opens Android Studio)"
echo ""
