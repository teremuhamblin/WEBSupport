<div align="center">

# 🌐 WebSupport

**Comprendre comment fonctionne Internet : adresses IP, DNS et serveurs.**

---

[![Licence : GPL v3](https://img.shields.io/badge/Licence-GPLv3-blue.svg)](LICENSE)
![Langue](https://img.shields.io/badge/langue-fran%C3%A7ais-informational)

---

![Statut](https://img.shields.io/badge/statut-v0.1.0-green)
[![PRs bienvenues](https://img.shields.io/badge/PRs-bienvenues-brightgreen.svg)](.github/CONTRIBUTING.md)

</div>

---

<p align="center">
  <img src="assets/Fonctionnement.Internet.jpg" alt="Fonctionnement.Internet" width="300">
</p>

## 📖 À propos

**WebSupport** est un guide pédagogique, libre et en français, qui explique ce qui se passe entre le moment où l'on tape une adresse dans son navigateur et celui où la page s'affiche.

Il s'adresse aux étudiants, développeurs débutants, curieux et à toute personne qui veut comprendre les bases du réseau, sans jargon inutile. Chaque chapitre propose des schémas, des exemples et des commandes à tester soi-même.

## 🗺️ Le parcours d'une requête

![Schéma de résolution DNS et requête web](.assets/schema-dns-resolution.png)

1. Vous tapez `exemple.fr` dans le navigateur.
2. Le **DNS** traduit ce nom en adresse **IP**.
3. Votre machine ouvre une connexion (TCP puis TLS) vers cette IP.
4. Le **serveur** reçoit la requête HTTP et renvoie la page.
5. Le navigateur affiche le résultat.

## 📚 Sommaire

| # | Chapitre | Ce que vous allez apprendre |
|---|---|---|
| 1 | [Internet](docs/01-internet.md) | Réseau de réseaux, paquets, modèle TCP/IP, routage |
| 2 | [Adresses IP](docs/02-adresses-ip.md) | IPv4, IPv6, adresses privées, CIDR, DHCP, NAT |
| 3 | [DNS](docs/03-dns.md) | Résolution de noms, enregistrements, cache, sécurité |
| 4 | [Serveurs](docs/04-serveurs.md) | Serveurs web, ports, hébergement, HTTPS, CDN |

Index complet : [docs/README.md](docs/README.md)

## 🚀 Démarrer

Clonez le dépôt et lisez les chapitres dans l'ordre :

```bash
git clone https://github.com/<votre-utilisateur>/WebSupport.git
cd WebSupport
```

Aucune installation n'est requise : les fichiers sont en Markdown et se lisent directement sur GitHub ou dans n'importe quel éditeur.

Pour suivre les exercices, il suffit d'un terminal avec ces outils : `ping`, `traceroute`, `dig`, `curl`.

## 🗂️ Structure du dépôt

```
WebSupport/
├── README.md          Présentation du projet
├── LICENSE            Licence GPL-3.0
├── CHANGELOG.md       Historique des versions
├── ROADMAP.md         Feuille de route
├── docs/              Chapitres du guide
├── .assets/           Schémas et images
└── .github/           Guide de contribution
```

## 🧭 Feuille de route

La feuille de route est détaillée dans [ROADMAP.md](ROADMAP.md). Prochaines étapes : exercices pratiques, schémas supplémentaires (paquets, couches TCP/IP, NAT), glossaire, puis traduction anglaise.

L'historique des changements se trouve dans [CHANGELOG.md](CHANGELOG.md).

## 🤝 Contribuer

Les contributions sont les bienvenues : corrections, clarifications, nouveaux schémas, exercices. Lisez d'abord le [guide de contribution](.github/CONTRIBUTING.md), puis ouvrez une issue ou une Pull Request.

## 📄 Licence

Ce projet est distribué sous licence **GNU GPL v3.0**. Le texte complet figure dans le fichier [LICENSE](LICENSE).

---

<div align="center">

Si ce guide vous est utile, laissez une ⭐ sur le dépôt.

</div>
