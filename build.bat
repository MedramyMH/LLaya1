@echo off
echo Building LayaneTV...

flutter pub get
flutter build apk --debug
flutter build apk --release

echo.
echo Build complete!
echo Debug APK: build\app\outputs\flutter-apk\app-debug.apk
echo Release APK: build\app\outputs\flutter-apk\app-release.apk
pause
