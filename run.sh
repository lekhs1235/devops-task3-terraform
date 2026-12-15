#!/bin/bash
mkdir -p logs
terraform init 2>&1 | tee logs/1-init.log
terraform plan 2>&1 | tee logs/2-plan.log
terraform apply -auto-approve 2>&1 | tee logs/3-apply.log
terraform state list 2>&1 | tee logs/4-state-list.log
terraform state show docker_container.nginx 2>&1 | tee logs/5-state-show.log
docker ps 2>&1 | tee logs/6-docker-ps.log
echo "Open http://localhost:8080 in your browser now. Take a screenshot."
read -p "Press Enter to destroy the container..."
terraform destroy -auto-approve 2>&1 | tee logs/7-destroy.log
docker ps 2>&1 | tee logs/8-docker-ps-after-destroy.log
