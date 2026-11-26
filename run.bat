@echo off
title SignBridge Pro - Local Server
cd /d "%~dp0"
echo ==========================================================
echo Starting SignBridge Pro...
echo ==========================================================
powershell -ExecutionPolicy Bypass -NoProfile -File "%~dp0serve.ps1"
pause
