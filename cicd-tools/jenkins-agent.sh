#!/bin.bash

#resize disk from 20gb to 50gb
growpart /dev/nvme0n1 4
lvextend -l +10G /dev/mapper/RootVG-homeVol
lvextend -l +10G /dev/mapper/RootVG-varVol
lvextend -l +100%FREE /dev/mapper/RootVG-varTmpVol
xfs_growfs /home
xfs_growfs /var/tmp
xfs_growfs /var

yum install java-21-openjdk -y
yum install -y yum-utils
yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo
yum -y install terraform
dnf module disable nodejs -y
dnf module enable nodejs:20 -y
dnf install nodejs -y
yum install zip -y

# docker

yum install -y yum-utils
yum-config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo
yum install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
systemctl start docker
usermod -aG docker ec2-user


# helm installation