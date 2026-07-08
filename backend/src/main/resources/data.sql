-- Compétences
MERGE INTO skills (id, name, category, level) KEY(id) VALUES
  (1, 'Java', 'Backend', 95),
  (2, 'Spring / Spring Security', 'Backend', 90),
  (3, 'Hibernate', 'Backend', 85),
  (4, 'PL/SQL', 'Base de données', 85),
  (5, 'Oracle', 'Base de données', 85),
  (6, 'PostgreSQL', 'Base de données', 75),
  (7, 'SAML / Keycloak / ADFS', 'SSO & Sécurité', 90),
  (8, 'REST / SOAP', 'API', 85),
  (9, 'Linux / Tomcat', 'Serveurs', 80),
  (10, 'Git', 'Outils', 85),
  (11, 'Jenkins', 'Outils', 70),
  (12, 'Docker', 'Outils', 65),
  (13, 'Angular', 'Frontend', 55);

-- Expériences (de la plus récente à la plus ancienne)
MERGE INTO experiences (id, position, company, location, description, start_date, end_date, current) KEY(id) VALUES
  (1, 'Développeur Java (Consultant chez IQERA)', 'BOLZANO Ltd', 'Port Louis, Maurice',
   'Développement et maintenance d''applications métiers en Java / Spring / JSF / Oracle. Mise en place et gestion de solutions SSO (SAML, Keycloak, ADFS), sécurisation des flux d''authentification et gestion des certificats. Déploiement et configuration sur serveurs Tomcat/Linux. Analyse et résolution d''incidents en production. Développement et maintenance de scripts PL/SQL.',
   '2022-01-01', NULL, TRUE),

  (2, 'Développeur Freelance', 'Freelance', NULL,
   'Projet TUP-France : développement d''une application web de création de formulaires dynamiques et génération automatisée de statuts et contrats d''entreprise. Projet Get Coaching : développement des Web Services pour une application mobile de réservation.',
   '2021-01-01', '2022-01-01', FALSE),

  (3, 'Chef de projet Web', 'Hellotana', 'Madagascar',
   'Pilotage de projet web (analyse, conception, suivi) et coordination des équipes techniques.',
   '2020-01-01', '2021-01-01', FALSE),

  (4, 'Ingénieur d''étude et de développement', 'PULSE - Groupe AXIAN', 'Madagascar',
   'Développement et intégration de services pour MVola et TELMA. Création de services SOAP / REST avec Talend. Développement en Java et Python. Intégration de systèmes et maintenance applicative.',
   '2018-01-01', '2020-01-01', FALSE);

-- Projets (à compléter avec tes vrais projets personnels si tu en as)
MERGE INTO projects (id, title, description, image_url, github_url, demo_url, display_order) KEY(id) VALUES
  (1, 'Mon Portfolio', 'Ce site portfolio lui-même, construit avec Spring Boot et Angular.', NULL, 'https://github.com/hajatianahanitra/portfolio', NULL, 1);
