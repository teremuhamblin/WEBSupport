# 🤝 Contribuer à WebSupport

Merci de votre intérêt pour **WebSupport** ! Ce guide libre sur le fonctionnement d'Internet (🔵 Internet, 🟢 adresses IP, 🟠 DNS, 🔴 serveurs) s'améliore grâce aux contributions de chacun.

## 📑 Sommaire

- [Code de conduite](#-code-de-conduite)
- [Comment contribuer](#-comment-contribuer)
- [Signaler un problème](#-signaler-un-problème)
- [Proposer une modification](#-proposer-une-modification)
- [Guide de style](#-guide-de-style)
- [Messages de commit](#-messages-de-commit)
- [Checklist avant la Pull Request](#-checklist-avant-la-pull-request)
- [Licence des contributions](#-licence-des-contributions)

## 🧑‍🤝‍🧑 Code de conduite

- Soyez respectueux et bienveillant, quel que soit le niveau de chacun.
- Critiquez le contenu, jamais la personne.
- Les débutants sont le public principal du projet : toute question est légitime.

## 💡 Comment contribuer

| Type de contribution | Exemples | Fichiers concernés |
|---|---|---|
| ✏️ Correction | Faute, erreur technique, lien cassé | `docs/`, `README.md` |
| 📚 Contenu | Nouvel exemple, nouvelle section, exercice | `docs/01` à `docs/04` |
| 🖼️ Schéma | Diagramme de paquets, couches TCP/IP, NAT | `assets/` |
| 📖 Glossaire | Définition d'un terme technique | `docs/` |
| 🌍 Traduction | Version anglaise (prévue en v1.0) | voir [`ROADMAP.md`](../ROADMAP.md) |

Les chapitres :

- [`docs/01-internet.md`](../docs/01-internet.md) : réseaux, paquets, TCP/IP
- [`docs/02-adresses-ip.md`](../docs/02-adresses-ip.md) : IPv4, IPv6, CIDR, NAT
- [`docs/03-dns.md`](../docs/03-dns.md) : résolution, enregistrements, sécurité
- [`docs/04-serveurs.md`](../docs/04-serveurs.md) : ports, hébergement, HTTPS

## 🐛 Signaler un problème

Avant d'ouvrir une issue, vérifiez qu'elle n'existe pas déjà. Indiquez :

1. Le **fichier** et la **section** concernés.
2. Ce qui est **faux, flou ou manquant**.
3. Si possible, la **correction proposée** et une **source fiable**.

## 🔀 Proposer une modification

1. 🍴 **Forkez** le dépôt.
2. 📥 Clonez votre fork :

   ```bash
   git clone https://github.com/teremuhamblin/WebSupport.git
   cd WebSupport
   ```

3. 🌿 Créez une branche descriptive :

   ```bash
   git checkout -b docs/dns-ajout-dnssec
   ```

4. ✍️ Faites vos modifications.
5. 💾 Commitez (voir [Messages de commit](#-messages-de-commit)).
6. 📤 Poussez la branche :

   ```bash
   git push origin docs/dns-ajout-dnssec
   ```

7. 🔀 Ouvrez une **Pull Request** vers la branche `main`, avec une description claire de ce qui change et pourquoi.

Préfixes de branche conseillés : `docs/` (contenu), `fix/` (correction), `assets/` (images), `chore/` (maintenance).

## 🎨 Guide de style

**Rédaction**

- Écrivez en **français**, avec un ton simple et pédagogique.
- Une idée par paragraphe, des phrases courtes.
- Définissez chaque terme technique à sa première apparition.
- Donnez un **exemple concret** pour chaque notion importante.
- Citez vos sources pour les affirmations techniques précises.

**Exemples et commandes**

- Utilisez les noms et adresses réservés à la documentation : `exemple.fr`, `203.0.113.10`, `2001:db8::10`.
- **Testez** chaque commande avant de l'ajouter.
- Indiquez le système concerné si la commande diffère (Linux, macOS, Windows).

**Markdown**

- Un seul titre `#` par fichier, puis `##` et `###` sans sauter de niveau.
- Blocs de code avec le langage : ` ```bash `, ` ```text `.
- Liens **relatifs** entre fichiers (par exemple `../docs/03-dns.md`).
- Tableaux pour comparer, listes pour énumérer.

**Images**

- Dossier : `assets/`. Formats : PNG, JPG ou SVG.
- Noms en minuscules avec tirets, sans espaces : `schema-dns-resolution.png`.
- Ajoutez toujours un **texte alternatif** : `![Description](assets/image.png)`.
- Poids raisonnable (idéalement moins de 500 Ko).
- N'ajoutez que des images dont vous détenez les droits.

## 📝 Messages de commit

Format conseillé : `type: description courte à l'impératif`

| Type | Usage |
|---|---|
| `docs` | Contenu des chapitres |
| `fix` | Correction d'erreur |
| `feat` | Nouvelle section ou fonctionnalité |
| `assets` | Ajout ou modification d'images |
| `chore` | Maintenance, configuration |

Exemples :

```text
docs: ajoute la section DNSSEC au chapitre DNS
fix: corrige la plage privée 172.16.0.0/12
assets: ajoute le schéma de fonctionnement du NAT
```

## ✅ Checklist avant la Pull Request

- [ ] Le contenu est exact et relu.
- [ ] Les commandes ont été testées.
- [ ] Les liens et les images s'affichent correctement.
- [ ] L'orthographe est vérifiée.
- [ ] [`CHANGELOG.md`](../CHANGELOG.md) est mis à jour.
- [ ] [`ROADMAP.md`](../ROADMAP.md) est mis à jour si une tâche est terminée.
- [ ] La PR a un titre clair et une description.

## 📄 Licence des contributions

En contribuant, vous acceptez que votre travail soit publié sous la licence **GNU GPL v3.0** du projet (voir [`LICENSE`](../LICENSE)).

---

Retour au [README principal](../README.md) 🌐
