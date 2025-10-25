@echo off
echo 🚀 Configuration du repository GitHub pour Tempo Demo...

echo.
echo 📦 Build de l'application...
flutter build web --release

echo.
echo 🔧 Configuration Git...
git init
git add .
git commit -m "feat: Initial commit - Tempo Demo Portfolio"

echo.
echo 📋 Configuration du remote GitHub...
git branch -M main
git remote add origin https://github.com/jeytee81/Tempo_demoWeb.git

echo.
echo ✅ Configuration terminée !
echo.
echo 📋 Prochaines étapes :
echo 1. Exécutez : git push -u origin main
echo 2. Allez sur https://github.com/jeytee81/Tempo_demoWeb/settings/pages
echo 3. Activez GitHub Pages avec la source "GitHub Actions"
echo 4. Votre démo sera disponible sur : https://jeytee81.github.io/Tempo_demoWeb/
echo.
echo 🎯 Votre démo sera accessible aux recruteurs !

pause
