# Deploy Jenkins

    We will deploy jenkins into two ways 
    1. Deploy Jenkins on Ubuntu 22.04
    2. Deploy Jenkins using Docker
    We will prefer Deploy Jenkins on Ubuntu 22.04 since it's better for first production and we will need to learn more about it.


## 1. Deploy Jenkins on Ubuntu 22.04
```bash 
# 1.1. Install service 
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee \
     /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
     https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
     /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt-get update
sudo apt-get install openjdk-17-jdk
sudo apt-get install jenkins

sudo systemctl status jenkins
sudo systemctl enable jenkins
sudo systemctl start jenkins

sudo cat /var/lib/jenkins/secrets/initialAdminPassword


# 1.2. Jenkins role
# In order to manage Jenkins users and roles, install the plugin "Role-Based Authorization Strategy"
# Enable plugin "Role-based Authorization Strategy"
-> Plugin Manager -> Role-based Authorization Strategy
# Config "Role-based Strategy"
-> Configure Global


# 1.3. Customize Package
# Jenkins runs the job and other of its own services by the Jenkins user itself.
sudo usermod -aG docker jenkins
# Ansible
sudo apt-get update
sudo apt-get install ansible
ansible --version


# 1.4. SSH 
# We can use Ansible to automate configuration from host machines to remote servers, and to enable the process, we need to enable login from host machines to remote servers.
# Check on secure_ubuntu ssh-configuration.


# 1.5 Nginx 
sudo vim /etc/nginx/sites-enabled/default 
server {
    listen 80;
    server_name jenkins.tss.local;

    # Redirect
    return 301 https://jenkins.tss.local$request_uri;

}
server {
    listen 443 ssl;
    server_name jenkins.tss.local;

    ssl_certificate /usr/local/linux/ssl/tss.local/tss.local.crt;
    ssl_certificate_key /usr/local/linux/ssl/tss.local/tss.local.key;


    access_log      /var/log/nginx/jenkins.access.log;
    error_log       /var/log/nginx/jenkins.error.log;

    ssl_session_cache  builtin:1000  shared:SSL:10m;
    ssl_protocols  TLSv1 TLSv1.1 TLSv1.2;
    ssl_ciphers HIGH:!aNULL:!eNULL:!EXPORT:!CAMELLIA:!DES:!MD5:!PSK:!RC4;
    ssl_prefer_server_ciphers on;
    location / {

        proxy_pass http://localhost:8080;

        proxy_set_header Host              $host;
        proxy_set_header X-Real-IP         $remote_addr;
        proxy_set_header X-Forwarded-For   $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header X-Forwarded-Host  $host;
    }
}

```



## 2. Setup Jenkins using Docker with existing SSL Certificate file
```bash
cd ~/jenkins

sudo docker compose up -d --build 

docker exec -it jenkins cat /var/jenkins_home/secrets/initialAdminPassword
 
# Username: admin
# Password: ****
# Full name: Administrator
# E-mail address: jenkins@technovage.io

# The reset configuration or setting is the same
```
