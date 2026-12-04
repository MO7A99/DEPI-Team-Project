#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
flutter create --no-pub --platforms=android --org com.velora --project-name velora .
python3 configure_android.py
rm -f test/widget_test.dart
flutter pub get
