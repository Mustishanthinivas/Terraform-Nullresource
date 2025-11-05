#!/bin/bash
sudo rm -rf Devopsb22-Dev
sudo apt-get update
sudo apt-get install -y nginx jq
git clone -b Devopsb22-Dev https://github.com/Mustishanthinivas/dockertest1.git
cd devopsb22-dev
sudo cp index.html /var/www/html/index.html
sudo cp scorekeeper.js /var/www/html/scorekeeper.js
sudo cp style.css /var/www/html/style.css
sudo service nginx restart