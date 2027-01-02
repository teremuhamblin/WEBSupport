# 3. DNS

Le **DNS** (Domain Name System) est l'annuaire d'Internet : il traduit un nom lisible (`exemple.com`) en adresse IP (`93.184.216.34`) que les machines utilisent pour se joindre.

## 1. Pourquoi le DNS existe

Les humains retiennent des noms, les routeurs raisonnent en adresses IP. Sans DNS, il faudrait mémoriser une suite de chiffres pour chaque site, et toute migration de serveur changerait l'adresse que tout le monde utilise.

## 2. La hiérarchie des noms

Un nom se lit de droite à gauche :

```text
www.exemple.fr.
 │    │     │  └─ racine (le point final, souvent omis)
 │    │     └──── TLD (domaine de premier niveau) : .fr
 │    └────────── domaine : exemple
 └─────────────── sous-domaine : www

```

## 3. Les acteurs

| Acteur | Rôle |
|---|---|
| Client / stub resolver | Votre appareil, qui pose la question |
| Résolveur récursif | Cherche la réponse à votre place (FAI, `1.1.1.1`, `8.8.8.8`...) |
| Serveur racine | Indique quel serveur gère le TLD |
| Serveur TLD | Indique quel serveur gère le domaine (ex. `.com`, `.fr`) |
| Serveur faisant autorité | Détient les enregistrements officiels du domaine |

## 4. Résolution pas à pas

1. Le navigateur vérifie ses caches, puis celui du système.
2. Sinon, il interroge le résolveur récursif.
3. Si le résolveur n'a rien en cache, il interroge un **serveur racine**, qui renvoie vers le serveur du TLD.
4. Le **serveur TLD** renvoie vers le serveur de noms du domaine.
5. Le **serveur faisant autorité** donne l'adresse IP.
6. Le résolveur met la réponse en cache et la transmet au client, qui peut ouvrir la connexion.

```text
Navigateur ─▶ Résolveur ─▶ Racine
                       ─▶ TLD (.fr)
                       ─▶ Serveur autoritaire ─▶ 93.184.216.34

```

## 5. Les types d'enregistrements

| Type | Rôle | Exemple |
|---|---|---|
| `A` | Nom vers adresse IPv4 | `exemple.fr. A 203.0.113.10` |
| `AAAA` | Nom vers adresse IPv6 | `exemple.fr. AAAA 2001:db8::10` |
| `CNAME` | Alias vers un autre nom (sans IP directe) | `www CNAME exemple.fr.` |
| `MX` | Serveurs de messagerie du domaine | `exemple.fr. MX 10 mail.exemple.fr.` |
| `TXT` | Texte libre : SPF, DKIM, vérification de propriété | `"v=spf1 -all"` |
| `NS` | Serveurs de noms responsables de la zone | `exemple.fr. NS ns1.hebergeur.net.` |

Chaque enregistrement possède un **TTL** (Time To Live) : la durée en secondes pendant laquelle un résolveur peut garder la réponse en cache.

## 6. Cache et TTL

- TTL long (ex. 86400 s) : moins de requêtes, mais un changement met longtemps à se propager.
- TTL court (ex. 300 s) : changements rapides, mais plus de trafic.
- Astuce : avant une migration de serveur, baissez le TTL à l'avance.

La « propagation DNS » correspond en réalité à l'expiration des caches répartis dans le monde.

## 7. Sécurité

- **DNS classique** : requêtes en clair, lisibles et modifiables sur le trajet.
- **DoT** (DNS over TLS) et **DoH** (DNS over HTTPS) : chiffrent le trajet entre le client et le résolveur.
- **DNSSEC** : signatures qui permettent de vérifier l'authenticité et l'intégrité des réponses, mais ne chiffre pas.
- Risques : empoisonnement de cache, détournement de DNS, espionnage des requêtes.

## 8. À tester

```bash
dig exemple.fr A              # adresse IPv4
dig exemple.fr MX +short      # serveurs mail
dig +trace exemple.fr         # suit racine -> TLD -> autoritaire
dig @1.1.1.1 exemple.fr       # interroger un résolveur précis
nslookup exemple.fr           # alternative (Windows/Linux/macOS)

```

## 9. Résolution inverse et dépannage

- **Résolution inverse (PTR)** : retrouve un nom à partir d'une IP (`dig -x 203.0.113.10`). Elle sert notamment à la réputation des serveurs de mail.
- **Enregistrement SOA** : décrit la zone (serveur principal, contact, numéro de série, délais de rafraîchissement).
- **Fichier `hosts`** : table locale consultée avant le DNS (`/etc/hosts`).
- **NXDOMAIN** : le nom n'existe pas. **SERVFAIL** : le résolveur n'a pas pu obtenir de réponse valide.
- Méthode de dépannage : tester avec `dig @8.8.8.8`, comparer avec le résolveur local, puis suivre `dig +trace` pour repérer où la chaîne casse.
- Vider les caches : `resolvectl flush-caches` (Linux), `ipconfig /flushdns` (Windows).

## 10. Résumé

- Le DNS convertit des noms en adresses IP.
- Il repose sur une hiérarchie : racine, TLD, serveur autoritaire.
- Les résolveurs récursifs et les caches (TTL) le rendent rapide.
- DoH/DoT et DNSSEC renforcent sa sécurité.

## Pour aller plus loin

- Voir aussi : [Internet](01-internet.md)
- Chapitre précédent : [Adresses IP](02-adresses-ip.md)
- Chapitre suivant : [Serveurs](04-serveurs.md)


## Ordre de diagnostic en cas d'échec

1. Vérifier l'orthographe du nom et tester un autre nom connu : si tout échoue, le problème est local ou chez le résolveur.
2. Comparer la réponse du résolveur configuré avec celle d'un résolveur public : un écart signale un cache ou une configuration locale.
3. Interroger le serveur faisant autorité : si sa réponse est correcte, attendre l'expiration du TTL plutôt que de modifier les enregistrements.
4. Noter l'heure, le nom testé et les réponses obtenues avant tout changement, pour pouvoir comparer après correction.
