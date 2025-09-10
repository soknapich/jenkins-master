#!/bin/bash


echo "#-----------------------------------------------------------------"
echo "# Create sudoer file"
SUDOER_FILE="/etc/sudoers.d/sudoer-users"
if [ -f "$SUDOER_FILE" ]; then
  echo "file $SUDOER_FILE is already existed"
else
  echo "file $SUDOER_FILE is created"
  touch $SUDOER_FILE
fi
#
echo "#-----------------------------------------------------------------"
echo "# Add users into sudoer"
#
SUDOER_FILE="/etc/sudoers.d/sudoer-users"
for TSS_USER in `more userlist.txt`;
do
grep -w "$TSS_USER" $SUDOER_FILE >/dev/null
if [ $? -eq 0 ] 
then
   echo "The user is already in sudoer permission: $TSS_USER "
else
   echo "The user is added in sudoer permission: $TSS_USER "
   echo "$TSS_USER ALL=(ALL) NOPASSWD:ALL" >> $SUDOER_FILE
fi
done