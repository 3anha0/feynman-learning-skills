@echo off
setlocal enabledelayedexpansion
set SCRIPT_DIR=%~dp0
if "%CLAUDE_PLUGIN_ROOT%"=="" (
    for %%i in ("%SCRIPT_DIR%..") do set CLAUDE_PLUGIN_ROOT=%%~fi
)
bash "%CLAUDE_PLUGIN_ROOT%/hooks/session-start"
