# 08. Infrastructure as Code

## Terraform

- [main.tf](./terraform/main.tf) — провайдер, ресурс, локальный state
- [variables.tf](./terraform/variables.tf)
- [outputs.tf](./terraform/outputs.tf)

```bash
cd terraform
terraform init
terraform plan
terraform apply -auto-approve
terraform destroy -auto-approve
```

## Ansible

- [inventory.ini](./ansible/inventory.ini)
- [playbook.yml](./ansible/playbook.yml)

```bash
cd ansible
ansible-playbook -i inventory.ini playbook.yml --check
ansible-playbook -i inventory.ini playbook.yml
```
