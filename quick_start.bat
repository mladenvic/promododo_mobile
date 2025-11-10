@echo off
echo 🚀 Starting Promo Dodo Quick Setup...
echo.

echo ✅ Checking Flutter installation...
flutter doctor -v
if %ERRORLEVEL% neq 0 (
    echo ❌ Flutter not found! Please install Flutter first.
    echo Visit: https://docs.flutter.dev/get-started/install/windows
    pause
    exit /b 1
)

echo.
echo ✅ Enabling web support...
flutter config --enable-web

echo.
echo ✅ Installing dependencies...
flutter pub get

echo.
echo ✅ Checking if Chrome is available...
flutter devices

echo.
echo 🌐 Launching Promo Dodo in your browser...
echo This may take a moment on first run...
flutter run -d chrome --web-renderer html

pause