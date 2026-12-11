@echo off
setlocal enabledelayedexpansion

rem Sprawdź, czy podano wszystkie wymagane argumenty
if "%~1"=="" (
    echo Podaj ścieżkę do folderu konfiguracji jako pierwszy argument.
    exit /b
)

set "configFolder=%~1"
set "outputFolder=%~2"
if not exist "%outputFolder%" mkdir "%outputFolder%"

rem Iteruj przez pliki konfiguracyjne w folderze Configs
for %%F in ("%configFolder%\*.ini") do (
    set "configFile=Configs\%%~nxF"
    set "configFileName=%%~nF"
    set "reportFile=%outputFolder%\Raport_!configFileName!.html"
    set "outputFile=%outputFolder%\Output_!configFileName!.txt"

    if not exist "%outputFolder%\Output_!configFileName!.txt" echo. > "%outputFolder%\Output_!configFileName!.txt"
    rem Wywołaj program Python z plikiem konfiguracyjnym
    C:\Users\ilona\AppData\Local\Programs\Python\Python312\python.exe D:\26-01-2024\Newton_Solve\Newton.py "!configFile!" "!outputFile!"


    rem Utwórz raport HTML
    echo ^<html^> > "!reportFile!"
    echo   ^<head^> >> "!reportFile!"
    echo     ^<title^>Raport HTML - !configFileName!^</title^> >> "!reportFile!"
    echo   ^</head^> >> "!reportFile!"
    echo   ^<body^> >> "!reportFile!"
    echo     ^<h1^>RAPORT - !configFileName!^</h1^> >> "!reportFile!"
    echo     ^<hr^> >> "!reportFile!"
    echo. >> "!reportFile!"
    echo     ^<h2^>Wyniki z programu Python^</h2^> >> "!reportFile!"
    type "!outputFile!" >> "!reportFile!"
    echo. >> "!reportFile!"
    echo     ^<h2^>Zawartość pliku konfiguracyjnego^</h2^> >> "!reportFile!"
    type "!configFile!" >> "!reportFile!"
    echo. >> "!reportFile!"
    echo   ^</body^> >> "!reportFile!"
    echo ^</html^> >> "!reportFile!"

    echo Skrypt został wykonany dla konfiguracji: !configFileName!. Raport został utworzony w pliku: "!reportFile!"
)

echo Wszystkie skrypty zostaly wykonane.