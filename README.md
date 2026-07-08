# Mon Portfolio — Java (Spring Boot) + Angular

Portfolio personnel construit avec :
- **Backend** : Java 17, Spring Boot 3, Spring Data JPA, H2 (dev) / PostgreSQL (prod)
- **Frontend** : Angular 17 (composants standalone), TypeScript

## Structure du projet

```
portfolio/
├── backend/     # API REST Spring Boot
└── frontend/    # Application Angular
```

## Démarrer le backend

Prérequis : Java 17+ et Maven (ou utilise le wrapper si tu en ajoutes un).

```bash
cd backend
mvn spring-boot:run
```

L'API démarre sur `http://localhost:8080/api`.
Console H2 (dev) : `http://localhost:8080/h2-console`
(JDBC URL : `jdbc:h2:file:./data/portfoliodb`, user `sa`, mot de passe vide)

### Endpoints disponibles

| Méthode | URL                  | Description                          |
|---------|----------------------|---------------------------------------|
| GET     | /api/projects         | Liste des projets                    |
| POST    | /api/projects         | Créer un projet                      |
| GET     | /api/skills           | Liste des compétences                |
| GET     | /api/experiences      | Liste des expériences                |
| POST    | /api/contact          | Envoyer un message de contact        |
| GET     | /api/contact          | Lister les messages reçus (à protéger)|

Des données de démonstration sont chargées automatiquement depuis `data.sql`.
Modifie ce fichier avec tes vraies informations (projets, compétences, expériences).

## Démarrer le frontend

Prérequis : Node.js 18+ et npm.

```bash
cd frontend
npm install
npm start
```

L'application est disponible sur `http://localhost:4200`. Elle appelle l'API sur
`http://localhost:8080/api` (configurable dans `src/environments/environment.ts`).

## Personnaliser le contenu

- **Hero** : `frontend/src/app/components/hero/hero.component.ts` (nom, titre)
- **À propos** : `frontend/src/app/components/about/about.component.html`
- **Projets / Compétences / Expériences** : modifie `backend/src/main/resources/data.sql`
- **Style / couleurs** : `frontend/src/styles.css` (variables CSS en haut du fichier)

## Déploiement (pistes)

- **Backend** : Render, Railway, Fly.io ou un VPS avec PostgreSQL (profil `prod`)
- **Frontend** : `npm run build` puis déployer `dist/portfolio-frontend` sur Netlify, Vercel, GitHub Pages ou Firebase Hosting

## Pousser le code sur GitHub

Voir les instructions détaillées en fin de conversation, résumé rapide :

```bash
git init
git add .
git commit -m "Initial commit: portfolio Java + Angular"
git branch -M main
git remote add origin https://github.com/hajatianahanitra/portfolio.git
git push -u origin main
```
