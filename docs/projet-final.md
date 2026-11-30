# Module 347 — Évaluation finale : Utiliser un service avec des conteneurs

> Source : `docs/347_08_Projet_Final.pdf` (Veronica Getaz, EPSIC 2026-2027)
> Choix retenu : **option YES-BONUS → docker-compose, sans build multi-stage**

## Deadline

**Rendu Moodle : dimanche 20.12.2026 à 22h**

Retard = −1 point par tranche de 6h entamée :

| Rendu max | Note max (/6) |
|---|---|
| 20.12.2026 @ 22h | 6 |
| 21.12.2026 @ 10h | 5 |
| 21.12.2026 @ 22h | 4 |
| 22.12.2026 @ 10h | 3 |
| 22.12.2026 @ 22h | 2 |
| Après | 1 |

## Planning suggéré

| Date | Tâche |
|---|---|
| 23.11.2026 | Rendu de la charte + choix de l'app & des différences d'environnement |
| 30.11.2026 | Conteneurisation env 1 |
| 07.12.2026 | Conteneurisation env 2 |
| 14.12.2026 | Partage Docker Hub + préparation de la démo |
| 20.12.2026 @ 22h | **Rendu final Moodle** |

## Objectifs & notation

| # | Objectif | Poids |
|---|---|---|
| 1 | Conteneurisation d'une application | 30% |
| 2 | Déploiement en 2 environnements différents | 30% |
| 3 | Partage sur Docker Hub | 20% |
| 4 | Présentation du projet | 20% |
| 5 | **Bonus : utilisation de docker-compose** | **+10%** |

Critères généraux :
- Respect des délais et consignes
- Contenu pertinent et complet
- **Le projet doit fonctionner sur un PC Windows 11 Intel** (attention à l'architecture des images : `linux/amd64`)

## Modalités

- Groupe de 2 ou 3 personnes, application à choix (perso ou projet existant)
- **Charte de groupe** : 1 fichier `.txt` par groupe sur Moodle, **le 23.11.2026 à 18h max**
  - Sans charte rendue → groupes aléatoires
  - Contenu attendu :
    - **Who** : membres de l'équipe, application + technologies choisies
    - **Where** : outils d'échange (mail, chat…), travail en cours / à la maison ?
    - **When** : quand se contacter, que faire si absent ?
    - **Other** : liste des « deal breakers » (non-respect de la charte = possibilité de diviser le groupe)

## 1. Conteneurisation (30%)

- App à choix. Idées de projets existants :
  - https://github.com/docker/awesome-compose/
  - https://github.com/dockersamples/
- **Seule la conteneurisation est notée**, pas le code ni la complexité de l'app
- Fournir un **`.dockerignore` adapté** au projet
- Option no-bonus : build multi-stage
- **Option yes-bonus : docker-compose sans multi-stage**

## 2. Deux environnements (30%)

- Couples possibles : **dev & test** ou **dev & prod**
- Les environnements doivent différer par **au moins 2 caractéristiques**

Exemples de caractéristiques :

| Caractéristique | Env. Développement | Env. Test ou Prod |
|---|---|---|
| Chargement de code | Code source modifiable directement depuis le PC (bind mount) | Code source fixe (dans l'image) |
| Configuration BD | SQLite local pré-peuplé | MySQL, pré-peuplé ou pas |
| Variables d'environnement | `VERBOSE=ON`, `DEBUG=ON` (→ messages de log) | `VERBOSE=OFF`, `DEBUG=OFF` (→ pas de log) |
| Exécution | App exécutée au démarrage | Tests unitaires exécutés au démarrage |
| Sécurité de l'app | Authentification automatique (ex. admin, user) | Aucun utilisateur authentifié |

> **Attention :** Les différences doivent avoir un **effet démontrable et visible**. Le **README explique comment les vérifier**.

## 3. Partage Docker Hub (20%) — option YES-BONUS

- Dépôt **public** sur Docker Hub
- Publier **uniquement les images construites par vous**
  - Les images officielles (`mysql`, `postgres`, `nginx`…) ne sont **pas** republiées → on les référence directement
- Plusieurs services construits par vous (ex. front + API) → **un dépôt par service** :
  - `<compte>/<application>-front:<tag>`
  - `<compte>/<application>-api:<tag>`
- Publier les **2 versions avec le tag correspondant** à chaque environnement (ex. `:dev` et `:prod`)
- Fournir **2 fichiers compose** dans le dépôt Git, ex. `compose.dev.yaml` et `compose.prod.yaml`

Exemple de `compose.prod.yaml` donné :

```yaml
services:
  app:
    image: <compte>/<application>:prod   # votre image, publiée sur Docker Hub
    ports:
      - "8080:3000"
  db:
    image: mysql:8.4                     # image officielle, non republiée
    environment:
      MYSQL_ROOT_PASSWORD: example
```

(Pour mémoire, option no-bonus : partager toutes les images sur Docker Hub, 2 versions taguées = 2 environnements.)

## 4. Présentation (20%)

- **5 min de démo + 3 min de questions**
- Pas de diapositives obligatoires : démo directement dans le terminal et les fichiers
- Contenu de la démo :
  1. Objectif de l'app
  2. Architecture : quels conteneurs, quelles images, quels ports et volumes
  3. Lancement des 2 environnements + **preuve visible de leurs différences**
  4. Les images sur Docker Hub

> **Attention :** Vous devez être capable d'**expliquer chaque ligne** de votre déploiement (Dockerfile, compose…).

## Livrables Moodle

- Sources de l'app : `.zip` **ou** lien repo GitHub/GitLab (public ou partagé avec `vgepsic`)
- **README** contenant :
  - [ ] Fonctionnalités de l'app
  - [ ] Instructions d'installation & d'exécution
  - [ ] Architecture générale : technologies (front, back, BD) + architecture Docker (quoi dans quel conteneur)
  - [ ] Les 2 environnements choisis, les caractéristiques qui les différencient, **comment les vérifier**
  - [ ] Tous les accès nécessaires aux vérifications (user/pwd BD, compte admin, etc.)
  - [ ] Liens Docker Hub

## Checklist projet (bonus docker-compose)

- [ ] Charte `.txt` rendue sur Moodle (23.11.2026, 18h)
- [ ] `Dockerfile` (sans multi-stage)
- [ ] `.dockerignore` adapté
- [ ] `compose.dev.yaml` (ex. bind mount du code, debug ON, SQLite)
- [ ] `compose.prod.yaml` (ex. image Docker Hub `:prod`, debug OFF, MySQL)
- [ ] ≥ 2 différences visibles entre les environnements
- [ ] Images perso poussées sur Docker Hub (public) avec tags `:dev` et `:prod`
- [ ] Testé sur Windows 11 Intel (amd64)
- [ ] README complet
- [ ] Démo de 5 min répétée

## Ressources docker-compose

- Doc officielle (EN) : https://docs.docker.com/compose/
- Tutoriel IONOS (FR) : https://www.ionos.fr/digitalguide/serveur/configuration/tutoriel-docker-compose/
- Tutoriel Alsacréations (FR) : https://www.alsacreations.com/tuto/lire/1838-Docker-compose.html
