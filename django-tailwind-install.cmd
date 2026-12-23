@echo off
cd static\css

if "%1" == "download" (
curl.exe --proxy http://10.40.4.187:10809 -kLo tailwindcss.exe https://github.com/tailwindlabs/tailwindcss/releases/latest/download/tailwindcss-windows-x64.exe
curl.exe --proxy http://10.40.4.187:10809 -kLO https://github.com/saadeghi/daisyui/releases/latest/download/daisyui.mjs
curl.exe --proxy http://10.40.4.187:10809 -kLO https://github.com/saadeghi/daisyui/releases/latest/download/daisyui-theme.mjs
)

tailwindcss.exe -i input.css -o output.css
rem --watch
rem tailwindcss.exe -i input.css -o output.css