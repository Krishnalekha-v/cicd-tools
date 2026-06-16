#!/bin/bash

sudo curl -fSL https://pkg.jenkins.io/redhat-stable/jenkins.repo \
  -o /etc/yum.repos.d/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
sudo dnf install java-21-openjdk -y

#resize disk from 20gb to 50gb

growpart /dev/nvme0n1 4
lvextend -l +10G /dev/mapper/RootVG-homeVol
lvextend -l +10G /dev/mapper/RootVG-varVol
lvextend -l +100%FREE /dev/mapper/RootVG-varTmpVol
xfs_growfs /
xfs_growfs /var/tmp
xfs_growfs /var
dnf install jenkins -y
systemctl daemon-reload
systemctl start jenkins
systemctl enable jenkins