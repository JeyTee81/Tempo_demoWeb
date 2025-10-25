@echo off
echo 🚀 Déploiement de Tempo Demo sur GitHub Pages...

echo.
echo 📦 Build de l'application web...
flutter build web --release

echo.
echo 📁 Préparation des fichiers...
if exist build\web\index.html (
    echo ✅ Build réussi !
    echo.
    echo 📋 Prochaines étapes :
    echo 1. Commitez et poussez vos changements sur GitHub
    echo 2. Le déploiement se fera automatiquement via GitHub Actions
    echo 3. Votre démo sera disponible sur : https://jeytee81.github.io/Tempo_demoWeb/
    echo.
    echo 🎯 Votre démo est prête pour le déploiement !
) else (
    echo ❌ Erreur lors du build
    echo Vérifiez que Flutter est correctement installé
)

pause
