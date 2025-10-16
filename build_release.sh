#!/bin/bash

set -e

echo "Running flutter clean..."
flutter clean

echo "Running flutter pub get..."
flutter pub get

echo "Building release APK..."
flutter build apk --release

echo "Build complete."
