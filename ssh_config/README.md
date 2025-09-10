# SSH for Jenkins

There are two parts that has to be done 
1. Jenkins server 
2. Deployment server 

## 1. Jenkins server
```bash
# The Jenkins server deploy anything using ansible over SSH  
cd ssh_config
bash jenkins-server.sh
```


## 2. Deployment server
```bash
cd ssh_config
bash jenkins-client.sh
```