FROM jenkins/jenkins:lts-jdk11

USER root

RUN apt update && apt install -y apt-transport-https \
       ca-certificates curl gnupg2 \
       software-properties-common
RUN curl -fsSL https://download.docker.com/linux/debian/gpg | apt-key add -
RUN apt-key fingerprint 0EBFCD88
RUN add-apt-repository \
       "deb [arch=amd64] https://download.docker.com/linux/debian \
       $(lsb_release -cs) stable"

RUN apt update \
    && apt upgrade -y \
    && apt install -y \
    docker-ce-cli \
    wget \
    android-sdk 

RUN mkdir -p /usr/lib/android-sdk/cmdline-tools \
    && cd /usr/lib/android-sdk/cmdline-tools \
    && wget https://dl.google.com/android/repository/commandlinetools-linux-8512546_latest.zip \
    && unzip commandlinetools-linux-8512546_latest.zip \
    && rm commandlinetools-linux-8512546_latest.zip 

ARG ANDROID_HOME=/usr/lib/android-sdk
ENV ANDROID_HOME=/usr/lib/android-sdk

RUN echo "export PATH=$PATH:$ANDROID_HOME/cmdline-tools/cmdline-tools/bin"
RUN echo "export PATH=$PATH:$ANDROID_HOME/platform-tools"

RUN echo yes | $ANDROID_HOME/cmdline-tools/cmdline-tools/bin/sdkmanager --licenses
RUN echo yes | $ANDROID_HOME/cmdline-tools/cmdline-tools/bin/sdkmanager "platform-tools" "platforms;android-29"

RUN chmod -R 777 $ANDROID_HOME

USER jenkins

RUN jenkins-plugin-cli --plugins "blueocean:1.25.5 docker-workflow:1.29"