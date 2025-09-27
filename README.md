# Entorno multi-app con Terraform, Docker y NGINX (Lab04)

Este proyecto implementa un entorno completo con **Terraform** y el proveedor de **Docker**, donde se despliegan los siguientes servicios:

- **3 aplicaciones web (app1, app2, app3)** basadas en NGINX, cada una sirviendo un HTML distinto.
- **Balanceador de carga con NGINX (Round Robin)** que distribuye el tráfico entre las 3 apps.
- **Redis**
- **PostgreSQL**
- **Grafana**

Se soportan **múltiples entornos** (`dev`, `qa`, `prod`) gracias a **workspaces de Terraform**, con sus propios puertos y configuraciones.

---

Integrantes:
- Silva Vega, Héctor Fabrizzio
- Valverde Sihuenza, Wilmer Diego
- John Steven, Alonso Vidal
- FERNANDO MANUEL BENITES MENDOZA

Comandos de ejecución
### 1. Debemos tener encendida el app de docker
### 2. cambiamos de directorio a terraform
### 3. iniciamos terraform con terraform init
### 4. terraform plan para verificar que no hay errores antes de hacer apply
### 5. creamos el workspace "dev" si no lo teniamos creado antes
### 6. terraform apply para levantar los contenedores
### 7. nos vamos a http://localhost:3001 para probar la funcionalidad, refrescamos la página varias veces y veremos que se irá transitando entre el app1, app2, y app3
### 8. por último destruimos el ambiente con terraform destroy.
```
cd terraform
terraform init
terraform plan
terraform workspace new dev
terraform apply -auto-approve

terraform destroy
```
# si ya tienes los workspace dev, qa y prod creados, solo corre el comando "terraform select dev" (qa o prod)
# si terraform apply con el auto approve no te funciona entonces solo corre "terraform apply" y después escribes "yes"
# para ejecutar destroy ve cambiando a cada workspace con "terraform select ..."