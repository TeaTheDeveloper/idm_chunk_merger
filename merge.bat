@echo off
setlocal EnableDelayedExpansion

set "parts=vidsrc_buzz"
for /l %%i in (1,1,400) do set "parts=!parts! + vidsrc_buzz%%i"
copy /b !parts! part1 >nul

set "parts=vidsrc_buzz401"
for /l %%i in (402,1,800) do set "parts=!parts! + vidsrc_buzz%%i"
copy /b !parts! part2 >nul

set "parts=vidsrc_buzz801"
for /l %%i in (802,1,1200) do set "parts=!parts! + vidsrc_buzz%%i"
copy /b !parts! part3 >nul

set "parts=vidsrc_buzz1201"
for /l %%i in (1202,1,1600) do set "parts=!parts! + vidsrc_buzz%%i"
copy /b !parts! part4 >nul

set "parts=vidsrc_buzz1601"
for /l %%i in (1602,1,1777) do set "parts=!parts! + vidsrc_buzz%%i"
copy /b !parts! part5 >nul

copy /b part1 + part2 + part3 + part4 + part5 vidsrc_buzz.mp4

del part1 part2 part3 part4 part5

echo.
echo Merge complete: vidsrc_buzz.mp4
pause