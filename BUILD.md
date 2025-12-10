# BUILD - Zied App

Ce projet est un template portfolio DevOps/Cloud qui illustre :
- La conteneurisation avec Docker
- Des manifests Kubernetes par environnement (dev / rct / prod)
- L'injection de configuration via ConfigMap + Secret
- Deployment, Service, Ingress et HPA
- Une stratégie CI/CD GitLab basée sur les branches

**Registry d'images : Microsoft Azure Container Registry (ACR)**  
- ACR utilisé : `x1997z.azurecr.io`

## Prérequis
- Java 17
- Maven
- Docker
- kubectl
- Accès à un cluster Kubernetes avec un contrôleur Ingress (ex. NGINX)
- Un registre d’images sur Microsoft Azure (ACR)

## Build local
```bash
cd app
mvn clean test package
```

## Exécution locale
```bash
java -jar target/*.jar
```

## Build Docker
À la racine du repo :
```bash
docker build -t zied-app .
```

## Push vers Microsoft Azure Container Registry
```bash
az acr login --name x1997z

docker tag zied-app:latest x1997z.azurecr.io/zied-app:dev
docker push x1997z.azurecr.io/zied-app:dev

docker tag zied-app:latest x1997z.azurecr.io/zied-app:rct
docker push x1997z.azurecr.io/zied-app:rct

docker tag zied-app:latest x1997z.azurecr.io/zied-app:prod
docker push x1997z.azurecr.io/zied-app:prod
```

## Déploiement Kubernetes
```bash
kubectl apply -f k8s/dev.yaml
# ou
kubectl apply -f k8s/rct.yaml
# ou
kubectl apply -f k8s/prod.yaml
```

## Notes
- Les probes ciblent par défaut Spring Boot Actuator :
  - `/actuator/health/readiness`
  - `/actuator/health/liveness`
  Si votre application n'expose pas ces endpoints, adaptez ou supprimez les probes dans les manifests.
