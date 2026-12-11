# Architecture DevOps Automatisee

Ce projet presente une chaine DevOps complete de bout en bout :

- **Conteneurisation** : Empaquetage d'une application web avec Docker (`Dockerfile` base sur `nginx:alpine`).
- **Infrastructure as Code (IaC)** : Provisionnement automatique de l'infrastructure locale avec Terraform (`main.tf`).
- **Integration Continue (CI)** : Verification automatique de la construction de l'image Docker via GitHub Actions a chaque `push`.
- **Securite** : Isolation des fichiers d'etat sensibles via `.gitignore`.

## Comment lancer ce projet
```bash
terraform init
terraform apply -auto-approve
```
L'application est ensuite accessible sur `http://localhost:8080`
