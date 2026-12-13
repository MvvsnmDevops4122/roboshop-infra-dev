#!/bin/bash

component=$1
environment=$2

# Install Ansible
dnf install ansible -y

# Move to the EC2 user's home directory
cd /home/ec2-user

# Clone the Ansible repository
git clone https://github.com/MvvsnmDevops4122/roboshop-ansible-v3.git

# Move into the repository
cd roboshop-ansible-v3

# Pull the latest changes when running for subsequent times
git pull

# Execute the Ansible playbook for MongoDB
ansible-playbook -e component=$component -e env=$environment main.yaml