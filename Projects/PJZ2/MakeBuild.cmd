@echo off
setlocal
if "%~1"=="" goto help
if /i "%~1"=="help" goto help
if /i "%~1"=="--help" goto help
if "%~1"=="/?" goto help
pushd "%~dp0" || exit /b 1
call "..\..\ToolChain\SetPaths.bat"
"..\..\ToolChain\bin\make.exe" %*
set "result=%errorlevel%"
popd
exit /b %result%

:help
echo Planet Disco Balls - run from Projects\PJZ2
echo.
echo   .\MakeBuild.cmd gendemo             Build the packed release
echo   .\MakeBuild.cmd gendemo run         Build and run in WinUAE with AROS
echo   .\MakeBuild.cmd gendemo DEBUG=1     Build the unpacked debug executable
echo   .\MakeBuild.cmd genadf              Build the release disk in Release\ADF
echo   .\MakeBuild.cmd gendata             Convert the assets
echo   .\MakeBuild.cmd gencredits run      Run just the credits
echo   .\MakeBuild.cmd clean               Remove generated outputs
echo.
echo Other parts: genstretchvert genparalines genvector gengreetz genibobs genbackdrop1
exit /b 0
