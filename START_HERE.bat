@echo off
echo ================================================
echo   NOTIFICATION VAULT - QUICK START
echo ================================================
echo.
echo This will help you set up and run the app.
echo.
echo Prerequisites:
echo 1. Flutter SDK installed and in PATH
echo 2. Android device connected or emulator running
echo.
pause
echo.
echo Checking Flutter installation...
flutter --version
if errorlevel 1 (
    echo ERROR: Flutter not found! Install Flutter first.
    pause
    exit /b 1
)
echo.
echo ================================================
echo Installing dependencies...
echo ================================================
flutter pub get
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo.
echo ================================================
echo Dependencies installed successfully!
echo ================================================
echo.
echo Next steps:
echo 1. Connect your Android device (USB debugging ON)
echo 2. Or start an Android emulator
echo 3. Run: flutter run
echo.
echo For detailed instructions, see README.md and SETUP_GUIDE.md
echo.
pause
