# 📒 Fiche 2 : `dig`

![Outil](https://img.shields.io/badge/🧰_Outil-dig-orange?style=for-the-badge)
![Protocole](https://img.shields.io/badge/Protocole-DNS-orange?style=flat-square)
![Couche](https://img.shields.io/badge/Couche-L7-orange?style=flat-square)
![Durée](https://img.shields.io/badge/⏱️_Durée-45_min-orange?style=flat-square)

> 🔗 Chapitre lié : [03 DNS](../docs/03-dns.md)

## 🎯 Objectifs

- Interroger le DNS et **lire une réponse complète**.
- Manipuler les types d'enregistrements : `A`, `AAAA`, `MX`, `NS`, `TXT`, `SOA`.
- Comparer des **résolveurs** et observer le **cache** et le **TTL**.
- Suivre la résolution de la racine à l'autoritaire avec `+trace`.
- Reconnaître `NXDOMAIN` et la validation DNSSEC.

## 📖 Le principe

`dig` envoie une requête DNS et affiche la réponse brute, sans interprétation. C'est l'outil de référence pour diagnostiquer le DNS.

```text
dig [@résolveur] nom [type] [options]

```

---

## 🧪 Exercice 1 : La réponse la plus courte ![N1](https://img.shields.io/badge/Niveau-1-2da44e?style=flat-square)

```bash
dig example.com A +short

```

**Question :** quelle adresse IPv4 obtenez-vous ? Est-elle identique à celle de vos camarades ou d'un autre réseau ?

## 🧪 Exercice 2 : Lire une réponse complète ![N1](https://img.shields.io/badge/Niveau-1-2da44e?style=flat-square)

```bash
dig example.com A

```

Exemple de structure (illustratif) :

```text
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 4242
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 1

;; QUESTION SECTION:
;example.com.            IN  A

;; ANSWER SECTION:
example.com.     3600    IN  A   203.0.113.10

;; Query time: 18 msec
;; SERVER: 192.168.1.1#53(192.168.1.1)

```

**Questions**

1. Quel est le `status` ? Que signifie `NOERROR` ?
2. Que représente le nombre `3600` ?
3. Quel serveur a répondu (`SERVER`) ?
4. À quoi servent les flags `qr`, `rd`, `ra` ?

## 🧪 Exercice 3 : Les types d'enregistrements ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
dig example.com AAAA +short
dig example.com MX +short
dig example.com NS +short
dig example.com TXT +short
dig example.com SOA +short

```

**Questions**

1. Le domaine a-t-il une IPv6 ?
2. Reçoit-il du courrier (MX) ? Avec quelle priorité ?
3. Quels sont ses serveurs de noms ?
4. Que contient le TXT (SPF, vérifications...) ?

## 🧪 Exercice 4 : Comparer les résolveurs ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
dig @1.1.1.1 example.com A +noall +answer +stats
dig @9.9.9.9 example.com A +noall +answer +stats
dig @8.8.8.8 example.com A +noall +answer +stats

```

**Questions**

1. Les réponses sont-elles identiques ?
2. Quel résolveur répond le plus vite (`Query time`) ?
3. Pourquoi pourrait-on obtenir des IP différentes pour un même nom ? (indice : CDN, géolocalisation)

## 🧪 Exercice 5 : Cache et TTL ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
dig @1.1.1.1 example.com A +noall +answer
sleep 10
dig @1.1.1.1 example.com A +noall +answer

```

**Résultat attendu :** le TTL de la deuxième réponse est **plus petit** d'environ 10 secondes, car la réponse vient du cache du résolveur.

**Questions**

1. Pourquoi le TTL diminue-t-il ?
2. Que se passe-t-il quand il atteint 0 ?
3. Pourquoi baisser le TTL avant une migration de serveur ?

## 🧪 Exercice 6 : Suivre la résolution ![N3](https://img.shields.io/badge/Niveau-3-da3633?style=flat-square)

```bash
dig +trace example.com

```

**Résultat attendu :** la racine (`.`), puis les serveurs du TLD (`.com`), puis les serveurs autoritaires du domaine, puis la réponse finale.

**Questions**

1. Combien d'étapes distinguez-vous ?
2. Quelle étape fournit l'adresse IP finale ?
3. Comment cela correspond-il au schéma de [`assets/schema-dns-resolution.png`](../assets/schema-dns-resolution.png) ?

## 🧪 Exercice 7 : Résolution inverse ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
dig -x 1.1.1.1 +short

```

**Question :** quel nom est associé à cette IP ? (Enregistrement `PTR`.)

## 🧪 Exercice 8 : Provoquer un NXDOMAIN ![N2](https://img.shields.io/badge/Niveau-2-f0883e?style=flat-square)

```bash
dig nexiste-pas.example.com A

```

**Résultat attendu :** `status: NXDOMAIN`, aucune section ANSWER.

**Questions**

1. Quelle différence entre `NXDOMAIN` (le nom n'existe pas) et `NOERROR` avec réponse vide (le nom existe, mais pas ce type) ?
2. Que signifierait un `SERVFAIL` ?

## 🧪 Exercice 9 : DNSSEC ![N3](https://img.shields.io/badge/Niveau-3-da3633?style=flat-square)

```bash
dig @1.1.1.1 example.com A +dnssec +multi

```

**À repérer :** le flag `ad` (Authenticated Data) dans les flags et la présence d'enregistrements `RRSIG`.

**Questions**

1. Que garantit DNSSEC ? Que ne garantit-il pas (confidentialité) ?
2. Quel mécanisme chiffre la requête elle-même ? (DoT, DoH)

---

## 🔍 Diagnostic : lire le statut

| Statut | Signification | Action |
|---|---|---|
| ✅ `NOERROR` + ANSWER | Résolution réussie | Passer à `ping` ou `curl` |
| ⚠️ `NOERROR` sans ANSWER | Le nom existe, pas ce type | Vérifier le type demandé |
| ❌ `NXDOMAIN` | Le nom n'existe pas | Vérifier l'orthographe et la zone |
| 💥 `SERVFAIL` | Échec côté serveur ou DNSSEC | Tester un autre résolveur, vérifier les NS |
| 🚫 `REFUSED` | Le serveur refuse la requête | Interroger un résolveur autorisé |
| ⏳ `timed out` | Pas de réponse | Réseau, pare-feu, résolveur injoignable |

## ✅ Corrigés

<details>
<summary><b>Afficher les réponses</b></summary>

**Exercice 2.** `NOERROR` : la requête a abouti. `3600` est le TTL en secondes (1 heure). `qr` = c'est une réponse, `rd` = récursion demandée, `ra` = récursion disponible.

**Exercice 4.** Les IP peuvent différer à cause du CDN et du géo-routage. Les temps varient selon la distance et le cache.

**Exercice 5.** Le résolveur décompte le temps restant avant expiration. À 0, l'entrée est supprimée et la prochaine requête interroge à nouveau l'autoritaire. Baisser le TTL avant une migration limite la durée pendant laquelle les anciens résultats restent en cache.

**Exercice 6.** Trois étapes : racine, TLD, autoritaire. L'IP vient de l'autoritaire.

**Exercice 7.** Le `PTR` de `1.1.1.1` pointe vers `one.one.one.one.`.

**Exercice 9.** DNSSEC garantit l'authenticité et l'intégrité des réponses, pas leur confidentialité. DoT et DoH chiffrent le transport.

</details>

## 🤖 Script associé

```bash
./exercices/scripts/dig-diagnostic.sh example.com

```

➡️ Suite : [🛰️ Fiche 3 : traceroute](03-traceroute.md)
