#!/bin/bash

run_terraform() {
    cd ./terraform 
    if [ $? -ne 0 ]; then
        echo "Error: Could not change to terraform directory"
        exit 1
    fi

    echo "Initializing Terraform..."
    terraform init
    if [ $? -ne 0 ]; then
        echo "Error: Terraform initialization failed"
        exit 1
    fi

    echo "Validating Terraform configuration..."
    terraform validate
    if [ $? -ne 0 ]; then
        echo "Error: Terraform validation failed"
        exit 1
    fi

    echo "Planning Terraform deployment..."
    terraform plan -out=tfplan
    if [ $? -ne 0 ]; then
        echo "Error: Terraform planning failed"
        exit 1
    fi

    echo "Applying Terraform configuration..."
    terraform apply tfplan
    if [ $? -ne 0 ]; then
        echo "Error: Terraform apply failed"
        exit 1
    fi

    while true; do
        status = az vm wait --name $(terraform output -raw vm_name) --resource-group $(terraform output -raw resource_group_name) --created --interval 10 --timeout 300 2>&1
        if [[ $status == *"VM created"* ]]; then
            echo "VM created successfully."
            echo "Deployment completed successfully!"
            echo "You can access the web server at:"
            terraform output -raw vm_public_ip
            cd ..
            break
        else
            echo "Waiting VM to be created..."
            sleep 30
        fi
    done
}

run_ansible() {

    cd ansible
    
    echo "Running Ansible playbook..."
    ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i hosts.ini playbook.yml
    if [ $? -ne 0 ]; then
        echo "Error: Ansible playbook execution failed"
        exit 1
    fi

    cd ..
    
}

echo "Starting deployment..."

if ! command -v terraform &> /dev/null; then
    echo "Error: Terraform is not installed"
    exit 1
fi

if ! command -v ansible-playbook &> /dev/null; then
    echo "Error: Ansible is not installed"
    exit 1
fi

if ! command -v az &> /dev/null; then
    echo "Error: Azure CLI is not installed"
    exit 1
fi

echo "Checking Azure authentication..."
az account show &> /dev/null || {
    echo "Error: Not logged in to Azure. Please run 'az login'"
    exit 1
}

run_terraform
run_ansible