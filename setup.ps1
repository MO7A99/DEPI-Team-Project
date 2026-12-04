$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
flutter create --no-pub --platforms=android --org com.velora --project-name velora .
if ($LASTEXITCODE -ne 0) { throw 'Flutter project generation failed' }
python configure_android.py
if (Test-Path test/widget_test.dart) { Remove-Item test/widget_test.dart }
if ($LASTEXITCODE -ne 0) { throw 'Android configuration failed' }
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'Dependency installation failed' }
