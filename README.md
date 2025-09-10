# Jenkins 2.387.2 LTS on Ubuntu 22 

# Introduction

    Jenkins is an open-source tool for automation that runs on Java. It is such a popular tool for CI/CD in DevOps. It can automate the parts of software development related to building, testing, and deploying, facilitating continuous integration and continuous delivery. We can set up Jenkins’ job depending on our requirements. 

# Installation Requirement

    This section is about explaining a brief description of the requirements needed to install Jenkins 2.387.2 on Ubuntu 22. Below are just the main requirements to manually install Jenkins using apt. It may have many more requirements to configure, depending on your OS and the environment you want to install. 
    Jenkins stores a lot of data related to builds and jobs, so it requires a large of drive space to install and run. 

    **Hardware requirements recommend:**
    4 GB of Ram, 50 GB of drive space
    
    **Software requirements:**
    Jenkins requires the Java Runtime Environment (JRE) and it is able to use Java versions 11 and 17. But we recommend version 17. It will be easier to keep up with Jenkins’ latest version. 

# Jenkins Pipeline Tutorial

    This production server we setup on Ubuntu 22.04 LTS which not using docker since we will work around more on it and it's good practices.


### Image
```text
# Jekins
https://github.com/jenkinsci/docker
https://hub.docker.com/r/jenkins/jenkins
https://www.jenkins.io/doc/book/installing/docker/
https://dev.to/andresfmoya/install-jenkins-using-docker-compose-4cab

# Nginx reverse proxy 
https://www.jenkins.io/doc/book/system-administration/reverse-proxy-configuration-nginx/

# Plugin
https://plugins.jenkins.io/blueocean/#releases
https://plugins.jenkins.io/docker-workflow/#releases
https://www.jenkins.io/doc/tutorials/create-a-pipeline-in-blue-ocean/

# To use the latest LTS: docker pull jenkins/jenkins:lts-jdk11
https://www.jenkins.io/download/
https://www.programonaut.com/setup-ssl-with-docker-nginx-and-lets-encrypt/

https://youtu.be/pMO26j2OUME?list=PLe6iOyDz5P9DwwLj-abdo3rYemzGjYHHb
https://youtu.be/f9qyXUhdyUo
```

# Get-Stared JenKins 
### Run Jenkins in Docker Container - Jenkins Pipeline Tutorial for Beginners 1/4

```text
- Pull Jenkins Image and run container
- Initialize Jenkins and install default plugins
- Create First Admin User
- Types of Jenkins Projects
```

```text
# docker-compose.yml
# |- Jenkins 
#    ---> Dockerfile : jenkins/jenkins:lts-jdk11
# |- Nginx reverse-proxy
#    ---> nginx:latest

# Install plugin 
# - blueocean:1.25.5
# - docker-workflow:1.29

```



### Reference 

https://pkg.jenkins.io/debian-stable/

https://www.digitalocean.com/community/tutorials/how-to-install-jenkins-on-ubuntu-20-04

