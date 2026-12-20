@echo off
setlocal
cd /d "%~dp0"
for %%f in (tplink-fr-essai.part00 tplink-fr-essai.part01 tplink-fr-essai.part02) do if not exist "%%f" (
  echo Fichier manquant : %%f
  pause
  exit /b 1
)
if exist "tplink-fr-essai.apk" (
  echo Le fichier tplink-fr-essai.apk existe deja. Deplacez-le avant de recommencer.
  pause
  exit /b 1
)
copy /b "tplink-fr-essai.part00"+"tplink-fr-essai.part01"+"tplink-fr-essai.part02" "tplink-fr-essai.tmp" >nul
if errorlevel 1 goto erreur
certutil -hashfile "tplink-fr-essai.tmp" SHA256 | find /i "c36e4d2b5847ce21e4d75152a021663f06f42e36900ec8476917c8557dc1b848" >nul
if errorlevel 1 goto erreur
move "tplink-fr-essai.tmp" "tplink-fr-essai.apk" >nul
echo APK assemble et verifie : tplink-fr-essai.apk
pause
exit /b 0
:erreur
del "tplink-fr-essai.tmp" 2>nul
echo Echec de l'assemblage ou de la verification. Retelchargez les trois parties.
pause
exit /b 1
