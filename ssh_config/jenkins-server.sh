#!/bin/bash

sudo mkdir -p /var/lib/jenkins/.ssh && \
sudo chmod 700 /var/lib/jenkins/.ssh && \
sudo cp key-pair/id_rsa /var/lib/jenkins/.ssh/id_rsa && \
sudo chown -R jenkins:jenkins /var/lib/jenkins/ && \
sudo chmod 600 /var/lib/jenkins/.ssh/id_rsa 

echo "# Jenkins will able Git clone and pull ... throught SSH 
Host gitlab.tss.local
       User jenkins
       Port 22
       Hostname gitlab.tss.local
       IdentityFile ~/.ssh/id_rsa
       StrictHostKeyChecking no
       TCPKeepAlive yes
       IdentitiesOnly yes

Host devspace.tss.local
       User jenkins
       Port 22
       Hostname devspace.tss.local
       IdentityFile ~/.ssh/id_rsa
       StrictHostKeyChecking no
       TCPKeepAlive yes
       IdentitiesOnly yes

# Jenkins will be to SSH to any related server
Host *
       User jenkins
       Port 60122
       IdentityFile ~/.ssh/id_rsa
       StrictHostKeyChecking no" | sudo tee /var/lib/jenkins/.ssh/config

sudo chown -R jenkins.jenkins /var/lib/jenkins/.ssh
sudo chmod 600 /var/lib/jenkins/.ssh/config
