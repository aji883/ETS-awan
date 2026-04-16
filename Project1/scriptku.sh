#!/bin/bash
sudo apt-get update
sudo apt install nodejs npm -y
cd /home/admin
sudo mkdir myapp
cd myapp
git clone https://github.com/ajisultan009/UTS-Cloud.git
cd UTS-Cloud
sudo npm init -y
sudo npm install express
sudo npm install pm2 -g
pm2 startup
sudo pm2 start app.js -u admin --watch