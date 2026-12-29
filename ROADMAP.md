<div align="center">

# 🧭 Feuille de route

![Format](https://img.shields.io/badge/📐_Format-Roadmap_par_jalons-orange?style=for-the-badge)
![Version](https://img.shields.io/badge/🚀_Version_actuelle-v0.2.1-orange?style=for-the-badge)
![Prochaine](https://img.shields.io/badge/🎯_Prochaine_étape-v0.3.0-orange?style=flat-square)
![Mise à jour](https://img.shields.io/badge/📅_Mise_à_jour-2026--12--29-orange?style=flat-square)

**Vision : un guide complet, rigoureux et pratique pour comprendre Internet, une couche à la fois.**

</div>

Cette feuille de route est indicative et évolue avec la communauté. Les suggestions passent par une [issue](https://github.com/teremuhamblin/WebSupport/issues) ou une pull request (voir [CONTRIBUTING.md](.github/CONTRIBUTING.md)). L'historique détaillé se trouve dans [`CHANGELOG.md`](CHANGELOG.md).

<details>
<summary><b>📑 Sommaire</b></summary>

- [📊 Vue d'ensemble](#-vue-densemble)
- [✅ v0.1.0 Fondations](#-v010--fondations)
- [✅ v0.2.0 Exercices pratiques](#-v020--exercices-pratiques)
- [🎯 v0.3.0 Schémas et glossaire](#-v030--schémas-et-glossaire)
- [🔭 v1.0.0 Version de référence](#-v100--version-de-référence)
- [💡 Idées au-delà de v1.0](#-idées-au-delà-de-v10)
- [🤝 Participer](#-participer)

</details>

---

## 📊 Vue d'ensemble

| Version | Thème | Statut | Avancement |
|:---:|---|:---:|:---:|
| `v0.1.0` | 🌱 Fondations et 4 chapitres | ![ok](https://img.shields.io/badge/✅_Terminé-2da44e?style=flat-square) | 100 % |
| `v0.2.0` | 🧪 Exercices pratiques | ![ok](https://img.shields.io/badge/✅_Terminé-2da44e?style=flat-square) | 100 % |
| `v0.2.1` | 🛠️ Fiabilisation (CI, liens, gouvernance) | ![ok](https://img.shields.io/badge/✅_Terminé-2da44e?style=flat-square) | 100 % |
| `v0.3.0` | 🖼️ Schémas et glossaire | ![next](https://img.shields.io/badge/🎯_Prochaine_étape-orange?style=flat-square) | 0 % |
| `v1.0.0` | 🔭 Relecture, HTTPS/TLS, CDN, pare-feu, traduction | ![plan](https://img.shields.io/badge/🕒_Planifié-8b949e?style=flat-square) | 0 % |

```mermaid
timeline
    title 🧭 Jalons de WebSupport
    v0.1.0 : 📚 4 chapitres
           : 🖼️ Schéma DNS
           : 🤝 Guide de contribution
    v0.2.0 : 🧪 Fiches ping, dig, traceroute
           : 🤖 Scripts de diagnostic
           : 📜 Code de conduite
           : 🪝 pre-commit
    v0.3.0 : 📐 Schémas paquets, couches, NAT
           : 📖 Glossaire
           : 🧪 Exercices curl et nc
    v1.0.0 : 🔐 HTTPS et TLS
           : 🌍 CDN et pare-feu
           : 🇬🇧 Traduction anglaise

```

---

## ✅ v0.1.0 : Fondations

![Statut](https://img.shields.io/badge/Statut-Terminé-2da44e?style=for-the-badge)

- [x] 🔵 Chapitre 01 : Internet (TCP/IP, routage, TCP/UDP/QUIC)
- [x] 🟢 Chapitre 02 : Adresses IP (IPv4, IPv6, CIDR, DHCP, NAT)
- [x] 🟠 Chapitre 03 : DNS (hiérarchie, enregistrements, DNSSEC)
- [x] 🔴 Chapitre 04 : Serveurs (ports, HTTPS, proxys, CDN)
- [x] 🖼️ Illustration d'en-tête et schéma de résolution DNS
- [x] 📜 Licence GPL-3.0, guide de contribution, lint Markdown

---

## ✅ v0.2.0 : Exercices pratiques

![Statut](https://img.shields.io/badge/Statut-Terminé-2da44e?style=for-the-badge)
![Fiches](https://img.shields.io/badge/Fiches-3-orange?style=flat-square)
![Exercices](https://img.shields.io/badge/Exercices-22-orange?style=flat-square)

### 🧪 Contenu

- [x] 🏓 Fiche `ping` : 6 exercices (latence, TTL, MTU, IPv6)
- [x] 📒 Fiche `dig` : 9 exercices (types, résolveurs, cache, `+trace`, DNSSEC)
- [x] 🛰️ Fiche `traceroute` : 7 exercices (options, sondes, lecture des sauts)
- [x] 🤖 Scripts de diagnostic Bash en lecture seule
- [x] 🧪 Index et arbre de décision dans [`exercices/`](exercices/README.md)

### ⚙️ Gouvernance et outillage

- [x] 📜 Code de conduite
- [x] 🪝 Hooks pre-commit (lint, hygiène, actionlint)
- [x] 🔄 Workflows : lint, liens, docs, release
- [x] 🌐 Site GitHub Pages (Jekyll + SCSS)
- [x] 🤖 Dependabot et configuration lychee
- [x] 📖 README refondu avec badges dynamiques et espace développeurs

---

## 🎯 v0.3.0 : Schémas et glossaire

![Statut](https://img.shields.io/badge/Statut-Prochaine_étape-orange?style=for-the-badge)
![Priorité](https://img.shields.io/badge/Priorité-Haute-da3633?style=flat-square)

### 📐 Schémas

- [ ] 📦 Anatomie d'un paquet (en-têtes Ethernet, IP, TCP/UDP)
- [ ] 🧱 Couches TCP/IP et encapsulation
- [ ] 🔁 Fonctionnement du NAT (table de traduction)
- [ ] 🤝 Poignée de main TCP et négociation TLS
- [ ] 📒 Cycle de vie d'un enregistrement DNS (TTL, cache)

### 📖 Glossaire

- [ ] `docs/glossaire.md` : définitions courtes et liens vers les chapitres
- [ ] Sigles : AS, BGP, CIDR, DoH, DoT, MTU, NAT, PTR, RTT, TTL, TLS, WAF
- [ ] Lien depuis le README et l'index de `docs/`

### 🧪 Exercices complémentaires

- [ ] 🌐 Fiche `curl` : en-têtes, redirections, mesure des phases
- [ ] 🚪 Fiche `nc` : test de ports
- [ ] 🔢 Fiche IP : `ip addr`, `ip route`, découpage CIDR

### 📈 Indicateurs de réussite

| Indicateur | Cible |
|---|:---:|
| Schémas ajoutés | 5 |
| Termes du glossaire | 40 ou plus |
| Fiches d'exercices | 6 |
| Workflows lint et liens | 🟢 au vert |

---

## 🔭 v1.0.0 : Version de référence

![Statut](https://img.shields.io/badge/Statut-Planifié-8b949e?style=for-the-badge)

### 🔐 Contenu avancé

- [ ] HTTPS et TLS : certificats, chaîne de confiance, HSTS
- [ ] CDN : cache, points de présence, invalidation
- [ ] Pare-feu : filtrage, états, bonnes pratiques
- [ ] Disponibilité : redondance, répartition de charge, supervision

### 🧹 Qualité

- [ ] Relecture complète des 4 chapitres
- [ ] Sources et RFC citées pour chaque affirmation technique
- [ ] Accessibilité : textes alternatifs pour toutes les images
- [ ] Renommage de `Fonctionnement.Internet.jpg` en `fonctionnement-internet.jpg`

### 🌍 Internationalisation

- [ ] 🇬🇧 Traduction anglaise (`docs/en/`)
- [ ] Sélecteur de langue dans le README et le site

---

## 💡 Idées au-delà de v1.0

| Idée | Intérêt | Maturité |
|---|---|:---:|
| 🧰 Laboratoire Docker (client, résolveur, serveur) | Expérimenter sans risque | 💭 Idée |
| 🧮 Calculateur CIDR interactif sur le site | Apprentissage visuel | 💭 Idée |
| 🛡️ Chapitre sécurité réseau | Compléter la chaîne de confiance | 💭 Idée |
| 📡 Chapitre Wi-Fi et réseaux locaux | Couvrir les couches 1 et 2 | 💭 Idée |
| 🧪 Quiz d'auto-évaluation par chapitre | Valider les acquis | 💭 Idée |

---

## 🤝 Participer

Vous pouvez influencer la feuille de route :

1. 🐛 Ouvrez une issue pour proposer ou prioriser un sujet.
2. 🏷️ Repérez les tâches `good first issue` liées à la v0.3.0.
3. 🔀 Soumettez une pull request en suivant le [guide de contribution](.github/CONTRIBUTING.md).

[![Milestones](https://img.shields.io/github/milestones/open/teremuhamblin/WebSupport?style=for-the-badge&color=orange&label=Milestones%20ouverts)](https://github.com/teremuhamblin/WebSupport/milestones)
[![Issues](https://img.shields.io/github/issues/teremuhamblin/WebSupport?style=for-the-badge&color=orange&label=Issues%20ouvertes)](https://github.com/teremuhamblin/WebSupport/issues)

---

<div align="center">

🌐 **WebSupport** : comprendre Internet, une couche à la fois.

</div>
