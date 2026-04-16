#!/bin/bash
sudo apt-get update
sudo apt install nodejs npm -y
cd /home/admin
sudo mkdir myapp
cd myapp
git clone https://github.com/aji883/ETS-awan.git
cd ETS-awan/expresbasic
sudo npm init -y
sudo npm install express
sudo npm install pm2 -g
pm2 startup
sudo pm2 start app.js -u admin --watch