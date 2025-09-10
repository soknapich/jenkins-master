#!/bin/bash

PUB_KEY_DIR="/usr/local/linux/public_keys"
#
for TSS_USER in `more userlist.txt `;
do
  echo "#-----------------------------------------------------------------"
  echo "# Create user"
  if [ -d "$PUB_KEY_DIR/$TSS_USER" ]; then
    echo "Directory is already existed for user: $TSS_USER "
  else
    echo "Directory is created for user: $TSS_USER "
    mkdir -p $PUB_KEY_DIR/$TSS_USER
  fi
  echo "#-----------------------------------------------------------------"
  echo "# Import ssh-key for the user"
  if [ -f "$PUB_KEY_DIR/$TSS_USER/authorized_keys" ]; then
    echo "The public key is already existed for user: $TSS_USER "
  else
    cp key-pair/$TSS_USER.authorized_keys $PUB_KEY_DIR/$TSS_USER/authorized_keys
    echo "The public key is imported for user: $TSS_USER "    
  fi
  echo "#-----------------------------------------------------------------"
  echo "# Grant user permssion"
  chmod 755 $PUB_KEY_DIR
  chmod 2700 $PUB_KEY_DIR/$TSS_USER
  chmod 640 $PUB_KEY_DIR/$TSS_USER/authorized_keys
  chown -R $TSS_USER:$TSS_USER $PUB_KEY_DIR/$TSS_USER
done
