# 🏓 Fiche 1 : `ping`

![Outil](https://img.shields.io/badge/🧰_Outil-ping-orange?style=for-the-badge)
![Protocole](https://img.shields.io/badge/Protocole-ICMP-orange?style=flat-square)
![Couche](https://img.shields.io/badge/Couche-L3-orange?style=flat-square)
![Durée](https://img.shields.io/badge/⏱️_Durée-30_min-orange?style=flat-square)

> 🔗 Chapitres liés : [01 Internet](../docs/01-internet.md) • [02 Adresses IP](../docs/02-adresses-ip.md)

## 🎯 Objectifs

- Mesurer la **joignabilité** et la **latence** d'une machine.
- Lire les statistiques : perte, minimum, moyenne, maximum, gigue.
- Comprendre le **TTL** et la **MTU**.
- Distinguer un problème de nom (DNS) d'un problème de connectivité (IP).

## 📖 Le principe

`ping` envoie des messages **ICMP Echo Request** et attend des **Echo Reply**. Le temps aller-retour (RTT) est affiché en millisecondes.

> ⚠️ Un pare-feu peut bloquer l'ICMP. Une absence de réponse ne prouve donc pas qu'une machine est éteinte.

---

## 🧪 Exercice 1 : Joignabilité de base ![N1](https://img.shields.io/badge/Niveau-1-2da44e?style=flat-square)

```bash
ping -c 4 1.1.1.1

```

Windows : `ping -n 4 1.1.1.1`

Exemple de sortie (illustratif) :

```text
64 bytes from 1.1.1.1: icmp_seq=1 ttl=57 time=12.4 ms
64 bytes from 1.1.1.1: icmp_seq=2 ttl=57 time=11.9 ms
...
4 packets transmitted, 4 received, 0% packet loss
rtt min/avg/max/mdev = 11.9/12.2/12.6/0.3 ms

```

**Questions**

1. Combien de paquets ont été envoyés et reçus ?
2. Quelle est la latence moyenne ?
3. Que représente `ttl=57` ?

## 🧪 Exercice 2 : Latence et gigue ![N1](https://img.shields.io/badge/Niveau-1-2da44e?style=flat-square)

```bash
ping -c 20 1.1.1.1

```

**À faire :** relevez `min`, `avg`, `max` et `mdev` (écart-type, c'est-à-dire la gigue).

**Questions**

1. La gigue est-elle faible (stable) ou élevée (instable) ?
2. Relancez le test sur Wi-Fi puis en filaire si possible : que constatez-vous ?

## 🧪 Exercice 3 : Nom ou IP ? ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
ping -c 2 1.1.1.1
ping -c 2 example.com

```

**Questions**

1. Quelle commande déclenche une résolution DNS ?
2. Si la première marche et la seconde échoue avec `Name or service not known`, où est le problème ?
3. Si les deux échouent, où chercher ?

## 🧪 Exercice 4 : Le TTL en action ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

Le TTL (Time To Live) est décrémenté à chaque routeur. À 0, le paquet est détruit.

```bash
# Linux
ping -c 1 -t 1 1.1.1.1
# macOS
ping -c 1 -m 1 1.1.1.1
# Windows
ping -n 1 -i 1 1.1.1.1

```

**Résultat attendu :** `Time to live exceeded`, envoyé par le **premier routeur** (souvent votre box).

**Questions**

1. Quelle adresse répond ? À quel équipement correspond-elle ?
2. Essayez avec TTL 2, 3, 4 : que se passe-t-il ? (Vous venez de reproduire le principe de `traceroute`.)

## 🧪 Exercice 5 : Découvrir la MTU ![N3](https://img.shields.io/badge/Niveau-3-da3633?style=flat-square)

La MTU Ethernet standard est de **1500 octets**. En-têtes : 20 (IP) + 8 (ICMP) = 28 octets, donc 1472 octets de données maximum sans fragmentation.

```bash
# Linux : interdire la fragmentation (-M do)
ping -c 2 -M do -s 1472 1.1.1.1
ping -c 2 -M do -s 1473 1.1.1.1
# macOS
ping -c 2 -D -s 1472 1.1.1.1
# Windows
ping -n 2 -f -l 1472 1.1.1.1

```

**Résultat attendu :** 1472 passe, 1473 échoue (`message too long` ou `needs to be fragmented`).

**Questions**

1. Pourquoi 1472 + 28 = 1500 ?
2. Sur une connexion avec tunnel (VPN, PPPoE), quelle valeur obtiendriez-vous et pourquoi ?

## 🧪 Exercice 6 : IPv6 ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
ping -6 -c 4 2606:4700:4700::1111
# macOS : ping6 -c 4 2606:4700:4700::1111

```

**Questions**

1. Votre connexion supporte-t-elle IPv6 ?
2. Comparez la latence IPv4 et IPv6 vers Cloudflare.

---

## 🔍 Diagnostic : arbre de décision

| Symptôme | Cause probable | Piste |
|---|---|---|
| `Name or service not known` | Résolution DNS en échec | Fiche [dig](02-dig.md) |
| `Destination Host Unreachable` | Pas de route ou hôte local injoignable | Vérifier passerelle et masque (`ip route`) |
| `Request timeout` / 100 % de perte | Hôte éteint, ICMP filtré, lien coupé | Tester une autre cible, puis [traceroute](03-traceroute.md) |
| Perte partielle (5 à 30 %) | Congestion, Wi-Fi faible | Comparer filaire, autre heure |
| Latence très variable | Gigue, saturation | Mesurer plus longtemps |

## ✅ Corrigés

<details>
<summary><b>Afficher les réponses</b></summary>

**Exercice 1.** 4 envoyés, 4 reçus si tout va bien. Le TTL (57 ici) est la valeur restante : la valeur initiale est souvent 64 (Linux/macOS), 128 (Windows) ou 255 (équipements réseau). 64 − 57 = 7 routeurs traversés environ.

**Exercice 3.** `ping example.com` résout d'abord le nom. Si l'IP répond mais pas le nom : DNS. Si les deux échouent : connectivité (câble, Wi-Fi, passerelle, pare-feu).

**Exercice 4.** C'est généralement l'adresse privée de la box (`192.168.x.x` ou `10.x.x.x`). Chaque TTL supplémentaire révèle le saut suivant.

**Exercice 5.** Les en-têtes IP (20) et ICMP (8) s'ajoutent aux données. Avec un tunnel, la MTU est plus petite (ex. PPPoE : 1492, donc 1464 octets de données), car le tunnel ajoute ses propres en-têtes.

</details>

## 🤖 Script associé

```bash
./exercices/scripts/ping-diagnostic.sh 1.1.1.1 10

```

➡️ Suite : [📒 Fiche 2 : dig](02-dig.md)
