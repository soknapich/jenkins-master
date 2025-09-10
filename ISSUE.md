# Issues

```text
# Failed to connect to repository : Command "git ls-remote -h -- https://gitlab.ts.local/povpiseth.phan/androidtestapp.git HEAD" returned status code 128:
# stdout: 
# stderr: fatal: unable to access 'https://gitlab.ts.local/povpiseth.phan/androidtestapp.git/': server certificate verification failed. CAfile: none CRLfile: none

https://stackoverflow.com/questions/49648633/issue-when-cloning-project-from-gitlab-repository-into-jenkins

# Solution:
docker exec -it --user jenkins jenkins bash

echo "[http]  
    sslVerify = false" | tee -a ~/.gitconfig

cat ~/.gitconfig
[http]
    sslVerify = false

docker restart jenkins

```



```text 
Warnings have been published for the following currently installed components:
Jenkins 2.401.1 core and libraries
Stored XSS vulnerability
A fix for this issue is available. Update Jenkins now.
Date: 13-Sep-2023

Solution: just click update 

```