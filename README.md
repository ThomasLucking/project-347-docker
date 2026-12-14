# Rsbuild project

## Setup

Install the dependencies:

```bash
pnpm install
```

## Get started

Start the dev server, and the app will be available at [http://localhost:3000](http://localhost:3000).

```bash
pnpm run dev
```

Build the app for production:

```bash
pnpm run build
```

Preview the production build locally:

```bash
pnpm run preview
```

## Docker

### Architecture

| Conteneur | Image | Rôle | Port dev | Port prod |
|---|---|---|---|---|
| `app` | `thomas964/todo-list-react` (la nôtre) | Front React, TypeScript, Zustand, servi par Rsbuild | 3000 | 8080 |
| `api` | `postgrest/postgrest:v16.8` (officielle) | API REST | 3001 | 8081 |
| `db` | `postgres:17-alpine` (officielle) | Base de données, volume `data` | non exposé | non exposé |

Le navigateur appelle `app` pour la page et `api` pour les données. `api` parle à `db` sur le réseau Compose.

### Lancement

Dev (construit l'image) :

```bash
docker compose -f compose.dev.yaml up --build
```

Prod (utilise l'image publiée ; `DOCKERHUB_USER` permet de choisir un autre compte) :

```bash
docker compose -f compose.prod.yaml up
```

- Dev : http://localhost:3000/react-todo-igortrajic/
- Prod : http://localhost:8080/react-todo-igortrajic/

Si le port 3000 est occupé, définir `DEV_PORT` (par exemple `3005`).

Arrêter et effacer la base (les scripts SQL ne s'exécutent que sur une base vide) :

```bash
docker compose -f compose.dev.yaml down -v
```

### Différences entre les environnements

| Caractéristique | Dev | Prod | Vérification |
|---|---|---|---|
| Chargement du code | `src/` monté depuis le PC | Code figé dans l'image | Modifier le titre dans `src/App.tsx` : seul le dev change |
| Debug | Activé | Désactivé | Dev : bandeau « DEV MODE » et logs `[DEBUG]` dans la console du navigateur |
| Données | Deux tâches d'exemple | Base vide | Ouvrir les deux applications |

### Accès

Base `todo`, utilisateur `todo`, mot de passe `todo` :

```bash
docker compose -f compose.dev.yaml exec db psql -U todo todo
```

### Publication sur Docker Hub

Depuis la racine du projet, dans cet ordre.

1. Construire les deux images :

```bash
docker compose -f compose.dev.yaml build
docker build --platform linux/amd64 -t thomas964/todo-list-react:prod .
```

2. Démarrer et vérifier les deux environnements :

```bash
docker compose -f compose.dev.yaml up -d
docker compose -f compose.prod.yaml up -d
```

3. Publier les images (se connecter avec le compte `thomas964`) :

```bash
docker login -u thomas964
docker push thomas964/todo-list-react:dev
docker push thomas964/todo-list-react:prod
```

4. Arrêter les conteneurs :

```bash
docker compose -f compose.dev.yaml down
docker compose -f compose.prod.yaml down
```

Liens Docker Hub : https://hub.docker.com/r/thomas964/todo-list-react (tags `dev` et `prod`)

## Learn more

To learn more about Rsbuild, check out the following resources:

- [Rsbuild documentation](https://rsbuild.rs) - explore Rsbuild features and APIs.
- [Rsbuild GitHub repository](https://github.com/web-infra-dev/rsbuild) - your feedback and contributions are welcome!

## Features
Task Management: Create new tasks with a title, due date, and optional description.

Inline Editing: Edit task titles, descriptions, and dates directly within the list using the EditableField component.

Organization:

Sorting: Sort tasks by Name or Due Date.

Filtering: Filter tasks by "All", "Done", or "Not Done" status.

Bulk Actions: Option to delete all tasks at once.

State Management: Powered by Zustand for predictable global state handling.

Error Handling: Global error popup system to alert users of API or validation failures.

Persistence: All data is stored in PostgreSQL through a PostgREST API.

## Component Description
App: The root component that wraps the application in ErrorBoundary and Suspense. It orchestrates the main layout.

TodoCreationForm: Handles input validation and submission of new tasks.

TodoManagement: Provides controls for sorting, filtering, and bulk deletion.

TodoList: Filters and sorts the raw todo list based on store state before rendering items.

TodoItem: Represents a single task card with a checkbox and delete button.

EditableField: A reusable UI component that switches between read-only text and an input/textarea for inline editing.

## Diagram 

<img width="1491" height="868" alt="image" src="https://github.com/user-attachments/assets/c30db2fe-cb85-4444-b39b-230144013905" />

