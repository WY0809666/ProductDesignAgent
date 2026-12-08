@echo off
chcp 65001 >nul
title 形研 - 产品设计研究搭档
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  set "NODE_EXE="
  for /f "delims=" %%i in ('where /r "C:\Program Files\WindowsApps" node.exe 2^>nul') do if not defined NODE_EXE set "NODE_EXE=%%i"
  if not defined NODE_EXE (
    echo 未找到 Node.js。请安装 Node.js 22 或在 Codex 中运行。
    pause
    exit /b 1
  )
) else (
  set "NODE_EXE=node"
)
echo 正在启动形研...
"%NODE_EXE%" server.js
echo 应用已停止。
pause
