# Zied App

Projet portfolio **DevOps / Cloud** montrant un cycle complet :
**build → conteneurisation → publication sur Microsoft Azure Container Registry → déploiement Kubernetes**
avec des manifests dédiés pour **dev / rct / prod**.

Ce repository est volontairement simple côté logique métier et solide côté pratiques plateforme,
ce qui correspond bien aux attentes pour un poste DevOps/Cloud.

## Ce que ce projet démontre
- Docker multi-étapes (Java 17)
- Utilisation de **Microsoft Azure Container Registry (ACR)** :
  - `x1997z.azurecr.io`
- Manifests Kubernetes par environnement :
  - Isolation par namespace
  - Configuration via ConfigMap et Secret
  - Deployment, Service et Ingress
  - Autoscaling horizontal (HPA)
- CI/CD GitLab avec déploiement selon la branche

## Environnements
| Environnement | Namespace | Tag image | Hôte (exemple) |
|---|---|---|---|
| dev | `zied-app-dev` | `dev` | `zied-app-dev.local` |
| rct | `zied-app-rct` | `rct` | `zied-app-rct.local` |
| prod | `zied-app-prod` | `prod` | `zied-app.example.com` |

> Ajustez les hôtes selon votre DNS/Ingress réel.

## Structure du repo
```
zied-app/
├─ app/                  # code applicatif
├─ Dockerfile
├─ k8s/
│  ├─ dev.yaml
│  ├─ rct.yaml
│  └─ prod.yaml
├─ .gitlab-ci.yml
├─ README.md
└─ BUILD.md
```

## Démarrage rapide
1. Build et tests :
   ```bash
   cd app
   mvn clean test package
   ```
2. Build Docker :
   ```bash
   cd ..
   docker build -t zied-app .
   ```
3. Push vers ACR (Microsoft Azure) :
   ```bash
   az acr login --name x1997z
   docker tag zied-app:latest x1997z.azurecr.io/zied-app:dev
   docker push x1997z.azurecr.io/zied-app:dev
   ```
4. Déploiement :
   ```bash
   kubectl apply -f k8s/dev.yaml
   ```

## Pourquoi ce projet est pertinent pour un poste DevOps/Cloud
- Mise en place d’un packaging container propre
- Gestion d’environnements distincts
- Standardisation de la configuration applicative
- Automatisation de la chaîne CI/CD
