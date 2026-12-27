## 🗂️ Structure du dépôt &nbsp; ![tree](https://img.shields.io/badge/🗂️_STRUCTURE-orange?style=for-the-badge)

![Fichiers](https://img.shields.io/badge/📄_Fichiers-29-orange?style=flat-square)
![Dossiers](https://img.shields.io/badge/📁_Dossiers_principaux-3-orange?style=flat-square)
![CI](https://img.shields.io/badge/⚙️_Workflows-4-orange?style=flat-square)
![Chapitres](https://img.shields.io/badge/📚_Chapitres-4-orange?style=flat-square)
![Pages](https://img.shields.io/badge/🌐_GitHub_Pages-Jekyll%20+%20SCSS-orange?style=flat-square)

### 🌳 Arborescence complète

```text
WebSupport/
│
├── 📘 README.md                    # Vitrine du projet
├── 📜 LICENSE                      # GNU GPL v3.0
├── 📝 CHANGELOG.md                 # Historique des versions
├── 🧭 ROADMAP.md                   # Feuille de route
├── 🙈 .gitignore                   # Fichiers exclus de Git
├── 🧹 .markdownlint.json           # Règles de lint Markdown
│
├── 📚 docs/                        # 📖 Contenu pédagogique
│   ├── 📋 README.md                # Index des chapitres
│   ├── 🔵 01-internet.md
│   ├── 🟢 02-adresses-ip.md
│   ├── 🟠 03-dns.md
│   ├── 🔴 04-serveurs.md
│   └── 📌 .gitkeep
│
├── 🖼️ assets/                      # 🎨 Ressources visuelles
│   ├── 📋 README.md                # Inventaire des ressources
│   ├── 🌐 Fonctionnement.Internet.jpg
│   ├── 📊 schema-dns-resolution.png
│   └── 📌 .gitkeep
│
└── 🤝 .github/                     # ⚙️ Automatisation et gouvernance
    ├── 🤝 CONTRIBUTING.md          # Guide de contribution
    ├── 🤖 dependabot.yml           # Mises à jour automatiques
    ├── 🔗 lychee.toml              # Configuration du contrôle des liens
    │
    ├── 🏷️ badges/                  # Badges dynamiques (endpoint Shields.io)
    │   ├── 📈 docs-coverage.json
    │   └── 🧪 exercises-coverage.json
    │
    ├── 🌐 pages/                   # Site GitHub Pages
    │   ├── ⚙️ _config.yml          # Configuration Jekyll
    │   └── assets/css/
    │       ├── 🎨 style.scss       # Thème personnalisé
    │       └── 📌 .gitkeep
    │
    └── 🔄 workflows/               # Pipelines CI/CD
        ├── 📚 docs.yml             # Build et publication du site
        ├── 🔗 link-check.yml       # Contrôle des liens
        ├── 🧹 markdown-lint.yml    # Qualité Markdown
        ├── 🚀 release.yml          # Publication des versions
        └── 📌 .gitkeep
```

### 📊 Vue d'ensemble

| Zone | Dossier | Fichiers | Rôle principal |
|:---:|---|:---:|---|
| 🏠 Racine | `/` | 6 | Documentation projet, licence, règles de lint |
| 📚 Contenu | `docs/` | 6 | Les 4 chapitres et leur index |
| 🖼️ Médias | `assets/` | 4 | Schémas et illustrations |
| ⚙️ Automatisation | `.github/` | 13 | CI/CD, badges, site, gouvernance |

```mermaid
pie showData
    title 📦 Répartition des 29 fichiers
    "🏠 Racine" : 6
    "📚 docs" : 6
    "🖼️ assets" : 4
    "⚙️ .github" : 13
```

---

### 🏠 Fichiers à la racine

| Fichier | Rôle | Statut |
|---|---|:---:|
| 📘 [`README.md`](README.md) | Présentation, navigation et tableau de bord | ![ok](https://img.shields.io/badge/✅_Essentiel-orange?style=flat-square) |
| 📜 [`LICENSE`](LICENSE) | Licence GNU GPL v3.0 | ![ok](https://img.shields.io/badge/✅_Essentiel-orange?style=flat-square) |
| 📝 [`CHANGELOG.md`](CHANGELOG.md) | Historique des versions publiées | ![ok](https://img.shields.io/badge/📝_Suivi-orange?style=flat-square) |
| 🧭 [`ROADMAP.md`](ROADMAP.md) | Objectifs par version | ![ok](https://img.shields.io/badge/🧭_Suivi-orange?style=flat-square) |
| 🧹 `.markdownlint.json` | Règles appliquées par `markdownlint-cli2` | ![cfg](https://img.shields.io/badge/⚙️_Config-orange?style=flat-square) |
| 🙈 `.gitignore` | Exclusion des fichiers temporaires et locaux | ![cfg](https://img.shields.io/badge/⚙️_Config-orange?style=flat-square) |

---

### 📚 Contenu pédagogique : `docs/`

| Fichier | Thème | Couches | Lien |
|---|---|:---:|:---:|
| 📋 `README.md` | Index et parcours de lecture | n/a | [Ouvrir](docs/README.md) |
| 🔵 `01-internet.md` | Réseaux, paquets, TCP/IP, routage | L1 → L4 | [Ouvrir](docs/01-internet.md) |
| 🟢 `02-adresses-ip.md` | IPv4, IPv6, CIDR, DHCP, NAT | L3 | [Ouvrir](docs/02-adresses-ip.md) |
| 🟠 `03-dns.md` | Hiérarchie, enregistrements, DNSSEC | L7 | [Ouvrir](docs/03-dns.md) |
| 🔴 `04-serveurs.md` | Ports, HTTPS, proxys, CDN | L4 → L7 | [Ouvrir](docs/04-serveurs.md) |

> 📌 Les fichiers `.gitkeep` conservent dans Git les dossiers vides ou en construction. Ils peuvent être supprimés dès qu'un dossier contient d'autres fichiers.

---

### 🖼️ Ressources visuelles : `assets/`

| Fichier | Type | Usage |
|---|:---:|---|
| 🌐 `Fonctionnement.Internet.jpg` | JPEG | Illustration d'en-tête du README |
| 📊 `schema-dns-resolution.png` | PNG | Schéma de résolution DNS et requête web |
| 📋 `README.md` | Markdown | Inventaire, sources et licences des visuels |

---

### ⚙️ Automatisation et gouvernance : `.github/`

#### 🔄 Pipelines CI/CD : `workflows/`

| Workflow | Déclencheurs | Fonction | Badge associé |
|---|---|---|:---:|
| 🧹 `markdown-lint.yml` | `push`, `pull_request` | Vérifie le style des fichiers `.md` | Lint |
| 🔗 `link-check.yml` | `push`, `pull_request`, planifié | Détecte les liens morts avec lychee | Liens |
| 📚 `docs.yml` | `push` sur `main` | Construit et publie le site GitHub Pages | Docs |
| 🚀 `release.yml` | Tag de version | Publie la release et ses notes | Release |

```mermaid
flowchart LR
    P["📤 Push / PR"] --> L["🧹 markdown-lint"]
    P --> K["🔗 link-check"]
    L --> G{"✅ Contrôles OK ?"}
    K --> G
    G -->|Oui| M["🔀 Merge sur main"]
    M --> D["📚 docs.yml → 🌐 Pages"]
    M --> T["🏷️ Tag vX.Y.Z"]
    T --> R["🚀 release.yml → 📦 Release"]
    G -->|Non| X["❌ Correction requise"]
    style G fill:#f0883e22,stroke:#f0883e
    style D fill:#f0883e22,stroke:#f0883e
    style R fill:#f0883e22,stroke:#f0883e
```

#### 🏷️ Badges dynamiques : `badges/`

| Fichier | Mesure | Consommé par |
|---|---|---|
| 📈 `docs-coverage.json` | Chapitres rédigés (ex. 4/4) | Badge `Docs coverage` du README |
| 🧪 `exercises-coverage.json` | Exercices pratiques réalisés | Badge `Exercices` du README |

Ces fichiers suivent le schéma `schemaVersion: 1` de l'[endpoint Shields.io](https://shields.io/badges/endpoint-badge).

#### 🌐 Site GitHub Pages : `pages/`

| Fichier | Rôle |
|---|---|
| ⚙️ `_config.yml` | Configuration Jekyll (titre, thème, plugins) |
| 🎨 `assets/css/style.scss` | Surcharge du thème (couleurs, typographie) |

#### 🛠️ Fichiers de configuration et gouvernance

| Fichier | Rôle |
|---|---|
| 🤝 [`CONTRIBUTING.md`](.github/CONTRIBUTING.md) | Règles de contribution, workflow Git et checklist de PR |
| 🤖 `dependabot.yml` | Met à jour automatiquement les actions GitHub utilisées par les workflows |
| 🔗 `lychee.toml` | Exclusions, délais d'attente et en-têtes pour le contrôle des liens |

---

### 🧩 Conventions de nommage

| Élément | Convention | Exemple |
|---|---|---|
| 📚 Chapitres | `NN-sujet.md` (numéro à 2 chiffres, minuscules, tirets) | `03-dns.md` |
| 🖼️ Images | Nom descriptif, extension en minuscules recommandée | `schema-dns-resolution.png` |
| 🔄 Workflows | `action-cible.yml` en kebab-case | `link-check.yml` |
| 🌿 Branches | `type/description` | `docs/ajout-glossaire` |
| 🏷️ Versions | SemVer préfixé par `v` | `v0.2.0` |

> 💡 **Piste d'amélioration :** `Fonctionnement.Internet.jpg` contient une majuscule et un point intermédiaire. Un renommage en `fonctionnement-internet.jpg` éviterait des problèmes de sensibilité à la casse entre systèmes. Pensez alors à mettre à jour la balise `<img>` du README.
