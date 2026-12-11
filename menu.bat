@echo off
:menu
cls
echo Menu
echo 1. Uruchom program newton.py
echo 2. Wygeneruj raport
echo 3. Backup
echo 4. Zakoncz dzialanie
set /p option=Wybierz opcje (wpisz numer): 

if "%option%"=="1" (
    newton.py
if "%option%"=="2" (
    raport.py
)
) else if "%option%"=="3" (
    echo Tworzenie kopii zapasowej...
    xcopy /E /I /Y .\* ..\backup
    echo Kopia zapasowa zostala utworzona w folderze backup.
    pause
) else if "%option%"=="4" (
    echo Zakonczono dzialanie.
    exit /b
) else (
    echo Nieprawidlowa opcja. Wybierz ponownie.
    timeout /nobreak /t 2 >nul
    goto menu
)
