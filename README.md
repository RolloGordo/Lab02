# Entorno DEV con Terraform (lab02)

Implementar un entorno de 3 apps con docker, redis, postgre y grafana. El entorno debe estar bien configurado con los puertos correctos y una comunicación lógica.

Integrantes:
- Silva Vega, Héctor Fabrizzio
- Valverde Sihuenza, Wilmer Diego

Comandos de ejecución
```
terraform init
terraform workspace new dev
terraform apply -auto-approve

terraform workspace new qa
terraform apply -auto-approve

terraform workspace new prod
terraform apply -auto-approve

terraform destroy
```
# si ya tienes los workspace dev, qa y prod creados, solo corre el comando "terraform select dev" (qa o prod)
# si terraform apply con el auto approve no te funciona entonces solo corre "terraform apply" y después escribes "yes"
# para ejecutar destroy ve cambiando a cada workspace con "terraform select ..."