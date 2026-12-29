# 2. Adresses IP

Une adresse IP identifie une interface réseau et permet aux paquets de trouver leur destination. C'est l'équivalent d'une adresse postale pour les machines.

## 1. IPv4

- 32 bits, écrits en 4 nombres de 0 à 255 : `192.168.1.10`.
- Environ 4,3 milliards d'adresses possibles, ce qui a fini par manquer.
- Une adresse comprend une partie **réseau** et une partie **hôte**, séparées par un masque.

## 2. IPv6

- 128 bits, en hexadécimal : `2001:db8::1` (les groupes de zéros se compactent avec `::`).
- Espace d'adressage immense : chaque appareil peut avoir sa propre adresse publique, ce qui rend le NAT inutile [[web:19]](https://academie.cybergraphe.fr/parcours/systemes-reseaux/m3-reseaux/adressage-ip/).
- Sous-réseaux habituellement en `/64` [[web:22]](https://infranest.io/fr/blog/ipv4-vs-ipv6-explained/).
- Cohabitation avec IPv4 : on parle de **dual-stack**.

| | IPv4 | IPv6 |
|---|---|---|
| Taille | 32 bits | 128 bits |
| Notation | décimale pointée | hexadécimale avec `:` |
| NAT | très répandu | inutile |
| Exemple | `203.0.113.10` | `2001:db8::10` |

## 3. Adresses publiques et privées

Les plages privées de la RFC 1918 ne sont pas routées sur Internet :

| Plage | CIDR |
|---|---|
| 10.0.0.0 à 10.255.255.255 | `10.0.0.0/8` |
| 172.16.0.0 à 172.31.255.255 | `172.16.0.0/12` |
| 192.168.0.0 à 192.168.255.255 | `192.168.0.0/16` |

Elles sont réservées aux réseaux locaux [[web:17]](http://deptinfo.cnam.fr/Enseignement/CycleProbatoire/SRI/Reseaux/chapitre_IP.pdf). Autres adresses spéciales : `127.0.0.1` (boucle locale, votre propre machine) et `169.254.x.x` (auto-configuration quand le DHCP échoue).

## 4. Masques, CIDR et sous-réseaux

La notation **CIDR** indique le nombre de bits du préfixe réseau : `192.168.1.0/24` signifie 24 bits pour le réseau et 8 pour les hôtes, soit 256 adresses dont 254 utilisables.

| CIDR | Masque | Adresses utilisables |
|---|---|---|
| /24 | 255.255.255.0 | 254 |
| /25 | 255.255.255.128 | 126 |
| /26 | 255.255.255.192 | 62 |
| /30 | 255.255.255.252 | 2 |

Les routeurs choisissent la route dont le préfixe correspond le plus précisément à la destination (*longest prefix match*) [[web:21]](https://www.tmw.global/fr/knowhow/tcp-ip-explique).

La **passerelle par défaut** est le routeur vers lequel part tout trafic hors du réseau local.

## 5. DHCP

Le **DHCP** attribue automatiquement une adresse, un masque, une passerelle et des serveurs DNS à chaque appareil qui se connecte [[web:24]](https://www.ionos.fr/digitalguide/serveur/know-how/quest-ce-quune-adresse-ip/). Il peut aussi réserver une IP fixe à une machine précise. Les serveurs utilisent souvent une IP statique.

## 6. NAT

Le **NAT** permet à de nombreux appareils d'un réseau privé de partager une seule adresse publique : la box remplace l'adresse privée de chaque appareil par son adresse publique pour sortir sur Internet [[web:19]](https://academie.cybergraphe.fr/parcours/systemes-reseaux/m3-reseaux/adressage-ip/).

Conséquence : on ne peut pas joindre directement un appareil derrière un NAT depuis l'extérieur, sauf avec une **redirection de ports**.

## 7. IP fixe et IP dynamique

- **Dynamique** : change selon le FAI ou la connexion (cas courant à la maison).
- **Fixe** : stable, utile pour héberger un service. Sinon, un service de DNS dynamique relie un nom à une IP qui change.

## 8. Qui distribue les adresses ?

L'IANA délègue des blocs aux registres régionaux (RIR). Pour l'Europe, c'est le **RIPE NCC**, qui les attribue aux FAI et organisations. Une IP publique peut être localisée de façon approximative (pays, ville), mais pas précisément.

## 9. À tester

```bash
ip addr                 # Linux : vos adresses
ipconfig                # Windows
ip route                # table de routage et passerelle
curl ifconfig.me        # votre IP publique vue d'Internet
ping 127.0.0.1          # tester la pile réseau locale
ping6 2001:4860:4860::8888
whois 203.0.113.10      # propriétaire du bloc

```

## 10. Résumé

- IPv4 (32 bits) manque, IPv6 (128 bits) lui succède.
- Les adresses privées servent en local, l'adresse publique est partagée via le NAT.
- CIDR découpe les réseaux, DHCP distribue les adresses.

Précédent : [Internet](01-internet.md) | Suivant : [DNS](03-dns.md)
