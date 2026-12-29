# 4. Serveurs

Un **serveur** est une machine, ou un programme, qui fournit un service à des **clients** : il écoute sur une adresse IP et un port, reçoit des requêtes et renvoie des réponses.

## 1. Architecture client-serveur

- Le **client** (navigateur, application mobile, client mail) initie la demande.
- Le **serveur** reste à l'écoute et répond.
- Le **port** identifie le service sur la machine : l'adresse IP désigne la machine, le port désigne l'application.

| Service | Protocole | Port courant |
|---|---|---|
| Web | HTTP / HTTPS | 80 / 443 |
| Administration à distance | SSH | 22 |
| Envoi de mail | SMTP | 25, 587 |
| Réception de mail | IMAP | 993 (chiffré) |
| DNS | DNS | 53 |
| Transfert de fichiers | SFTP | 22 |

## 2. Matériel ou logiciel ?

Le mot désigne deux choses : la **machine** (physique ou virtuelle) et le **logiciel** qui y tourne (Nginx, Apache, PostgreSQL, Postfix). Une même machine peut héberger plusieurs services.

## 3. Types de serveurs

- **Serveur web** : sert des pages et des API. Les logiciels courants sont Nginx et Apache.
- **Serveur d'application** : exécute la logique métier (Node.js, Python, Java, PHP).
- **Base de données** : PostgreSQL, MySQL, MongoDB...
- **Serveur mail** : SMTP pour envoyer, IMAP pour lire.
- **Serveur DNS** : résolveur ou serveur faisant autorité (chapitre 3).
- **Serveur de fichiers, de jeux, de streaming, de sauvegarde**.

## 4. Où sont hébergés les serveurs ?

| Mode | Description | Usage typique |
|---|---|---|
| Mutualisé | Plusieurs sites sur la même machine | Petit site, blog |
| VPS | Machine virtuelle dédiée à vos ressources | Projets, API |
| Serveur dédié | Machine physique entière | Charges lourdes |
| Cloud | Ressources à la demande, facturées à l'usage | Applications évolutives |
| Auto-hébergement | Chez soi (Raspberry Pi, NAS) | Apprentissage, usage perso |

Les serveurs sont installés en **datacenters** : alimentation redondante, climatisation, connexion à plusieurs opérateurs.

## 5. Ce qui se passe quand un serveur web reçoit une requête

1. Le DNS a fourni l'IP, le client ouvre une connexion sur le port 443.
2. Le serveur présente son **certificat TLS** et le chiffrement est négocié.
3. Il lit la requête HTTP (méthode, chemin, en-têtes). Exemple : `GET /index.html`.
4. Il renvoie un contenu statique ou appelle une application et une base de données.
5. Il répond avec un **code HTTP** : 200 (OK), 301 (redirection), 404 (introuvable), 500 (erreur serveur).

Un même serveur peut héberger plusieurs sites grâce aux **hôtes virtuels** : il choisit selon le nom de domaine demandé.

## 6. Intermédiaires fréquents

- **Reverse proxy** : reçoit les requêtes à la place des serveurs d'application, gère TLS, cache et routage (Nginx, HAProxy, Caddy).
- **Load balancer** : répartit la charge entre plusieurs serveurs et écarte ceux en panne.
- **CDN** : copies de contenus sur des serveurs proches des utilisateurs, ce qui réduit la latence.
- **Pare-feu et WAF** : filtrent le trafic indésirable.

## 7. HTTPS et certificats

HTTPS est HTTP sur TLS : il chiffre les échanges et authentifie le serveur grâce à un certificat signé par une autorité reconnue. Des autorités comme Let's Encrypt délivrent des certificats gratuits, renouvelables automatiquement.

## 8. Disponibilité et sécurité

- **Redondance** : plusieurs serveurs, plusieurs zones géographiques.
- **Sauvegardes** testées régulièrement.
- **Mises à jour** du système et des logiciels.
- **Accès SSH par clé**, mots de passe désactivés.
- **Pare-feu** : n'ouvrir que les ports nécessaires.
- **Supervision** : journaux, métriques et alertes.

## 9. À tester

```bash
curl -I https://exemple.fr           # en-têtes et code HTTP
openssl s_client -connect exemple.fr:443 -servername exemple.fr
nc -zv exemple.fr 443                # le port est-il ouvert ?
ss -tlnp                             # services à l'écoute sur votre machine
python3 -m http.server 8000          # mini serveur web local

```

## 10. Résumé

- Un serveur écoute sur une IP et un port, et répond aux clients.
- Il peut être physique, virtuel ou dans le cloud.
- Reverse proxy, load balancer et CDN améliorent performances et disponibilité.
- HTTPS, mises à jour et pare-feu sont la base de la sécurité.

Précédent : [DNS](03-dns.md) | Retour : [Index de la documentation](README.md)
