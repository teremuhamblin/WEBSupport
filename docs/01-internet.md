# 1. Internet

Internet est un **réseau de réseaux** : des milliers de réseaux indépendants (opérateurs, entreprises, universités, hébergeurs) qui s'interconnectent grâce à un langage commun, la suite de protocoles TCP/IP.

## 1. Internet, Web, réseau local : ne pas confondre

| Terme | Définition |
|---|---|
| Réseau local (LAN) | Réseau limité : maison, bureau, campus |
| Internet | Infrastructure mondiale qui relie tous ces réseaux |
| Web | Un service parmi d'autres sur Internet (pages via HTTP/HTTPS) |
| Autres services | E-mail, messagerie, streaming, jeux en ligne, SSH... |

## 2. Qui compose Internet ?

- **Utilisateurs et appareils** : ordinateurs, téléphones, objets connectés.
- **FAI** (fournisseurs d'accès) : vous connectent via fibre, ADSL, 4G/5G.
- **Opérateurs de transit et points d'échange** : relient les FAI entre eux, souvent par câbles sous-marins.
- **Hébergeurs et clouds** : abritent les serveurs.
- **Systèmes autonomes (AS)** : réseaux gérés par une seule organisation, identifiés par un numéro.

## 3. Les paquets

Les données ne voyagent pas d'un bloc. Elles sont découpées en **paquets**, chacun portant l'adresse de l'expéditeur et du destinataire. Chaque paquet peut emprunter un chemin différent, puis le destinataire les remet dans l'ordre.

Avantages : meilleure utilisation des lignes, résistance aux pannes (un autre chemin est utilisé), partage équitable.

## 4. Les couches du modèle TCP/IP

| Couche | Rôle | Exemples |
|---|---|---|
| Application | Services utilisés par les programmes | HTTP, HTTPS, DNS, SMTP, SSH |
| Transport | Communication entre applications (ports) | TCP, UDP, QUIC |
| Internet / Réseau | Adressage et routage entre réseaux | IPv4, IPv6, ICMP |
| Liaison | Transmission sur le lien physique local | Ethernet, Wi-Fi |

Les protocoles de routage comme BGP sont généralement rattachés à la couche application, car ils s'appuient sur TCP [[web:16]](https://fr.wikipedia.org/wiki/Suite_des_protocoles_Internet).

Chaque couche **encapsule** les données de la couche supérieure : un message HTTP devient un segment TCP, puis un paquet IP, puis une trame Ethernet ou Wi-Fi.

## 5. TCP et UDP

- **TCP** : fiable, orienté connexion, retransmet les paquets perdus et préserve l'ordre. Utilisé pour le web, le mail, les fichiers.
- **UDP** : rapide, sans connexion ni garantie. Utilisé pour la voix, la vidéo en direct, les jeux et le DNS classique.
- **QUIC** : protocole moderne, construit sur UDP, utilisé par HTTP/3.

## 6. Le routage

Un **routeur** lit l'adresse de destination d'un paquet et choisit le prochain saut grâce à sa table de routage. À l'intérieur d'un réseau, des protocoles comme OSPF calculent les chemins. Entre opérateurs, **BGP** échange les routes entre systèmes autonomes [[web:18]](https://liora.io/protocoles-reseau-tout-savoir).

BGP repose en grande partie sur la confiance dans les annonces des autres opérateurs, ce qui explique les incidents de détournement de routes.

## 7. Le parcours d'une page web

1. Le navigateur résout le nom via le DNS (chapitre 3).
2. Il ouvre une connexion TCP (ou QUIC) vers l'IP obtenue.
3. Il négocie le chiffrement TLS pour HTTPS.
4. Il envoie une requête HTTP, découpée en paquets.
5. Les routeurs acheminent les paquets jusqu'au serveur (chapitre 4).
6. Le serveur répond, et le navigateur assemble et affiche la page.

## 8. À tester

```bash
ping -c 4 1.1.1.1          # joignabilité et latence
traceroute exemple.fr      # routeurs traversés (tracert sous Windows)
mtr exemple.fr             # ping + traceroute en continu
curl -v https://exemple.fr # voir la connexion, TLS et HTTP

```

## 9. Résumé

- Internet est un réseau de réseaux interconnectés.
- Les données voyagent en paquets, acheminés par des routeurs.
- TCP/IP organise le tout en couches.
- Web et Internet sont deux notions différentes.

Chapitre suivant : [Adresses IP](02-adresses-ip.md)
