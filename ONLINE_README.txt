Velora online demo (Windows)
1. Install Flutter, Python 3.10+, ngrok; authenticate ngrok in your own account (ngrok config add-authtoken ...).
2. Close old Velora servers and ngrok tunnels. Open PowerShell in this project, run: python online_setup.py
3. Enter Gemini key when prompted; choose a listed Flash model. The script tests direct Gemini and public tutor with Arabic, then builds APK. Keep the window running.
4. Upload build/app/outputs/flutter-apk/app-release.apk to your cloud emulator. Offline practice defaults to OFF. Use Arabic system keyboard or the emulator's input facility. If secure storage fails, try a fresh emulator; clearing app data deletes progress.
5. The APK is for a temporary demo. Its URL/token may change each run; rebuild if changed. Token is embedded in APK, not production-grade authentication. Never publish this demo tunnel broadly. Gemini key stays server-side. Stop with Ctrl+C.
