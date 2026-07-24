# Projet Kubernetes K3s – Haute Disponibilité Applicative

## Description

Ce projet présente le déploiement d'une plateforme Kubernetes basée sur K3s intégrant :

- Une application web déployée sur plusieurs nœuds
- Une haute disponibilité applicative
- Un autoscaling (HPA)
- Une solution d'observabilité (Prometheus + Grafana)
- Un tableau de bord Kubernetes (Headlamp)
- Une solution de sauvegarde/restauration avec Velero et MinIO

---

# Architecture

```
CP01
 ├── K3s Server
 ├── Traefik
 ├── Prometheus
 ├── Grafana
 ├── Headlamp
 └── Velero

WK01
 └── Worker

WK02
 └── Worker

BKP01
 └── MinIO
```

---

# Déploiement

Déployer l'application :

```bash
./scripts/deploy.sh
```

---

# Vérification

```bash
./scripts/check.sh
```

---

# Sauvegarde

```bash
./scripts/backup.sh
```

---

# Restauration

```bash
./scripts/restore.sh
```

---

# Arborescence

```
kubernetes/
    namespace.yaml
    deployment.yaml
    service.yaml
    ingress.yaml
    hpa.yaml

helm/
    monitoring-values.yaml
    headlamp-values.yaml

velero/
    backup-storage-location.yaml
    velero-deployment.yaml

scripts/
    deploy.sh
    check.sh
    backup.sh
    restore.sh
```

---

# Interfaces

Application :

http://app.projet-kub.local

Grafana :

http://grafana.projet-kub.local

Headlamp :

http://dashboard.projet-kub.local

---

# Technologies

- Ubuntu
- Kubernetes K3s
- Helm
- Traefik
- Prometheus
- Grafana
- Headlamp
- Velero
- MinIO
