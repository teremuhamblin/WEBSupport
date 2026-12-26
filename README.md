<div align="center">

# 🌐 WebSupport

### 🔵 Internet &nbsp;•&nbsp; 🟢 Adresses IP &nbsp;•&nbsp; 🟠 DNS &nbsp;•&nbsp; 🔴 Serveurs

**Le guide libre et pédagogique pour comprendre comment fonctionne Internet, de la saisie d'une adresse à l'affichage de la page.**

<br>

---

[![Licence : GPL v3](https://img.shields.io/badge/Licence-GPLv3-blue.svg?style=for-the-badge)](LICENSE)
![Langue](https://img.shields.io/badge/Langue-Fran%C3%A7ais-informational?style=for-the-badge)

![Statut](https://img.shields.io/badge/Version-v0.1.0-success?style=for-the-badge)
[![PRs bienvenues](https://img.shields.io/badge/PRs-bienvenues-brightgreen?style=for-the-badge)](.github/CONTRIBUTING.md)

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

## 🧭 Navigation rapide

<div align="center">

| | | | |
|:---:|:---:|:---:|:---:|
| [🌐 **Internet**](docs/01-internet.md) | [📍 **Adresses IP**](docs/02-adresses-ip.md) | [📒 **DNS**](docs/03-dns.md) | [🖥️ **Serveurs**](docs/04-serveurs.md) |
| Réseaux, paquets, TCP/IP | IPv4, IPv6, CIDR, NAT | Noms, enregistrements, sécurité | Web, ports, HTTPS, CDN |

</div>

<details>
<summary><b>📑 Sommaire détaillé (cliquer pour ouvrir)</b></summary>

- [📖 À propos](#-à-propos)
- [🗺️ Le parcours d'une requête](#️-le-parcours-dune-requête)
- [🔵 Internet](#-internet--le-réseau-des-réseaux)
- [🟢 Adresses IP](#-adresses-ip--lidentité-des-machines)
- [🟠 DNS](#-dns--lannuaire-dinternet)
- [🔴 Serveurs](#️-serveurs--ceux-qui-répondent)
- [🧪 Laboratoire de commandes](#-laboratoire-de-commandes)
- [🚀 Démarrer](#-démarrer)
- [🗂️ Structure du dépôt](#️-structure-du-dépôt)
- [🧭 Feuille de route](#-feuille-de-route)
- [🤝 Contribuer](#-contribuer)
- [📄 Licence](#-licence)

</details>

---

## 📖 À propos

**WebSupport** est un guide pédagogique, libre et en français, qui explique ce qui se passe entre le moment où l'on tape une adresse dans son navigateur et celui où la page s'affiche.

Il s'adresse à trois profils :

- 🎓 **Étudiants et autodidactes** qui découvrent le réseau.
- 👩‍💻 **Développeurs et administrateurs débutants** qui veulent des bases solides avant de déployer leurs premiers services.
- 🔎 **Curieux** qui souhaitent comprendre sans jargon inutile.

Chaque chapitre contient des **schémas**, des **tableaux de référence**, des **exemples concrets** et des **commandes à tester** soi-même.

---

## 🗺️ Le parcours d'une requête

![Schéma de résolution DNS et requête web](assets/schema-dns-resolution.png)

1. ⌨️ Vous tapez `exemple.fr` dans le navigateur.
2. 📒 Le **DNS** traduit ce nom en adresse **IP**.
3. 📍 Votre machine ouvre une connexion (TCP puis TLS) vers cette IP.
4. 🖥️ Le **serveur** reçoit la requête HTTP et renvoie la page.
5. 🖼️ Le navigateur affiche le résultat.

Version interactive du même parcours :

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

---

## 🔵 Internet : le réseau des réseaux

> 📄 **Chapitre complet : [`docs/01-internet.md`](docs/01-internet.md)**

Internet relie des milliers de réseaux indépendants (FAI, entreprises, universités, hébergeurs) grâce à un langage commun : la suite de protocoles **TCP/IP**.

| Notion | En une phrase | Exemple concret |
|---|---|---|
| 📦 Paquet | Petit morceau de données qui voyage seul | Un e-mail découpé en centaines de paquets |
| 🧱 Couches TCP/IP | Application, transport, réseau, liaison | HTTP au-dessus de TCP, au-dessus d'IP |
| 🔀 Routage | Choix du chemin à chaque saut | `traceroute` montre les routeurs traversés |
| ⚡ TCP / UDP / QUIC | Fiable, rapide, moderne | Web en TCP, appel vidéo en UDP |

**À retenir :** Internet n'est pas le Web. Le Web (HTTP) n'est qu'un service parmi d'autres, avec le mail, le SSH ou le streaming.

---

## 🟢 Adresses IP : l'identité des machines

> 📄 **Chapitre complet : [`docs/02-adresses-ip.md`](docs/02-adresses-ip.md)**

Une adresse IP identifie une interface réseau, comme une adresse postale pour les machines.

| Notion | Détail | Exemple |
|---|---|---|
| 🔢 IPv4 | 32 bits, notation décimale pointée | `203.0.113.10` |
| 🔣 IPv6 | 128 bits, notation hexadécimale | `2001:db8::10` |
| 🏠 Adresses privées | Réservées aux réseaux locaux | `192.168.1.0/24`, `10.0.0.0/8` |
| ✂️ CIDR | Découpe des réseaux par préfixe | `/24` = 254 hôtes utilisables |
| 🤖 DHCP | Attribution automatique des adresses | Votre box donne `192.168.1.23` |
| 🔁 NAT | Une IP publique partagée par plusieurs appareils | Toute la maison sort avec une seule IP |

**Cas pratique :** `ip addr` affiche votre IP locale, `curl ifconfig.me` votre IP publique. Elles sont presque toujours différentes à cause du NAT.

---

## 🟠 DNS : l'annuaire d'Internet

> 📄 **Chapitre complet : [`docs/03-dns.md`](docs/03-dns.md)**

Le **Domain Name System** traduit un nom lisible en adresse IP. C'est ce qui permet de retenir `exemple.fr` plutôt qu'une suite de chiffres.

| Enregistrement | Rôle | Exemple |
|---|---|---|
| `A` / `AAAA` | Nom vers IPv4 / IPv6 | `exemple.fr A 203.0.113.10` |
| `CNAME` | Alias vers un autre nom | `www CNAME exemple.fr.` |
| `MX` | Serveurs de messagerie | `exemple.fr MX 10 mail.exemple.fr.` |
| `TXT` | SPF, DKIM, vérification de domaine | `"v=spf1 -all"` |
| `NS` | Serveurs de noms de la zone | `ns1.hebergeur.net.` |

**Au programme du chapitre :** hiérarchie des noms, résolution pas à pas, cache et TTL, résolution inverse, DoT/DoH, DNSSEC et méthode de dépannage (`NXDOMAIN`, `SERVFAIL`).

---

## 🔴 Serveurs : ceux qui répondent

> 📄 **Chapitre complet : [`docs/04-serveurs.md`](docs/04-serveurs.md)**

Un serveur écoute sur une **adresse IP** et un **port**, reçoit des requêtes de clients et renvoie des réponses.

| Notion | Exemples |
|---|---|
| 🚪 Ports courants | `80` HTTP, `443` HTTPS, `22` SSH, `53` DNS |
| 🧰 Logiciels | Nginx, Apache, PostgreSQL, Postfix |
| ☁️ Hébergement | Mutualisé, VPS, dédié, cloud, auto-hébergement |
| 🛡️ Intermédiaires | Reverse proxy, load balancer, CDN, WAF |
| 🔐 Sécurité | HTTPS/TLS, clés SSH, pare-feu, mises à jour |

**Au programme du chapitre :** architecture client-serveur, déroulé d'une requête HTTPS, codes HTTP (200, 301, 404, 500), certificats et bonnes pratiques de disponibilité.

---

## 🧪 Laboratoire de commandes

Chaque chapitre se termine par une section « À tester ». Voici un aperçu pour tester par thème :

| Thème | Commande | Ce qu'elle montre | Chapitre |
|---|---|---|---|
| 🔵 Internet | `ping -c 4 1.1.1.1` | Joignabilité et latence | [01](docs/01-internet.md) |
| 🔵 Internet | `traceroute exemple.fr` | Routeurs traversés | [01](docs/01-internet.md) |
| 🟢 IP | `ip addr` / `ipconfig` | Vos adresses locales | [02](docs/02-adresses-ip.md) |
| 🟢 IP | `curl ifconfig.me` | Votre IP publique | [02](docs/02-adresses-ip.md) |
| 🟠 DNS | `dig exemple.fr A` | Adresse IPv4 d'un nom | [03](docs/03-dns.md) |
| 🟠 DNS | `dig +trace exemple.fr` | Racine, TLD, serveur autoritaire | [03](docs/03-dns.md) |
| 🔴 Serveurs | `curl -I https://exemple.fr` | En-têtes et code HTTP | [04](docs/04-serveurs.md) |
| 🔴 Serveurs | `nc -zv exemple.fr 443` | Port ouvert ou non | [04](docs/04-serveurs.md) |

---

## 🚀 Démarrer

```bash
git clone https://github.com/<votre-utilisateur>/WebSupport.git
cd WebSupport
```

Aucune installation n'est requise : les fichiers sont en Markdown et se lisent sur GitHub ou dans n'importe quel éditeur. Pour les exercices, il faut un terminal avec `ping`, `traceroute`, `dig` et `curl`.

**Parcours conseillé :** 🔵 Internet → 🟢 IP → 🟠 DNS → 🔴 Serveurs.

---

## 🗂️ Structure du dépôt

| Élément | Rôle |
|---|---|
| 📘 [`README.md`](README.md) | Présentation du projet |
| 📜 [`LICENSE`](LICENSE) | Licence GPL-3.0 |
| 📝 [`CHANGELOG.md`](CHANGELOG.md) | Historique des versions |
| 🧭 [`ROADMAP.md`](ROADMAP.md) | Feuille de route |
| 📚 [`docs/`](docs/README.md) | Les 4 chapitres du guide |
| 🖼️ [`assets/`](assets/README.md) | Schémas et images |
| 🤝 [`.github/`](.github/CONTRIBUTING.md) | Guide de contribution |

---

## 🧭 Feuille de route

| Version | Objectif | Statut |
|---|---|---|
| v0.1 | Fondations et 4 chapitres rédigés | ✅ Terminé |
| v0.2 | Exercices pratiques (`ping`, `dig`, `traceroute`) | 🔄 À venir |
| v0.3 | Schémas supplémentaires (paquets, couches TCP/IP, NAT) et glossaire | 🕒 Planifié |
| v1.0 | Relecture, HTTPS/TLS, CDN, pare-feu, traduction anglaise | 🕒 Planifié |

Détails dans [`ROADMAP.md`](ROADMAP.md). Historique des changements dans [`CHANGELOG.md`](CHANGELOG.md).

---

## 🤝 Contribuer

Les contributions sont les bienvenues : corrections, clarifications, nouveaux schémas, exercices.

1. 🍴 Forkez le dépôt.
2. 🌿 Créez une branche : `git checkout -b docs/ma-modification`.
3. ✍️ Faites vos changements avec des commits clairs.
4. 🔀 Ouvrez une Pull Request.

Toutes les règles sont dans le [guide de contribution](.github/CONTRIBUTING.md).

---

## 📄 Licence

Ce projet est distribué sous licence **GNU GPL v3.0**. Le texte complet figure dans le fichier [`LICENSE`](LICENSE).

---

<div align="center">

🌐 **WebSupport** : comprendre Internet, une couche à la fois.

Si ce guide vous est utile, laissez une ⭐ sur le dépôt.

</div>
