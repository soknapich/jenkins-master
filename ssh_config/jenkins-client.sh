#!/bin/bash
# 
# Date: 1-Jun-2023
# Update: 1-Jun-2023
# 
# This ssh script will config ssh for jenkins user

# SSH
echo "---> create user --------------"
sudo bash create_user.sh

echo "---> import ssh-key -----------"
sudo bash import_ssh_key.sh

echo "---> add sudoer user ----------"
sudo bash sudoer_user.sh
