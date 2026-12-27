<div align="center">

# 📝 Changelog

![Format](https://img.shields.io/badge/📐_Format-Keep_a_Changelog-orange?style=for-the-badge)
![SemVer](https://img.shields.io/badge/🏷️_Versionnage-SemVer_2.0.0-orange?style=for-the-badge)
![Dernière](https://img.shields.io/badge/🚀_Dernière_version-v0.2.0-orange?style=flat-square)
![Langue](https://img.shields.io/badge/🇫🇷_Langue-Français-orange?style=flat-square)

**Historique des changements notables de WebSupport.**

</div>

Ce fichier suit le format [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/) et le [versionnage sémantique](https://semver.org/lang/fr/).

| Symbole | Catégorie | Signification |
|:---:|---|---|
| ✨ | **Ajouté** | Nouvelles fonctionnalités ou contenus |
| 🔄 | **Modifié** | Changements dans l'existant |
| 🐛 | **Corrigé** | Corrections d'erreurs |
| 🗑️ | **Supprimé** | Éléments retirés |
| 🔐 | **Sécurité** | Correctifs liés à la sécurité |

<details>
<summary><b>📑 Sommaire des versions</b></summary>

- [🔜 Non publié](#-non-publié)
- [🚀 0.2.0](#-020---2026-12-27)
- [🌱 0.1.0](#-010---aaaa-mm-jj)

</details>

---

## 🔜 Non publié

### 🐛 À corriger (issue de synchronisation)

- 🔗 Remplacer les derniers `<votre-utilisateur>` du README (démarrage, espace développeurs, tableau de bord, pied de page) par `teremuhamblin`.
- 🗂️ Aligner la section « Structure du dépôt » du README sur `structure.md` (4 workflows, `pages/`, `dependabot.yml`, `lychee.toml`, `.markdownlint.json`, `.gitignore`, `exercices/`).
- 🖼️ Renommer `Fonctionnement.Internet.jpg` en `fonctionnement-internet.jpg` et mettre à jour les références.
- 🧹 Supprimer le double séparateur `---` avant « Espace développeurs ».
- 📅 Recaler les dates du diagramme de Gantt de la feuille de route.

---

## 🚀 [0.2.0] - 2026-12-27

![Type](https://img.shields.io/badge/Type-Stable-2da44e?style=flat-square)
![Thème](https://img.shields.io/badge/Thème-Exercices_pratiques-orange?style=flat-square)

Version centrée sur la **pratique** : trois fiches d'exercices, des scripts de diagnostic, une gouvernance communautaire et un README repensé.

### ✨ Ajouté

#### 🧪 Exercices pratiques (`exercices/`)

- 📋 `exercices/README.md` : index, parcours conseillé, arbre de décision Mermaid (dig → ping → traceroute), prérequis par système, règles d'or.
- 🏓 `exercices/01-ping.md` : 6 exercices (joignabilité, latence et gigue, nom ou IP, TTL, découverte de la MTU, IPv6), tableau de diagnostic et corrigés.
- 📒 `exercices/02-dig.md` : 9 exercices (réponse courte, lecture complète, types d'enregistrements, comparaison de résolveurs, cache et TTL, `+trace`, résolution inverse, `NXDOMAIN`, DNSSEC), tableau des statuts et corrigés.
- 🛰️ `exercices/03-traceroute.md` : 7 exercices (première trace, options, interprétation des `* * *`, sondes UDP/ICMP/TCP, comparaison de chemins, identification des acteurs avec `mtr`, repérage d'un ralentissement), méthode de diagnostic en 4 étapes et corrigés.
- 🤖 Scripts Bash en lecture seule (`set -euo pipefail`, validation des arguments) : `ping-diagnostic.sh`, `dig-diagnostic.sh`, `traceroute-diagnostic.sh`.

#### 🤝 Gouvernance et qualité

- 📜 `.github/CODE_OF_CONDUCT.md` : engagements, comportements encouragés et inacceptables, section d'éthique technique, procédure de signalement, échelle de sanctions à quatre niveaux.
- 🪝 `.pre-commit-config.yaml` : `markdownlint-cli2` avec correction automatique, hygiène des fichiers, validation YAML et JSON, détection de clés privées, blocage des fichiers volumineux, `actionlint` pour les workflows.
- 🔄 Workflows : `markdown-lint.yml`, `link-check.yml`, `docs.yml`, `release.yml`.
- 🌐 Site GitHub Pages (`.github/pages/` : `_config.yml`, `assets/css/style.scss`).
- 🤖 `dependabot.yml` et `lychee.toml`.

#### 📖 README

- 🏷️ En-tête avec badges dynamiques orange : licence, release, lint, liens, couverture documentaire, couverture des exercices, dernier commit, activité, issues, pull requests, contributeurs, taille, stars, forks, watchers.
- 📊 Tableau de bord du projet en pied de page, historique des stars et badges de clôture.
- 👩‍💻 Section « Espace développeurs » : domaines de contribution, environnement, outils, cycle de contribution, conventions de branches et de commits (Conventional Commits), standards des scripts, checklist de PR, processus de revue, sécurité et conduite, mur des contributeurs.
- 🗂️ Section « Structure du dépôt » détaillée (arborescence, rôle de chaque dossier, pipelines CI/CD, conventions de nommage).

### 🔄 Modifié

- 📐 Refonte complète du README en style ingénierie système : vue d'ensemble de l'architecture, correspondance des couches TCP/IP et OSI, flux de requête en 6 étapes, formulation de la latence (DNS + TCP + TLS + TTFB).
- 🟠 Badges orange sur chaque section, avec badges techniques par domaine (couches, protocoles, sécurité).
- 🔵 **Internet** : ajout des systèmes autonomes et de BGP, tableau comparatif TCP/UDP/QUIC.
- 🟢 **Adresses IP** : mention de la RFC 1918, aide-mémoire CIDR (`/8`, `/16`, `/24`, `/30`).
- 🟠 **DNS** : diagramme de hiérarchie de résolution, tableau des codes de diagnostic (`NXDOMAIN`, `SERVFAIL`, `TTL`).
- 🔴 **Serveurs** : architecture type de production (CDN/WAF, load balancer, serveurs web, base de données) et tableau des classes de codes HTTP.
- 🧪 **Laboratoire de commandes** : commande `curl -w` pour mesurer chaque phase d'une requête.
- 🧭 **Feuille de route** : badges de statut colorés et diagramme de Gantt.
- 🏷️ `exercises-coverage.json` : de « 0/4 » à « 3 fiches (ping, dig, traceroute) ».

### 📊 Diagrammes Mermaid ajoutés

- 🏗️ Architecture globale (client, nommage, transport, service)
- 🔄 Séquence d'une requête web
- 🌳 Hiérarchie de résolution DNS
- 🧬 Architecture de production
- 🧭 Gantt des jalons
- 🌿 Flux Git des contributions
- 🔁 Cycle de contribution
- 📦 Répartition des fichiers (secteurs)
- 🚦 Pipeline CI/CD
- 🚨 Arbre de diagnostic des exercices

### 🔐 Sécurité

- 🛡️ Exercices limités aux commandes de lecture et de diagnostic, avec cibles de documentation (`example.com`, `1.1.1.1`).
- 🔑 Détection de clés privées avant commit via pre-commit.
- 🔒 Procédure de signalement confidentiel des vulnérabilités et des comportements inacceptables.

---

## 🌱 [0.1.0] - 2026-12-25

![Type](https://img.shields.io/badge/Type-Fondations-orange?style=flat-square)

Première version : les fondations du guide.

### ✨ Ajouté

- 📚 Quatre chapitres dans `docs/` :
  - 🔵 `01-internet.md` : réseaux, paquets, TCP/IP, routage, TCP/UDP/QUIC
  - 🟢 `02-adresses-ip.md` : IPv4, IPv6, CIDR, DHCP, NAT
  - 🟠 `03-dns.md` : hiérarchie, enregistrements, cache et TTL, DNSSEC, dépannage
  - 🔴 `04-serveurs.md` : ports, HTTPS, reverse proxy, load balancer, CDN, codes HTTP
- 📋 `docs/README.md` : index des chapitres.
- 🖼️ Ressources visuelles dans `assets/` : `Fonctionnement.Internet.jpg`, `schema-dns-resolution.png`, `assets/README.md`.
- 📘 `README.md` initial, `LICENSE` (GNU GPL v3.0), `ROADMAP.md`, `CHANGELOG.md`.
- 🤝 `.github/CONTRIBUTING.md` : guide de contribution.
- 🧹 `.markdownlint.json` et `.gitignore`.
- 🏷️ Badges dynamiques de couverture : `docs-coverage.json` (4/4 chapitres) et `exercises-coverage.json`.

---

## 🔗 Liens de comparaison

[Non publié]: https://github.com/teremuhamblin/WebSupport/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/teremuhamblin/WebSupport/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/teremuhamblin/WebSupport/releases/tag/v0.1.0

---

<div align="center">

🌐 **WebSupport** : comprendre Internet, une couche à la fois.

</div>
