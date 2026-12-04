from pathlib import Path
p=Path('android/app/src/main/AndroidManifest.xml')
s=p.read_text().replace('android:label="velora"','android:label="Velora"')
if 'android.permission.INTERNET' not in s:
    s=s.replace('<application','<uses-permission android:name="android.permission.INTERNET" />\n    <application',1)
if 'android:allowBackup=' not in s:
    s=s.replace('<application','<application android:allowBackup="false" android:fullBackupContent="false"',1)
p.write_text(s)
p=Path('android/app/src/debug/AndroidManifest.xml')
s=p.read_text()
if 'usesCleartextTraffic' not in s:
    s=s.replace('</manifest>','    <application android:usesCleartextTraffic="true" />\n</manifest>')
p.write_text(s)
# Explicitly set min SDK 23 for encrypted shared preferences.
for p in [Path('android/app/build.gradle.kts'),Path('android/app/build.gradle')]:
    if p.exists():
        s=p.read_text().replace('minSdk = flutter.minSdkVersion','minSdk = 23').replace('minSdkVersion flutter.minSdkVersion','minSdkVersion 23')
        p.write_text(s)
