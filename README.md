# WebSupport

Guide pédagogique pour comprendre **comment fonctionne Internet** : adresses IP, DNS et serveurs.

## Objectif

Expliquer simplement ce qui se passe quand on tape une adresse dans un navigateur, avec des schémas, des exemples et des commandes à tester.

## Sommaire

1. [Internet](docs/01-internet.md) : réseaux, paquets, protocoles
2. [Adresses IP](docs/02-adresses-ip.md) : IPv4, IPv6, public/privé
3. [DNS](docs/03-dns.md) : du nom de domaine à l'adresse IP
4. [Serveurs](docs/04-serveurs.md) : web, mail, hébergement

## Le parcours d'une requête

1. Vous tapez `exemple.com` dans le navigateur.
2. Le résolveur DNS traduit le nom en adresse IP.
3. Votre machine ouvre une connexion (TCP, puis TLS) vers cette IP.
4. Le serveur reçoit la requête HTTP et renvoie la page.
5. Le navigateur affiche le résultat.

## Structure du dépôt

| Élément | Rôle |
|---|---|
| `docs/` | Documentation détaillée |
| `.assets/` | Images et schémas |
| `.github/` | Contribution |
| `CHANGELOG.md` | Historique des versions |
| `ROADMAP.md` | Feuille de route |

## Contribuer

Voir [CONTRIBUTING.md](.github/CONTRIBUTING.md).

## Licence

Distribué sous licence [GPL-3.0](LICENSE).
