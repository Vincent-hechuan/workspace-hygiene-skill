@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

set "SRC=%~dp0"
if "%SRC:~-1%"=="\" set "SRC=%SRC:~0,-1%"

if not exist "%SRC%\SKILL.md" (
    echo [ERROR] 未找到 SKILL.md，请先完整解压 zip 后再双击运行本脚本。
    pause
    exit /b 1
)

echo ================================================
echo   Workspace Hygiene Skill 一键安装 (Windows)
echo ================================================
echo.

call :install_to "%USERPROFILE%\.agents\skills\workspace-hygiene" "通用 Agent (.agents/skills)"

if exist "%USERPROFILE%\.claude" (
    call :install_to "%USERPROFILE%\.claude\skills\workspace-hygiene" "Claude Code (.claude/skills)"
)

echo.
echo ================================================
echo   安装完成！重启或新开对话即可生效。
echo.
echo   上手第一句示例：
echo   "按 workspace-hygiene 规范帮我整理当前工作区，先给方案再动文件。"
echo ================================================
echo.
pause
exit /b 0

:install_to
set "DEST=%~1"
set "LABEL=%~2"
if not exist "%DEST%" mkdir "%DEST%"
if not exist "%DEST%\references" mkdir "%DEST%\references"
copy /Y "%SRC%\SKILL.md" "%DEST%\SKILL.md" >nul
if exist "%SRC%\references\templates.md" (
    copy /Y "%SRC%\references\templates.md" "%DEST%\references\templates.md" >nul
)
echo [OK] 已安装到 %LABEL%:
echo      %DEST%
exit /b 0
