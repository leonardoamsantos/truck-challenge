# Truck Challenge

This repository contains infrastructure-as-code solutions for deploying and managing a web server environment using Terraform and Ansible.

## Project Structure

```
ansible/
  ├── ansible.cfg
  ├── playbook.yml
  ├── group_vars/
  │   └── all.yml
  └── roles/
      └── webserver/
          ├── handlers/
          │   └── main.yml
          ├── tasks/
          │   └── configure-server.yml
          └── templates/
terraform/
  ├── main.tf
  ├── output.tf
  ├── providers.tf
  ├── run.sh
  ├── terraform.tfstate
  ├── variables.tf
  └── modules/
      └── virtual-machine/
          ├── main.tf
          ├── output.tf
          └── variables.tf
```

## Overview

- **Terraform**: Used for provisioning cloud infrastructure, including virtual machines.
- **Ansible**: Used for configuration management and application deployment on provisioned servers.

## Getting Started

### Prerequisites

- [Terraform](https://www.terraform.io/downloads.html)
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html)
- Access to a supported cloud provider (configured in `providers.tf`)

### Usage

To provision infrastructure and configure servers, simply run the provided script:

```bash
./run.sh
```

This script will automatically execute all necessary Terraform and Ansible steps for you.

## Customization

- Modify variables in `terraform/variables.tf` and `terraform/modules/virtual-machine/variables.tf` as needed.
- Update Ansible roles and playbooks in `ansible/roles/webserver/` for custom server configuration.

## License

This project is licensed under the MIT License.
