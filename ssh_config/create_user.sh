#!/bin/bash

# The user will be created without password so they will need
# reset their own password 

# user; check in userlist.txt
echo "#-----------------------------------------------------------------"
echo "# creating user if not existed"
#
for TSS_USER in `more userlist.txt`;
do
CHECKUSER="$(grep ^${TSS_USER}: /etc/passwd)"
if [ -n "${CHECKUSER}" ]; then
   echo "The user is already existed: ${TSS_USER}"
else
   useradd -m -s /bin/bash ${TSS_USER} 
   echo "The user is created: ${TSS_USER}"    
fi
done