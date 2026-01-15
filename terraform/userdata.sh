#!/bin/bash
yum update -y
yum install -y git nodejs
npm install -g pm2

git clone https://github.com/NotHarshhaa/DevOps-Projects.git
cd DevOps-Projects/DevOps-Project-39/wanderlust-3tier-project/backend

npm install
pm2 start index.js -i max --name wanderlust-api
pm2 save
