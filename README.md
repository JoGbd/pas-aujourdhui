# 🏃‍♂️ Pas Aujourd'hui...

Générateur d'excuses pour ne pas aller à la course à pied.

## Fonctionnalités

- 😤 Sélection de l'humeur (Fatigué, Flemme, Stressé, Bonne humeur, Grognon, Philosophe)
- 🎭 Types d'excuses (Météo, Santé, Agenda, Philosophique, Technique, Absurde)
- ⚡ Niveau de mauvaise foi réglable (de "Crédible" à "Mythomane pro")
- 📋 Copier l'excuse en un clic
- 🌗 Mode sombre / clair automatique

## Déploiement

### Prérequis

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.5
- Azure CLI authentifié (`az login`)

### Infrastructure

```bash
cd terraform
terraform init
terraform plan
terraform apply
```

Le site sera accessible via l'URL affichée dans l'output `static_website_url`.

## Développement local

Ouvrir `index.html` directement dans un navigateur.
