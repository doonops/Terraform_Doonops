#! /bin/bash
# Instance Identity Metadata Reference - https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-identity-documents.html
sudo apt update -y
sudo apt install -y nginx
sudo systemctl enable nginx
sudo systemctl start nginx  
sudo rm -rf /var/www/html/*
sudo echo '<h1>Welcome to Terraform- Adarsh</h1>' | sudo tee /var/www/html/index.html
