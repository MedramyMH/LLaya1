#!/bin/bash
echo "🚀 Building LayaneTV..."
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed."
    echo ""
    echo "Install Flutter from: https://docs.flutter.dev/get-started/install"
    echo ""
    exit 1
fi

echo "📦 Getting dependencies..."
flutter pub get

echo ""
echo "🔨 Building Debug APK..."
flutter build apk --debug

echo ""
echo "🔨 Building Release APK..."
flutter build apk --release

echo ""
echo "✅ Build complete!"
echo ""
echo "📱 Debug APK: build/app/outputs/flutter-apk/app-debug.apk"
echo "📱 Release APK: build/app/outputs/flutter-apk/app-release.apk"
