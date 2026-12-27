<!--
╔══════════════════════════════════════════════════════════════╗
║  🔀 Pull Request WebSupport                                  ║
║  Remplissez chaque section. Supprimez celles non applicables ║
║  en les marquant « N/A ». Les commentaires HTML sont invisibles. ║
╚══════════════════════════════════════════════════════════════╝
-->

![PR](https://img.shields.io/badge/🔀_PULL_REQUEST-WebSupport-orange?style=for-the-badge)

## 📝 Résumé

<!-- En 1 à 3 phrases : quoi, pourquoi, pour qui. Titre de PR au format Conventional Commits : type(portée): description -->

## 🔗 Issue et jalon liés

- Ferme : closes #
- Lié à : #
- Jalon : <!-- ex. v0.3.0 -->

## 🏷️ Type de changement

- [ ] 📝 `docs` : contenu pédagogique (chapitre, README, ROADMAP, CHANGELOG)
- [ ] 🧪 `feat` : nouvel exercice, fiche ou script
- [ ] 🐛 `fix` : correction (contenu, lien, script, workflow)
- [ ] 📐 `diagram` : schéma, image ou diagramme Mermaid
- [ ] ⚙️ `ci` : workflow GitHub Actions, Dependabot, lychee, pre-commit
- [ ] ♻️ `refactor` : réorganisation sans changement de fond
- [ ] 🌍 `i18n` : traduction
- [ ] 🔐 `security` : correctif lié à la sécurité
- [ ] 💥 **Changement cassant** : renommage de fichier, déplacement, rupture de lien

## 🧭 Zones impactées

- [ ] 🔵 `docs/01-internet.md`
- [ ] 🟢 `docs/02-adresses-ip.md`
- [ ] 🟠 `docs/03-dns.md`
- [ ] 🔴 `docs/04-serveurs.md`
- [ ] 🧪 `exercices/` (fiches)
- [ ] 🤖 `exercices/scripts/`
- [ ] 🖼️ `assets/`
- [ ] 🔄 `.github/workflows/`
- [ ] 🏷️ `.github/badges/`
- [ ] 🌐 `.github/pages/`
- [ ] 📘 Racine (`README.md`, `ROADMAP.md`, `CHANGELOG.md`, `structure`)

## 🔬 Détails techniques

<!-- Décrivez l'approche, les choix, les compromis. Pour un workflow : déclencheurs, permissions, versions épinglées. Pour un script : arguments, codes de sortie, dépendances. -->

### 📋 Fichiers ajoutés, modifiés ou supprimés

| Fichier | Action | Description |
|---|:---:|---|
| `` | ➕ / ✏️ / 🗑️ | |

## 📚 Sources et justification technique

<!-- Chaque affirmation technique doit être sourcée. -->

- [ ] RFC citées (numéro et section) : 
- [ ] Documentation officielle ou page de manuel (`man`) : 
- [ ] Mesure reproductible ou sortie de commande fournie
- [ ] N/A (pas d'affirmation technique nouvelle)

## 🧪 Tests et validation

### 🧹 Qualité automatique

- [ ] `pre-commit run --all-files` passe sans erreur
- [ ] `markdownlint-cli2 "**/*.md"` passe sans erreur
- [ ] `lychee --no-progress "**/*.md"` : aucun lien mort
- [ ] `actionlint` passe (si workflow modifié)
- [ ] `shellcheck` passe (si script Bash modifié)
- [ ] La CI GitHub Actions est au vert (lint, liens, docs)

### 📊 Rendu

- [ ] Rendu vérifié sur GitHub (aperçu de la PR)
- [ ] Diagrammes Mermaid affichés correctement (ou testés sur [mermaid.live](https://mermaid.live))
- [ ] Tableaux et listes bien formés
- [ ] Ancres et liens internes fonctionnels (sommaire, chapitres, `exercices/`)
- [ ] Images : texte alternatif présent, poids raisonnable

### 🧪 Exercices et scripts (si applicable)

- [ ] Les commandes sont **en lecture seule** (aucune modification du système)
- [ ] Les cibles sont réservées à la documentation (`example.com`, `203.0.113.0/24`, `2001:db8::/32`) ou des services publics de test
- [ ] Aucune action intrusive ou en masse contre des tiers
- [ ] `#!/usr/bin/env bash` et `set -euo pipefail` présents
- [ ] Arguments validés (pas d'injection de commande)
- [ ] Code de sortie cohérent (0 succès, non nul en erreur)
- [ ] Testé sur : 🐧 Linux / 🍎 macOS / 🪟 WSL (cocher ci-dessous)
- [ ] 🐧 Linux
- [ ] 🍎 macOS
- [ ] 🪟 Windows / WSL
- [ ] Exemples de sortie marqués comme illustratifs
- [ ] Corrigé fourni (balise `<details>`)

### 🔄 Workflows (si applicable)

- [ ] Permissions minimales (`permissions:` explicite, principe du moindre privilège)
- [ ] Actions épinglées à une version (tag majeur ou SHA)
- [ ] Aucun secret écrit en clair, aucune fuite dans les logs
- [ ] Déclencheurs adaptés (`push`, `pull_request`, `schedule`, tags)
- [ ] Testé via `workflow_dispatch` ou sur une branche de test

## 🏷️ Badges, couverture et métadonnées

- [ ] `.github/badges/docs-coverage.json` mis à jour si le nombre de chapitres change
- [ ] `.github/badges/exercises-coverage.json` mis à jour si le nombre de fiches change
- [ ] Compteurs de la structure du dépôt mis à jour (fichiers, dossiers, workflows)
- [ ] Arborescence du README et `structure.md` synchronisées
- [ ] N/A

## 📖 Documentation associée

- [ ] `CHANGELOG.md` mis à jour (section « Non publié »)
- [ ] `ROADMAP.md` mis à jour (cases cochées, jalons)
- [ ] `README.md` mis à jour (navigation, structure, tableaux)
- [ ] `docs/README.md` ou `exercices/README.md` mis à jour (index)
- [ ] Glossaire mis à jour (nouveaux termes)

## 🔐 Sécurité et conformité

- [ ] Aucun secret, jeton, clé ou donnée personnelle dans le diff
- [ ] Aucune adresse IP ou domaine réel de tiers dans les exemples
- [ ] Exemples de configuration relus (pas de réglage dangereux par défaut)
- [ ] Contenu original ou sous licence compatible **GPL v3.0** (pas de copie sans autorisation)
- [ ] Respect du [code de conduite](.github/CODE_OF_CONDUCT.md)

## ⚠️ Compatibilité et risques

| Question | Réponse |
|---|---|
| 💥 Rupture de lien ou renommage ? | Oui / Non |
| 🔁 Retour arrière possible via `git revert` ? | Oui / Non |
| 🌐 Impact sur GitHub Pages ? | Oui / Non |
| 🏷️ Impact sur les badges ou la CI ? | Oui / Non |

**Risques identifiés et mitigation :**

<!-- ex. Le renommage de l'image casse le README : référence mise à jour dans le même commit. -->

## 📸 Captures ou aperçus

<!-- Avant / après pour un rendu, une sortie de commande ou un diagramme. -->

## ✅ Checklist finale de l'auteur

- [ ] La branche suit la convention (`docs/`, `feat/`, `fix/`, `ci/`, `refactor/`) et est à jour avec `main`
- [ ] Les commits respectent [Conventional Commits](https://www.conventionalcommits.org/fr/v1.0.0/)
- [ ] Le titre de la PR respecte le même format
- [ ] J'ai relu mon propre diff
- [ ] J'ai répondu à toutes les sections applicables (les autres sont marquées N/A)
- [ ] J'accepte que ma contribution soit publiée sous licence **GPL v3.0**

## 👀 Notes pour la revue

<!-- Points sur lesquels vous souhaitez un regard attentif, questions ouvertes, décisions à trancher. -->

---

<sub>🌐 **WebSupport** : comprendre Internet, une couche à la fois. Guide : [CONTRIBUTING.md](.github/CONTRIBUTING.md)</sub>
