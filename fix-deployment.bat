@echo off
echo 🔧 Correction du déploiement GitHub Pages...

echo.
echo 📦 Build de l'application...
flutter build web --release

echo.
echo 📁 Vérification des fichiers...
if exist build\web\index.html (
    echo ✅ Build réussi !
    echo.
    echo 📋 Fichiers générés :
    dir build\web
    echo.
    echo 🔄 Poussage des modifications...
    git add .
    git commit -m "fix: Force rebuild for GitHub Pages deployment"
    git push
    echo.
    echo ✅ Modifications poussées !
    echo.
    echo 📋 Prochaines étapes :
    echo 1. Allez sur https://github.com/jeytee81/Tempo_demoWeb/actions
    echo 2. Vérifiez que le workflow "Deploy to GitHub Pages" se lance
    echo 3. Attendez qu'il se termine (2-3 minutes)
    echo 4. Votre démo sera disponible sur : https://jeytee81.github.io/Tempo_demoWeb/
) else (
    echo ❌ Erreur lors du build
    echo Vérifiez que Flutter est correctement installé
)

pause
