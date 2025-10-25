@echo off
echo 🚀 Déploiement manuel sur GitHub Pages...

echo.
echo 📦 Build de l'application...
flutter build web --release --base-href "/Tempo_demoWeb/"

echo.
echo 📁 Vérification des fichiers...
if exist build\web\index.html (
    echo ✅ Build réussi !
    echo.
    echo 🔧 Configuration Git pour gh-pages...
    git checkout --orphan gh-pages
    git rm -rf .
    git clean -fd
    copy build\web\* .
    git add .
    git commit -m "Deploy Tempo Demo to GitHub Pages"
    git push origin gh-pages
    echo.
    echo ✅ Déploiement manuel terminé !
    echo.
    echo 📋 Prochaines étapes :
    echo 1. Allez sur https://github.com/jeytee81/Tempo_demoWeb/settings/pages
    echo 2. Changez la source vers "Deploy from a branch"
    echo 3. Sélectionnez la branche "gh-pages"
    echo 4. Votre démo sera disponible sur : https://jeytee81.github.io/Tempo_demoWeb/
) else (
    echo ❌ Erreur lors du build
)

pause
