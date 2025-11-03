#!/bin/bash

#Install Java
sudo dnf update -y
sudo dnf install -y dnf-plugins-core
sudo dnf install -y java-17-amazon-corretto-devel

#Install docker and docker compose
sudo dnf update -y
sudo dnf install -y dnf-plugins-core
sudo dnf install -y docker
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $USER
sudo newgrp docker
sudo mkdir -p /usr/local/lib/docker/cli-plugins
sudo curl -SL https://github.com/docker/compose/releases/download/v2.29.7/docker-compose-linux-x86_64 -o /usr/local/lib/docker/cli-plugins/docker-compose
sudo chmod +x /usr/local/lib/docker/cli-plugins/docker-compose


#Install Jenkins
sudo curl -fsSL https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key -o /etc/pki/rpm-gpg/jenkins.io-2023.key
sudo tee /etc/yum.repos.d/jenkins.repo <<EOF
[jenkins]
name=Jenkins
baseurl=https://pkg.jenkins.io/redhat-stable
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/jenkins.io-2023.key
enabled=1
EOF

sudo dnf install -y jenkins
sudo bash -c 'echo "JAVA_HOME=/usr/lib/jvm/java-17-amazon-corretto" > /etc/sysconfig/jenkins'
sudo systemctl daemon-reexec
sudo systemctl enable jenkins
sudo systemctl start jenkins
sudo systemctl status jenkins

#Install Trivy
Trivy:
sudo curl -fsSL -o /tmp/trivy.key https://get.trivy.dev/rpm/public.key
sudo rpm --import /tmp/trivy.key

sudo tee /etc/yum.repos.d/trivy.repo << 'EOF'
[trivy]
name = Trivy repository
baseurl = https://get.trivy.dev/rpm/releases/$basearch/
gpgcheck = 1
enabled = 1
gpgkey = https://get.trivy.dev/rpm/public.key
EOF

sudo dnf install -y trivy


#Install Kubectl
sudo curl -o kubectl https://amazon-eks.s3.us-west-2.amazonaws.com/1.19.6/2021-01-05/bin/linux/amd64/kubectl
sudo chmod +x ./kubectl
sudo mv ./kubectl /usr/local/bin