###### README.md >> markdown
[![🚀 Release](https://github.com/teremuhamblin/WEBSupport/actions/workflows/release.yml/badge.svg)](https://github.com/teremuhamblin/WEBSupport/actions/workflows/release.yml)

<div align="center">

# 🌐 WebSupport

### 🔵 Internet &nbsp;•&nbsp; 🟢 Adresses IP &nbsp;•&nbsp; 🟠 DNS &nbsp;•&nbsp; 🔴 Serveurs

**Le guide libre, rigoureux et pédagogique pour comprendre la chaîne complète d'une requête web : de la saisie d'un nom de domaine au rendu de la page.**

<br>

<!-- 🟠 Identité du projet -->
[![Licence](https://img.shields.io/github/license/teremuhamblin/WebSupport?style=for-the-badge&logo=gnu&logoColor=white&color=orange&label=Licence)](LICENSE)
[![Release](https://img.shields.io/github/v/release/teremuhamblin/WebSupport?style=for-the-badge&logo=github&logoColor=white&color=orange&label=Release&include_prereleases)](https://github.com/teremuhamblin/WebSupport/releases)
![Langue](https://img.shields.io/badge/🇫🇷_Langue-Français-orange?style=for-the-badge)
[![PRs bienvenues](https://img.shields.io/badge/🤝_PRs-bienvenues-orange?style=for-the-badge)](.github/CONTRIBUTING.md)

---

<!-- 🟠 Intégration continue et couverture -->
[![Markdown Lint](https://img.shields.io/github/actions/workflow/status/teremuhamblin/WebSupport/markdown-lint.yml?branch=main&style=for-the-badge&logo=githubactions&logoColor=white&label=Lint&color=orange)](https://github.com/teremuhamblin/WebSupport/actions/workflows/markdown-lint.yml)
[![Liens](https://img.shields.io/github/actions/workflow/status/teremuhamblin/WebSupport/link-check.yml?branch=main&style=for-the-badge&logo=githubactions&logoColor=white&label=Liens&color=orange)](https://github.com/teremuhamblin/WebSupport/actions/workflows/link-check.yml)
[![Docs coverage](https://img.shields.io/endpoint?style=for-the-badge&url=https%3A%2F%2Fraw.githubusercontent.com%2Fteremuhamblin%2FWebSupport%2Fmain%2F.github%2Fbadges%2Fdocs-coverage.json)](ROADMAP.md)
[![Exercices](https://img.shields.io/endpoint?style=for-the-badge&url=https%3A%2F%2Fraw.githubusercontent.com%2Fteremuhamblin%2FWebSupport%2Fmain%2F.github%2Fbadges%2Fexercises-coverage.json)](ROADMAP.md)

---

<!-- 🟠 Activité du dépôt -->
![Dernier commit](https://img.shields.io/github/last-commit/teremuhamblin/WebSupport?style=flat-square&logo=git&logoColor=white&color=orange&label=Dernier%20commit)
![Activité](https://img.shields.io/github/commit-activity/m/teremuhamblin/WebSupport?style=flat-square&logo=github&logoColor=white&color=orange&label=Commits%2Fmois)
![PR ouvertes](https://img.shields.io/github/issues-pr/teremuhamblin/WebSupport?style=flat-square&logo=github&logoColor=white&color=orange&label=Pull%20requests)
![Contributeurs](https://img.shields.io/github/contributors/teremuhamblin/WebSupport?style=flat-square&logo=github&logoColor=white&color=orange&label=Contributeurs)
![Taille](https://img.shields.io/github/repo-size/teremuhamblin/WebSupport?style=flat-square&logo=files&logoColor=white&color=orange&label=Taille)

---

<!-- 🟠 Communauté -->
[![Stars](https://img.shields.io/github/stars/teremuhamblin/WebSupport?style=flat-square&logo=github&logoColor=white&color=orange&label=Stars)](https://github.com/teremuhamblin/WebSupport/stargazers)
[![Forks](https://img.shields.io/github/forks/teremuhamblin/WebSupport?style=flat-square&logo=github&logoColor=white&color=orange&label=Forks)](https://github.com/teremuhamblin/WebSupport/network/members)
[![Watchers](https://img.shields.io/github/watchers/teremuhamblin/WebSupport?style=flat-square&logo=github&logoColor=white&color=orange&label=Watchers)](https://github.com/teremuhamblin/WebSupport/watchers)

---

<!-- 🟠 Domaines -->
![Internet](https://img.shields.io/badge/%F0%9F%8C%90_Internet-1f6feb?style=flat-square)
![IP](https://img.shields.io/badge/%F0%9F%93%8D_Adresses_IP-2da44e?style=flat-square)
![DNS](https://img.shields.io/badge/%F0%9F%93%92_DNS-f0883e?style=flat-square)
![Serveurs](https://img.shields.io/badge/%F0%9F%96%A5%EF%B8%8F_Serveurs-da3633?style=flat-square)

</div>

---

<p align="center">
  <img src="assets/Fonctionnement.Internet.jpg" alt="Fonctionnement d'Internet" width="300">
</p>

---

## 🧭 Navigation rapide &nbsp; ![nav](https://img.shields.io/badge/🧭_NAVIGATION-orange?style=flat-square)

<div align="center">

| | | | |
|:---:|:---:|:---:|:---:|
| [🌐 **Internet**](docs/01-internet.md) | [📍 **Adresses IP**](docs/02-adresses-ip.md) | [📒 **DNS**](docs/03-dns.md) | [🖥️ **Serveurs**](docs/04-serveurs.md) |
| Réseaux, paquets, TCP/IP | IPv4, IPv6, CIDR, NAT | Noms, enregistrements, sécurité | Web, ports, HTTPS, CDN |
| ![L1-L4](https://img.shields.io/badge/Couches-L1→L4-1f6feb?style=flat-square) | ![L3](https://img.shields.io/badge/Couche-L3-2da44e?style=flat-square) | ![L7](https://img.shields.io/badge/Couche-L7-f0883e?style=flat-square) | ![L4-L7](https://img.shields.io/badge/Couches-L4→L7-da3633?style=flat-square) |

</div>

<details>
<summary><b>📑 Sommaire détaillé (cliquer pour ouvrir)</b></summary>

- [📖 À propos](#-à-propos)
- [🏗️ Vue d'ensemble de l'architecture](#️-vue-densemble-de-larchitecture)
- [🗺️ Le parcours d'une requête](#️-le-parcours-dune-requête)
- [🔵 Internet](#-internet--le-réseau-des-réseaux)
- [🟢 Adresses IP](#-adresses-ip--lidentité-des-machines)
- [🟠 DNS](#-dns--lannuaire-dinternet)
- [🔴 Serveurs](#️-serveurs--ceux-qui-répondent)
- [🧪 Laboratoire de commandes](#-laboratoire-de-commandes)
- [🚀 Démarrer](#-démarrer)
- [🗂️ Structure du dépôt](#️-structure-du-dépôt)
- [🧭 Feuille de route](#-feuille-de-route)|
- 🧪 [`exercices/`](exercices/README.md) | Exercices pratiques : ping, dig, traceroute |
- [🤝 Contribuer](#-contribuer)
- [👩‍💻 Espace développeurs](#-espace-développeurs)
- [📊 Tableau de bord du projet](#-tableau-de-bord-du-projet)
- [📄 Licence](#-licence)

</details>

---

## 📖 À propos &nbsp; ![about](https://img.shields.io/badge/📖_PRÉSENTATION-orange?style=flat-square)

**WebSupport** est un guide libre, en français, qui décortique ce qui se passe entre la saisie d'une adresse dans un navigateur et l'affichage de la page. Il suit une approche d'**ingénierie système** : chaque brique (réseau, adressage, nommage, service) est présentée avec son rôle, ses interfaces, ses protocoles et ses modes de défaillance.

### 🎯 Public cible

| Profil | Objectif | Bénéfice |
|---|---|---|
| 🎓 **Étudiants et autodidactes** | Découvrir le réseau | Modèle mental clair et progressif |
| 👩‍💻 **Développeurs et admins débutants** | Déployer leurs premiers services | Bases solides avant la mise en production |
| 🔎 **Curieux** | Comprendre sans jargon inutile | Vulgarisation rigoureuse |

### ✨ Ce que contient chaque chapitre

- 📐 **Schémas** d'architecture et diagrammes de séquence
- 📊 **Tableaux de référence** (protocoles, ports, enregistrements)
- 🧩 **Exemples concrets** et cas réels
- 🧪 **Commandes à tester** (section « À tester »)
- 🛠️ **Méthodes de diagnostic** par symptôme

---

## 🏗️ Vue d'ensemble de l'architecture &nbsp; ![arch](https://img.shields.io/badge/🏗️_ARCHITECTURE-orange?style=flat-square)

```mermaid
flowchart LR
    subgraph CLIENT["💻 Client"]
        B["🌐 Navigateur"]
        OS["⚙️ Pile réseau OS"]
    end
    subgraph NOMMAGE["🟠 Nommage"]
        R["🔁 Résolveur récursif"]
        D["📒 DNS autoritaire"]
    end
    subgraph TRANSPORT["🔵 Transport"]
        NET["🌐 Internet<br/>FAI • IXP • BGP"]
    end
    subgraph SERVICE["🔴 Service"]
        EDGE["🛡️ CDN / WAF / LB"]
        APP["🖥️ Serveur web"]
    end
    B --> OS --> R --> D
    OS ==> NET ==> EDGE ==> APP
    style NOMMAGE fill:#f0883e22,stroke:#f0883e
    style TRANSPORT fill:#1f6feb22,stroke:#1f6feb
    style SERVICE fill:#da363322,stroke:#da3633
```

### 🧱 Correspondance des couches

| Couche (modèle TCP/IP) | OSI | Protocoles clés | Chapitre |
|:---:|:---:|---|:---:|
| 🟣 Application | 5-7 | HTTP/1.1, HTTP/2, HTTP/3, DNS, TLS, SSH, SMTP | [03](docs/03-dns.md) • [04](docs/04-serveurs.md) |
| 🟠 Transport | 4 | TCP, UDP, QUIC | [01](docs/01-internet.md) |
| 🟢 Internet (réseau) | 3 | IPv4, IPv6, ICMP | [02](docs/02-adresses-ip.md) |
| 🔵 Accès réseau | 1-2 | Ethernet, Wi-Fi, ARP | [01](docs/01-internet.md) |

---

## 🗺️ Le parcours d'une requête &nbsp; ![flow](https://img.shields.io/badge/🗺️_FLUX_DE_REQUÊTE-orange?style=flat-square)

![Schéma de résolution DNS et requête web](assets/schema-dns-resolution.png)

| Étape | Action | Protocole | Acteur |
|:---:|---|:---:|---|
| 1️⃣ | ⌨️ Saisie de `exemple.fr` | n/a | Navigateur |
| 2️⃣ | 📒 Résolution du nom en adresse IP | DNS (UDP/TCP 53, DoT, DoH) | Résolveur |
| 3️⃣ | 🤝 Établissement de la connexion | TCP (SYN, SYN-ACK, ACK) ou QUIC | OS |
| 4️⃣ | 🔐 Négociation du chiffrement | TLS 1.3 | Client et serveur |
| 5️⃣ | 📨 Requête et réponse | HTTP/1.1, 2 ou 3 | Serveur web |
| 6️⃣ | 🖼️ Rendu de la page | HTML, CSS, JS | Navigateur |

### 🔄 Diagramme de séquence

```mermaid
sequenceDiagram
    autonumber
    participant N as 🌐 Navigateur
    participant R as 🔁 Résolveur DNS
    participant A as 📒 DNS autoritaire
    participant S as 🖥️ Serveur web
    N->>R: exemple.fr ?
    R->>A: Quelle IP pour exemple.fr ?
    A-->>R: 203.0.113.10
    R-->>N: 203.0.113.10
    N->>S: Connexion TCP + TLS (port 443)
    N->>S: GET / (HTTP)
    S-->>N: 200 OK + page HTML
```

> ⏱️ **Latence totale ≈ DNS + TCP + TLS + TTFB + rendu.** Chaque étape ajoute un aller-retour (RTT) que le chapitre correspondant apprend à mesurer et à réduire.

---

## 🔵 Internet : le réseau des réseaux &nbsp; ![internet](https://img.shields.io/badge/🔵_INTERNET-orange?style=for-the-badge)

![Couches](https://img.shields.io/badge/Couches-L1→L4-orange?style=flat-square)
![Protocoles](https://img.shields.io/badge/Protocoles-TCP%2FIP%20•%20UDP%20•%20QUIC-orange?style=flat-square)
![Routage](https://img.shields.io/badge/Routage-BGP-orange?style=flat-square)

> 📄 **Chapitre complet : [`docs/01-internet.md`](docs/01-internet.md)**

Internet relie des milliers de réseaux indépendants (systèmes autonomes : FAI, entreprises, universités, hébergeurs) grâce à un langage commun : la suite de protocoles **TCP/IP**.

| Notion | En une phrase | Exemple concret |
|---|---|---|
| 📦 Paquet | Petit morceau de données qui voyage seul | Un e-mail découpé en centaines de paquets |
| 🧱 Couches TCP/IP | Application, transport, réseau, liaison | HTTP au-dessus de TCP, au-dessus d'IP |
| 🔀 Routage | Choix du chemin à chaque saut | `traceroute` montre les routeurs traversés |
| 🏛️ Système autonome | Réseau sous une politique de routage unique | Échange de routes entre AS via BGP |
| ⚡ TCP / UDP / QUIC | Fiable, rapide, moderne | Web en TCP, appel vidéo en UDP, HTTP/3 sur QUIC |

### ⚖️ TCP, UDP et QUIC

| Protocole | Fiabilité | Latence | Usage typique |
|---|:---:|:---:|---|
| 🔒 **TCP** | ✅ Ordre et retransmission | Moyenne | Web, mail, SSH |
| 🚀 **UDP** | ❌ Aucune garantie | Faible | DNS, VoIP, jeux |
| ⚡ **QUIC** | ✅ Intégrée, sur UDP | Faible | HTTP/3 |

> 💡 **À retenir :** Internet n'est pas le Web. Le Web (HTTP) n'est qu'un service parmi d'autres, avec le mail, le SSH ou le streaming.

---

## 🟢 Adresses IP : l'identité des machines &nbsp; ![ip](https://img.shields.io/badge/🟢_ADRESSES_IP-orange?style=for-the-badge)

![IPv4](https://img.shields.io/badge/IPv4-32_bits-orange?style=flat-square)
![IPv6](https://img.shields.io/badge/IPv6-128_bits-orange?style=flat-square)
![CIDR](https://img.shields.io/badge/CIDR-Sous--réseaux-orange?style=flat-square)
![NAT](https://img.shields.io/badge/NAT-Traduction-orange?style=flat-square)

> 📄 **Chapitre complet : [`docs/02-adresses-ip.md`](docs/02-adresses-ip.md)**

Une adresse IP identifie une interface réseau, comme une adresse postale pour les machines.

| Notion | Détail | Exemple |
|---|---|---|
| 🔢 IPv4 | 32 bits, notation décimale pointée | `203.0.113.10` |
| 🔣 IPv6 | 128 bits, notation hexadécimale | `2001:db8::10` |
| 🏠 Adresses privées | Réservées aux réseaux locaux (RFC 1918) | `192.168.1.0/24`, `10.0.0.0/8` |
| ✂️ CIDR | Découpe des réseaux par préfixe | `/24` = 254 hôtes utilisables |
| 🤖 DHCP | Attribution automatique des adresses | Votre box donne `192.168.1.23` |
| 🔁 NAT | Une IP publique partagée par plusieurs appareils | Toute la maison sort avec une seule IP |

### 🧮 Aide-mémoire CIDR

| Préfixe | Masque | Hôtes utilisables |
|:---:|:---:|:---:|
| `/8` | `255.0.0.0` | 16 777 214 |
| `/16` | `255.255.0.0` | 65 534 |
| `/24` | `255.255.255.0` | 254 |
| `/30` | `255.255.255.252` | 2 |

> 🧪 **Cas pratique :** `ip addr` affiche votre IP locale, `curl ifconfig.me` votre IP publique. Elles sont presque toujours différentes à cause du NAT.

---

## 🟠 DNS : l'annuaire d'Internet &nbsp; ![dns](https://img.shields.io/badge/🟠_DNS-orange?style=for-the-badge)

![Hiérarchie](https://img.shields.io/badge/Hiérarchie-Racine→TLD→Zone-orange?style=flat-square)
![Cache](https://img.shields.io/badge/Cache-TTL-orange?style=flat-square)
![Sécurité](https://img.shields.io/badge/Sécurité-DNSSEC%20•%20DoT%20•%20DoH-orange?style=flat-square)

> 📄 **Chapitre complet : [`docs/03-dns.md`](docs/03-dns.md)**

Le **Domain Name System** traduit un nom lisible en adresse IP. C'est ce qui permet de retenir `exemple.fr` plutôt qu'une suite de chiffres.

### 🌳 Hiérarchie de résolution

```mermaid
flowchart TD
    C["💻 Client"] --> R["🔁 Résolveur récursif<br/>(cache + TTL)"]
    R --> ROOT["🌍 Racine ."]
    ROOT --> TLD["🏷️ TLD .fr"]
    TLD --> AUTH["📒 Autoritaire exemple.fr"]
    AUTH --> ANS["✅ 203.0.113.10"]
    style R fill:#f0883e22,stroke:#f0883e
    style AUTH fill:#f0883e22,stroke:#f0883e
```

### 📋 Enregistrements essentiels

| Enregistrement | Rôle | Exemple |
|---|---|---|
| `A` / `AAAA` | Nom vers IPv4 / IPv6 | `exemple.fr A 203.0.113.10` |
| `CNAME` | Alias vers un autre nom | `www CNAME exemple.fr.` |
| `MX` | Serveurs de messagerie | `exemple.fr MX 10 mail.exemple.fr.` |
| `TXT` | SPF, DKIM, vérification de domaine | `"v=spf1 -all"` |
| `NS` | Serveurs de noms de la zone | `ns1.hebergeur.net.` |

### 🚨 Codes de diagnostic

| Code | Signification | Piste |
|---|---|---|
| ❌ `NXDOMAIN` | Le nom n'existe pas | Vérifier la zone et l'orthographe |
| ⚠️ `SERVFAIL` | Échec côté serveur ou DNSSEC | Contrôler les serveurs autoritaires et la chaîne DNSSEC |
| 🕒 `TTL` | Durée de vie en cache | Attendre l'expiration après une modification |

**Au programme du chapitre :** hiérarchie des noms, résolution pas à pas, cache et TTL, résolution inverse, DoT/DoH, DNSSEC et méthode de dépannage.

---

## 🔴 Serveurs : ceux qui répondent &nbsp; ![srv](https://img.shields.io/badge/🔴_SERVEURS-orange?style=for-the-badge)

![HTTPS](https://img.shields.io/badge/HTTPS-TLS_1.3-orange?style=flat-square)
![Proxy](https://img.shields.io/badge/Edge-Proxy%20•%20LB%20•%20CDN%20•%20WAF-orange?style=flat-square)
![Disponibilité](https://img.shields.io/badge/Fiabilité-HA%20•%20Redondance-orange?style=flat-square)

> 📄 **Chapitre complet : [`docs/04-serveurs.md`](docs/04-serveurs.md)**

Un serveur écoute sur une **adresse IP** et un **port**, reçoit des requêtes de clients et renvoie des réponses.

| Notion | Exemples |
|---|---|
| 🚪 Ports courants | `80` HTTP, `443` HTTPS, `22` SSH, `53` DNS |
| 🧰 Logiciels | Nginx, Apache, PostgreSQL, Postfix |
| ☁️ Hébergement | Mutualisé, VPS, dédié, cloud, auto-hébergement |
| 🛡️ Intermédiaires | Reverse proxy, load balancer, CDN, WAF |
| 🔐 Sécurité | HTTPS/TLS, clés SSH, pare-feu, mises à jour |

### 🧬 Architecture type en production

```mermaid
flowchart LR
    U["👤 Utilisateur"] --> CDN["🌍 CDN / WAF"]
    CDN --> LB["⚖️ Load balancer"]
    LB --> W1["🖥️ Web 1"]
    LB --> W2["🖥️ Web 2"]
    W1 --> DB[("🗄️ Base de données")]
    W2 --> DB
    style CDN fill:#da363322,stroke:#da3633
    style LB fill:#da363322,stroke:#da3633
```

### 📡 Codes HTTP

| Classe | Sens | Exemples |
|:---:|---|---|
| ✅ `2xx` | Succès | `200 OK` |
| ↪️ `3xx` | Redirection | `301 Moved Permanently` |
| 🙅 `4xx` | Erreur client | `404 Not Found` |
| 💥 `5xx` | Erreur serveur | `500 Internal Server Error` |

**Au programme du chapitre :** architecture client-serveur, déroulé d'une requête HTTPS, certificats et bonnes pratiques de disponibilité.

---

## 🧪 Laboratoire de commandes &nbsp; ![lab](https://img.shields.io/badge/🧪_LABORATOIRE-orange?style=for-the-badge)

Chaque chapitre se termine par une section « À tester ». Voici un aperçu par thème :

| Thème | Commande | Ce qu'elle montre | Chapitre |
|---|---|---|:---:|
| 🔵 Internet | `ping -c 4 1.1.1.1` | Joignabilité et latence | [01](docs/01-internet.md) |
| 🔵 Internet | `traceroute exemple.fr` | Routeurs traversés | [01](docs/01-internet.md) |
| 🟢 IP | `ip addr` / `ipconfig` | Vos adresses locales | [02](docs/02-adresses-ip.md) |
| 🟢 IP | `curl ifconfig.me` | Votre IP publique | [02](docs/02-adresses-ip.md) |
| 🟠 DNS | `dig exemple.fr A` | Adresse IPv4 d'un nom | [03](docs/03-dns.md) |
| 🟠 DNS | `dig +trace exemple.fr` | Racine, TLD, serveur autoritaire | [03](docs/03-dns.md) |
| 🔴 Serveurs | `curl -I https://exemple.fr` | En-têtes et code HTTP | [04](docs/04-serveurs.md) |
| 🔴 Serveurs | `nc -zv exemple.fr 443` | Port ouvert ou non | [04](docs/04-serveurs.md) |

### ⏱️ Mesurer chaque phase d'une requête

```bash
curl -o /dev/null -s -w \
"DNS: %{time_namelookup}s\nTCP: %{time_connect}s\nTLS: %{time_appconnect}s\nTTFB: %{time_starttransfer}s\nTotal: %{time_total}s\n" \
https://exemple.fr
```

---

## 🚀 Démarrer &nbsp; ![start](https://img.shields.io/badge/🚀_DÉMARRAGE-orange?style=for-the-badge)

```bash
git clone https://github.com/<votre-utilisateur>/WebSupport.git
cd WebSupport
```

| Prérequis | Détail |
|---|---|
| 📦 Installation | Aucune : fichiers Markdown lisibles sur GitHub ou dans n'importe quel éditeur |
| 🧰 Outils pour les exercices | Terminal avec `ping`, `traceroute`, `dig`, `curl` |

> 🧭 **Parcours conseillé :** 🔵 Internet → 🟢 IP → 🟠 DNS → 🔴 Serveurs

---

## 🗂️ Structure du dépôt &nbsp; ![tree](https://img.shields.io/badge/🗂️_STRUCTURE-orange?style=for-the-badge)

```text
WebSupport/
├── 📘 README.md
├── 📜 LICENSE
├── 📝 CHANGELOG.md
├── 🧭 ROADMAP.md
├── 📚 docs/        # 4 chapitres du guide
├── 🖼️ assets/      # Schémas et images
└── 🤝 .github/     # Contribution, workflows, badges
    ├── workflows/  # markdown-lint.yml, link-check.yml
    └── badges/     # docs-coverage.json, exercises-coverage.json
```

| Élément | Rôle |
|---|---|
| 📘 [`README.md`](README.md) | Présentation du projet |
| 📜 [`LICENSE`](LICENSE) | Licence GPL-3.0 |
| 📝 [`CHANGELOG.md`](CHANGELOG.md) | Historique des versions |
| 🧭 [`ROADMAP.md`](ROADMAP.md) | Feuille de route |
| 📚 [`docs/`](docs/README.md) | Les 4 chapitres du guide |
| 🖼️ [`assets/`](assets/README.md) | Schémas et images |
| 🤝 [`.github/`](.github/CONTRIBUTING.md) | Guide de contribution, CI et badges |

---

## 🧭 Feuille de route &nbsp; ![roadmap](https://img.shields.io/badge/🧭_ROADMAP-orange?style=for-the-badge)

| Version | Objectif | Statut |
|:---:|---|:---:|
| `v0.1` | Fondations et 4 chapitres rédigés | ![ok](https://img.shields.io/badge/✅_Terminé-2da44e?style=flat-square) |
| `v0.2` | Exercices pratiques (`ping`, `dig`, `traceroute`) | ![wip](https://img.shields.io/badge/🔄_À_venir-orange?style=flat-square) |
| `v0.3` | Schémas supplémentaires (paquets, couches TCP/IP, NAT) et glossaire | ![plan](https://img.shields.io/badge/🕒_Planifié-8b949e?style=flat-square) |
| `v1.0` | Relecture, HTTPS/TLS, CDN, pare-feu, traduction anglaise | ![plan](https://img.shields.io/badge/🕒_Planifié-8b949e?style=flat-square) |

```mermaid
gantt
    title 🧭 Jalons du projet
    dateFormat  YYYY-MM-DD
    axisFormat  %b
    section Livraisons
    v0.1 Fondations          :done,   v01, 2026-01-01, 30d
    v0.2 Exercices pratiques :active, v02, after v01, 45d
    v0.3 Schémas et glossaire:        v03, after v02, 45d
    v1.0 Relecture et EN     :        v10, after v03, 60d
```

Détails dans [`ROADMAP.md`](ROADMAP.md). Historique des changements dans [`CHANGELOG.md`](CHANGELOG.md).

---

## 🤝 Contribuer &nbsp; ![contrib](https://img.shields.io/badge/🤝_CONTRIBUTION-orange?style=for-the-badge)

Les contributions sont les bienvenues : corrections, clarifications, nouveaux schémas, exercices.

```mermaid
gitGraph
    commit id: "main"
    branch docs/ma-modification
    commit id: "✍️ changements"
    commit id: "✅ relecture"
    checkout main
    merge docs/ma-modification id: "🔀 Pull Request"
```

1. 🍴 Forkez le dépôt.
2. 🌿 Créez une branche : `git checkout -b docs/ma-modification`.
3. ✍️ Faites vos changements avec des commits clairs.
4. 🔀 Ouvrez une Pull Request.

Toutes les règles sont dans le [guide de contribution](.github/CONTRIBUTING.md).

---

---

## 👩‍💻 Espace développeurs &nbsp; ![dev](https://img.shields.io/badge/👩‍💻_ESPACE_DÉVELOPPEURS-orange?style=for-the-badge)

![Workflow](https://img.shields.io/badge/Workflow-Fork%20→%20PR-orange?style=flat-square)
![Commits](https://img.shields.io/badge/Commits-Conventional_Commits-orange?style=flat-square)
![Qualité](https://img.shields.io/badge/Qualité-markdownlint%20•%20lychee-orange?style=flat-square)
![Scripts](https://img.shields.io/badge/Scripts-Bash%20•%20Python-orange?style=flat-square)

Cette section s'adresse aux personnes qui souhaitent contribuer techniquement : outillage, automatisation, scripts d'exercices et diagrammes.

### 🎯 Domaines de contribution

| Domaine | Exemples de tâches | Labels GitHub |
|---|---|---|
| 📝 **Contenu technique** | Corriger une inexactitude, ajouter une RFC de référence | `docs` `content` |
| 🧪 **Exercices** | Scripts de diagnostic (`ping`, `dig`, `curl`), scénarios de panne | `exercise` `good first issue` |
| 📊 **Diagrammes** | Schémas Mermaid, illustrations des couches TCP/IP et du NAT | `diagram` |
| ⚙️ **Automatisation** | Workflows GitHub Actions, calcul des badges de couverture | `ci` `automation` |
| 🌍 **Traduction** | Version anglaise prévue en v1.0 | `i18n` |

### 🛠️ Environnement de développement

```bash
# 1. Forker puis cloner
git clone https://github.com/<votre-utilisateur>/WebSupport.git
cd WebSupport

# 2. Installer les outils de contrôle qualité
npm install -g markdownlint-cli2      # lint Markdown
cargo install lychee                  # vérification des liens (ou : brew install lychee)
pip install pre-commit                # hooks Git

# 3. Activer les hooks locaux
pre-commit install
```

| Outil | Usage | Commande |
|---|---|---|
| 🧹 `markdownlint-cli2` | Style et cohérence du Markdown | `markdownlint-cli2 "**/*.md"` |
| 🔗 `lychee` | Détection des liens morts | `lychee --no-progress "**/*.md"` |
| 🪝 `pre-commit` | Contrôles automatiques avant chaque commit | `pre-commit run --all-files` |
| 📊 Mermaid Live Editor | Prévisualiser les diagrammes | [mermaid.live](https://mermaid.live) |

**Exemple de `.pre-commit-config.yaml`** :

```yaml
repos:
  - repo: https://github.com/DavidAnson/markdownlint-cli2
    rev: v0.13.0
    hooks:
      - id: markdownlint-cli2
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.6.0
    hooks:
      - id: end-of-file-fixer
      - id: trailing-whitespace
      - id: check-merge-conflict
```

### 🔄 Cycle de contribution

```mermaid
flowchart LR
    I["🐛 Issue"] --> F["🍴 Fork"]
    F --> BR["🌿 Branche"]
    BR --> DEV["✍️ Développement"]
    DEV --> QA["🧹 Lint + liens"]
    QA --> PR["🔀 Pull Request"]
    PR --> REV["👀 Revue"]
    REV -->|✅ Approuvée| M["🚀 Merge"]
    REV -->|🔁 Changements| DEV
    style QA fill:#f0883e22,stroke:#f0883e
    style PR fill:#f0883e22,stroke:#f0883e
```

### 🌿 Conventions de branches et de commits

| Type | Préfixe de branche | Préfixe de commit | Exemple |
|---|---|---|---|
| 📝 Documentation | `docs/` | `docs:` | `docs: précise le rôle du TTL` |
| ✨ Nouveauté | `feat/` | `feat:` | `feat: ajoute le lab dig +trace` |
| 🐛 Correction | `fix/` | `fix:` | `fix: corrige le masque /30` |
| ⚙️ CI / outillage | `ci/` | `ci:` | `ci: planifie la vérification des liens` |
| ♻️ Refactorisation | `refactor/` | `refactor:` | `refactor: réorganise docs/03-dns.md` |

Les messages suivent la convention [Conventional Commits](https://www.conventionalcommits.org/fr/v1.0.0/) : `type(portée): description à l'impératif`.

### 🧪 Standards pour les scripts d'exercices

- 🐚 Bash : `#!/usr/bin/env bash`, `set -euo pipefail`, validation avec `shellcheck`.
- 🐍 Python : version 3.10 ou supérieure, bibliothèque standard en priorité, style `ruff` ou `black`.
- 🔒 Aucun script ne doit modifier le système ni envoyer de données personnelles. Seules les commandes de lecture et de diagnostic sont acceptées.
- 🌍 Les cibles de test utilisent des domaines et adresses réservés à la documentation : `exemple.fr`, `example.com`, `203.0.113.0/24`, `2001:db8::/32`.
- 📖 Chaque exercice indique le résultat attendu, un exemple de sortie et l'interprétation à en faire.

### ✅ Checklist de Pull Request

- [ ] La branche est à jour avec `main` et suit la convention de nommage.
- [ ] Les commits respectent Conventional Commits.
- [ ] `markdownlint-cli2` et `lychee` passent sans erreur.
- [ ] Les diagrammes Mermaid s'affichent correctement sur GitHub.
- [ ] Les affirmations techniques sont sourcées (RFC, documentation officielle).
- [ ] `CHANGELOG.md` est mis à jour si le changement est visible par les lecteurs.
- [ ] Les fichiers `.github/badges/*.json` sont ajustés si la couverture change.

### 🔍 Processus de revue

| Étape | Délai visé | Responsable |
|:---:|:---:|---|
| 🆕 Premier retour | 3 à 5 jours | Mainteneur |
| 🔁 Itérations | Selon disponibilité | Auteur et relecteur |
| 🚀 Fusion | Après approbation et CI verte | Mainteneur |

Les PR sont fusionnées en **squash** pour garder un historique linéaire et lisible.

### 🛡️ Sécurité et conduite

- 🔐 Signalez toute vulnérabilité, y compris dans un exemple de configuration, via une issue privée ou un [Security Advisory](https://docs.github.com/fr/code-security/security-advisories) GitHub.
- 🤝 Les échanges respectent le [Code de conduite](.github/CODE_OF_CONDUCT.md).
- 📜 En contribuant, vous acceptez que votre travail soit publié sous licence **GPL v3.0**.

### 🏆 Contributeurs

[![Contributeurs](https://contrib.rocks/image?repo=<votre-utilisateur>/WebSupport)](https://github.com/<votre-utilisateur>/WebSupport/graphs/contributors)

> 💡 **Premier pas :** repérez une issue étiquetée [`good first issue`](https://github.com/<votre-utilisateur>/WebSupport/labels/good%20first%20issue), commentez pour la réserver, puis suivez le cycle ci-dessus.

---

## 📄 Licence &nbsp; ![licence](https://img.shields.io/badge/📄_LICENCE-orange?style=for-the-badge)

Ce projet est distribué sous licence **GNU GPL v3.0**. Le texte complet figure dans le fichier [`LICENSE`](LICENSE).

---

## 📊 Tableau de bord du projet &nbsp; ![dash](https://img.shields.io/badge/📊_MÉTRIQUES-orange?style=for-the-badge)

<div align="center">

| 📈 Qualité | 🔄 Activité | 🌍 Communauté |
|:---:|:---:|:---:|
| [![Lint](https://img.shields.io/github/actions/workflow/status/<votre-utilisateur>/WebSupport/markdown-lint.yml?branch=main&style=flat-square&label=Lint&color=orange)](https://github.com/<votre-utilisateur>/WebSupport/actions) | ![Commits](https://img.shields.io/github/commit-activity/y/<votre-utilisateur>/WebSupport?style=flat-square&label=Commits%2Fan&color=orange) | ![Stars](https://img.shields.io/github/stars/<votre-utilisateur>/WebSupport?style=flat-square&label=Stars&color=orange) |
| [![Liens](https://img.shields.io/github/actions/workflow/status/<votre-utilisateur>/WebSupport/link-check.yml?branch=main&style=flat-square&label=Liens&color=orange)](https://github.com/<votre-utilisateur>/WebSupport/actions) | ![Dernier commit](https://img.shields.io/github/last-commit/<votre-utilisateur>/WebSupport?style=flat-square&label=Dernier%20commit&color=orange) | ![Forks](https://img.shields.io/github/forks/<votre-utilisateur>/WebSupport?style=flat-square&label=Forks&color=orange) |
| ![Docs](https://img.shields.io/endpoint?style=flat-square&url=https%3A%2F%2Fraw.githubusercontent.com%2F<votre-utilisateur>%2FWebSupport%2Fmain%2F.github%2Fbadges%2Fdocs-coverage.json) | ![Issues fermées](https://img.shields.io/github/issues-closed/<votre-utilisateur>/WebSupport?style=flat-square&label=Issues%20ferm%C3%A9es&color=orange) | ![Contributeurs](https://img.shields.io/github/contributors/<votre-utilisateur>/WebSupport?style=flat-square&label=Contributeurs&color=orange) |
| ![Exercices](https://img.shields.io/endpoint?style=flat-square&url=https%3A%2F%2Fraw.githubusercontent.com%2F<votre-utilisateur>%2FWebSupport%2Fmain%2F.github%2Fbadges%2Fexercises-coverage.json) | ![PR fermées](https://img.shields.io/github/issues-pr-closed/<votre-utilisateur>/WebSupport?style=flat-square&label=PR%20ferm%C3%A9es&color=orange) | ![Langage](https://img.shields.io/github/languages/top/<votre-utilisateur>/WebSupport?style=flat-square&label=Langage&color=orange) |

</div>

### 🌟 Historique des stars

[![Star History](https://api.star-history.com/svg?repos=<votre-utilisateur>/WebSupport&type=Date)](https://star-history.com/#<votre-utilisateur>/WebSupport&Date)

---

<div align="center">

[![Licence](https://img.shields.io/github/license/<votre-utilisateur>/WebSupport?style=for-the-badge&color=orange&label=Licence)](LICENSE)
[![Release](https://img.shields.io/github/v/release/<votre-utilisateur>/WebSupport?style=for-the-badge&color=orange&label=Release&include_prereleases)](https://github.com/<votre-utilisateur>/WebSupport/releases)
[![Dernier commit](https://img.shields.io/github/last-commit/<votre-utilisateur>/WebSupport?style=for-the-badge&color=orange&label=Mise%20%C3%A0%20jour)](https://github.com/<votre-utilisateur>/WebSupport/commits/main)
[![Stars](https://img.shields.io/github/stars/<votre-utilisateur>/WebSupport?style=for-the-badge&logo=github&color=orange&label=Stars)](https://github.com/<votre-utilisateur>/WebSupport/stargazers)

![Footer](https://img.shields.io/badge/🌐_WebSupport-Comprendre_Internet,_une_couche_à_la_fois-orange?style=for-the-badge)

Si ce guide vous est utile, laissez une ⭐ sur le dépôt.

<sub>🛠️ Construit avec ❤️ en Markdown • 📊 Diagrammes Mermaid • 🏷️ Badges Shields.io</sub>

</div>
