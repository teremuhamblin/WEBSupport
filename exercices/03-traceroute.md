# 🛰️ Fiche 3 : `traceroute`

![Outil](https://img.shields.io/badge/🧰_Outil-traceroute-orange?style=for-the-badge)
![Protocole](https://img.shields.io/badge/Protocole-UDP%20•%20ICMP%20•%20TCP-orange?style=flat-square)
![Couche](https://img.shields.io/badge/Couche-L3-orange?style=flat-square)
![Durée](https://img.shields.io/badge/⏱️_Durée-30_min-orange?style=flat-square)

> 🔗 Chapitre lié : [01 Internet](../docs/01-internet.md)

## 🎯 Objectifs

- Visualiser les **routeurs traversés** entre vous et une destination.
- Lire les temps par saut et repérer un ralentissement.
- Interpréter les `* * *`.
- Comparer des chemins et des modes de sondage (UDP, ICMP, TCP).

## 📖 Le principe

`traceroute` envoie des paquets avec un **TTL croissant** (1, 2, 3...). Chaque routeur qui détruit un paquet à TTL 0 renvoie un message ICMP « Time Exceeded », ce qui révèle son adresse. C'est exactement le principe de l'exercice 4 de la [fiche ping](01-ping.md).

| Système | Commande |
|---|---|
| 🐧 Linux / 🍎 macOS | `traceroute` |
| 🪟 Windows | `tracert` |
| 🔁 Alternative moderne | `mtr` (ping + traceroute continu) |

---

## 🧪 Exercice 1 : Première trace ![N1](https://img.shields.io/badge/Niveau-1-2da44e?style=flat-square)

```bash
traceroute -n example.com

```

Windows : `tracert -d example.com`

Exemple de sortie (illustratif) :

```text
 1  192.168.1.1     1.2 ms   1.0 ms   1.1 ms
 2  10.20.0.1       8.4 ms   8.1 ms   8.3 ms
 3  * * *
 4  203.0.113.1    14.9 ms  15.2 ms  14.8 ms

```

**Questions**

1. Combien de sauts jusqu'à la destination ?
2. Quel est le premier saut ? Est-ce une adresse privée ?
3. Que signifient les trois temps de chaque ligne ?

## 🧪 Exercice 2 : Maîtriser les options ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
traceroute -n -m 15 -q 1 -w 2 example.com

```

| Option | Rôle |
|---|---|
| `-n` | Pas de résolution DNS inverse (plus rapide) |
| `-m 15` | Maximum de 15 sauts |
| `-q 1` | Une seule sonde par saut |
| `-w 2` | Attente maximale de 2 s par sonde |

**Question :** que change l'option `-n` à la durée de la trace ? Pourquoi ?

## 🧪 Exercice 3 : Interpréter les `* * *` ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

**Questions**

1. Si un saut intermédiaire affiche `* * *` mais que la suite répond, y a-t-il une panne ?
2. Si **tous** les sauts à partir de N sont muets, que peut-on conclure ?

> 💡 Beaucoup de routeurs ne répondent pas aux sondes (limitation ICMP, filtrage) tout en transférant normalement le trafic.

## 🧪 Exercice 4 : Changer de protocole de sonde ![N3](https://img.shields.io/badge/Niveau-3-da3633?style=flat-square)

Par défaut, Linux envoie de l'UDP. Un pare-feu peut bloquer UDP mais laisser passer ICMP ou TCP.

```bash
sudo traceroute -n -I example.com
sudo traceroute -n -T -p 443 example.com

```

**Questions**

1. Obtient-on le même chemin dans les trois modes ?
2. Pourquoi le mode TCP port 443 est-il utile pour tester l'accès à un site web ?

## 🧪 Exercice 5 : Comparer deux destinations ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
traceroute -n 1.1.1.1
traceroute -n example.com

```

**Questions**

1. À partir de quel saut les chemins divergent-ils ?
2. Quels sauts sont communs (votre box, votre FAI) ?

## 🧪 Exercice 6 : Identifier les acteurs ![N3](https://img.shields.io/badge/Niveau-3-da3633?style=flat-square)

Choisissez trois adresses publiques de votre trace et résolvez leur nom inverse :

```bash
dig -x <IP-du-saut> +short

```

**À faire :** repérez dans les noms le FAI, la ville ou un opérateur de transit.

**Bonus avec `mtr` :**

```bash
mtr -rwzc 10 example.com

```

`-z` affiche le numéro de système autonome (AS) de chaque saut : vous voyez les frontières entre réseaux (concept de [BGP](../docs/01-internet.md)).

## 🧪 Exercice 7 : Repérer un ralentissement ![N3](https://img.shields.io/badge/Niveau-3-da3633?style=flat-square)

**Règle de lecture :** un saut lent isolé n'est pas un problème si les sauts suivants sont rapides. Un problème réel se **propage** jusqu'à la destination.

| Observation | Interprétation |
|---|---|
| Saut 5 à 120 ms, saut 6 à 15 ms | Routeur qui répond lentement aux sondes, sans impact |
| Sauts 5 à fin autour de 120 ms | Latence réelle à partir du saut 5 (distance ou congestion) |
| Brusque bond de 20 ms à 90+ ms | Probable lien long (intercontinental, satellite) |

---

## 🔍 Diagnostic : méthode en 4 étapes

1. 🏠 **Premier saut en échec ?** Problème local (câble, Wi-Fi, box).
2. 🌐 **Coupure après la box ?** Problème côté FAI.
3. 🔀 **Coupure au milieu ?** Problème de transit : vérifier un autre chemin ou signaler à l'opérateur.
4. 🎯 **Seule la destination muette ?** Serveur ou pare-feu : tester avec `nc -zv hôte 443`.

## ✅ Corrigés

<details>
<summary><b>Afficher les réponses</b></summary>

**Exercice 1.** Le premier saut est presque toujours votre box (`192.168.x.x` ou `10.x.x.x`). Les trois temps correspondent aux trois sondes envoyées par saut.

**Exercice 2.** `-n` évite une requête DNS inverse par saut, la trace est donc plus rapide.

**Exercice 3.** 1. Non : le routeur ne répond simplement pas aux sondes. 2. Un filtrage ou une coupure à partir de ce point, ce qui se confirme avec un autre mode de sonde ou un test de port.

**Exercice 4.** Les chemins peuvent différer selon le protocole (équilibrage de charge, filtrage). Le mode TCP/443 ressemble au trafic web réel.

**Exercice 5.** Les premiers sauts (box, FAI) sont communs, puis les chemins divergent selon l'opérateur de la destination.

</details>

## 🤖 Script associé

```bash
./exercices/scripts/traceroute-diagnostic.sh example.com

```

⬅️ Retour : [🧪 Index des exercices](README.md)
