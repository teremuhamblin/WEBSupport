---

## 📦 Installation des dépendances &nbsp; ![deps](https://img.shields.io/badge/📦_DÉPENDANCES-orange?style=for-the-badge)

![Lecture](https://img.shields.io/badge/📖_Lecture-Aucune_dépendance-orange?style=flat-square)
![Exercices](https://img.shields.io/badge/🧪_Exercices-ping%20•%20dig%20•%20traceroute-orange?style=flat-square)
![Contribution](https://img.shields.io/badge/💻_Contribution-Node%20•%20Python%20•%20shellcheck-orange?style=flat-square)
![Systèmes](https://img.shields.io/badge/🖥️_Systèmes-Linux%20•%20macOS%20•%20WSL-orange?style=flat-square)

Lire le guide ne demande **rien**. Les dépendances ne servent qu'à deux usages : réaliser les exercices et contribuer au dépôt.

### 🧭 Quel profil êtes-vous ?

| Profil | Besoin | Section |
|---|---|:---:|
| 📖 **Lecteur** | Un navigateur ou un éditeur Markdown | Aucune installation |
| 🎓 **Apprenant** | `ping`, `dig`, `traceroute`, `curl`, `nc` | [Outils réseau](#-outils-réseau-pour-les-exercices) |
| 💻 **Contributeur** | Outils de lint, tests et hooks Git | [Outils de développement](#-outils-de-développement) |

### 🧰 Outils réseau pour les exercices

| Outil | Rôle | Obligatoire |
|---|---|:---:|
| 🏓 `ping` | Joignabilité et latence | ✅ |
| 📒 `dig` | Requêtes DNS | ✅ |
| 🛰️ `traceroute` | Chemin des paquets | ✅ |
| 🌐 `curl` | Requêtes HTTP et mesures | ✅ |
| 🚪 `nc` (netcat) | Test de ports | ✅ |
| 📡 `mtr` | Ping et traceroute continus | ➕ Optionnel |
| 🔎 `whois` | Informations sur un domaine ou une IP | ➕ Optionnel |

#### 🐧 Debian / Ubuntu / WSL

```bash
sudo apt update
sudo apt install -y git iputils-ping traceroute dnsutils curl netcat-openbsd mtr-tiny whois

```

#### 🎩 Fedora / RHEL

```bash
sudo dnf install -y git iputils traceroute bind-utils curl nmap-ncat mtr whois

```

#### 🏹 Arch Linux

```bash
sudo pacman -S --needed git iputils traceroute bind curl openbsd-netcat mtr whois

```

#### 🍎 macOS

`ping`, `traceroute`, `dig`, `curl` et `nc` sont fournis par le système. Seul `mtr` est à installer, avec [Homebrew](https://brew.sh) :

```bash
brew install mtr

```

#### 🪟 Windows

Le plus simple est d'utiliser **WSL**, qui permet d'exécuter toutes les commandes du guide telles quelles :

```powershell
wsl --install -d Ubuntu

```

Puis suivez la section Debian / Ubuntu dans le terminal Ubuntu. En natif, utilisez `tracert` et `nslookup` à la place de `traceroute` et `dig` : les exercices sont écrits pour Linux, macOS et WSL.

### 💻 Outils de développement

Ces outils ne concernent que les personnes qui contribuent. Ils reproduisent en local les contrôles de la CI.

| Outil | Version conseillée | Rôle | Commande de contrôle |
|---|:---:|---|---|
| 🟢 Node.js | 20 LTS | Exécute `markdownlint-cli2` | `markdownlint-cli2 "**/*.md"` |
| 🐍 Python | 3.10 ou plus | Exécute `pre-commit` et `yamllint` | `pre-commit run --all-files` |
| 🐚 ShellCheck | récente | Lint des scripts Bash | `shellcheck exercices/scripts/*.sh` |
| 🔗 lychee | récente | Détection des liens morts | `lychee --no-progress "**/*.md"` |
| 📋 yamllint | récente | Validation des YAML | `yamllint .` |
| ⚙️ actionlint | récente | Validation des workflows | `actionlint` |
| 🧮 jq | récente | Validation des badges JSON | `jq . .github/badges/*.json` |
| 🐙 GitHub CLI (`gh`) | optionnel | Issues, milestones, releases | `gh --version` |

#### 🐧 Debian / Ubuntu / WSL

```bash
sudo apt install -y nodejs npm python3 python3-pip pipx shellcheck jq yamllint
pipx ensurepath
pipx install pre-commit
sudo npm install -g markdownlint-cli2
cargo install lychee          # nécessite Rust : https://rustup.rs

```

> 💡 Si la version de Node.js fournie par votre distribution est inférieure à 18, installez la version 20 LTS avec [nvm](https://github.com/nvm-sh/nvm).

#### 🍎 macOS

```bash
brew install node python shellcheck lychee jq yamllint actionlint pre-commit gh
npm install -g markdownlint-cli2

```

#### 🎩 Fedora / 🏹 Arch

```bash
# Fedora
sudo dnf install -y nodejs npm python3-pip pipx ShellCheck jq yamllint
# Arch
sudo pacman -S --needed nodejs npm python-pipx shellcheck jq yamllint

# Commun
pipx install pre-commit
sudo npm install -g markdownlint-cli2
cargo install lychee

```

#### ⚙️ actionlint (Linux)

```bash
bash <(curl -sSfL https://raw.githubusercontent.com/rhysd/actionlint/main/scripts/download-actionlint.bash) 1.7.1
sudo mv actionlint /usr/local/bin/

```

### 🪝 Activer les hooks Git

Après l'installation, activez les contrôles automatiques avant chaque commit :

```bash
pre-commit install
pre-commit run --all-files

```

### ✅ Vérifier votre installation

Collez ce bloc dans un terminal. Il affiche l'état de chaque outil :

```bash
echo "🧰 Outils réseau"
for cmd in git ping traceroute dig curl nc; do
  if command -v "$cmd" >/dev/null 2>&1; then echo "  ✅ $cmd"; else echo "  ❌ $cmd manquant"; fi
done

echo "💻 Outils de développement (optionnels)"
for cmd in node npm python3 pre-commit markdownlint-cli2 shellcheck lychee yamllint actionlint jq gh mtr; do
  if command -v "$cmd" >/dev/null 2>&1; then echo "  ✅ $cmd"; else echo "  ➖ $cmd non installé"; fi
done

```

### 🚑 Dépannage

| Symptôme | Cause probable | Solution |
|---|---|---|
| `dig: command not found` | Paquet DNS absent | Installer `dnsutils` (Debian), `bind-utils` (Fedora) ou `bind` (Arch) |
| `traceroute: command not found` | Paquet absent | Installer `traceroute` |
| `ping: Operation not permitted` | Droits réseau limités (conteneur) | Utiliser une VM, WSL ou exécuter hors conteneur |
| `error: externally-managed-environment` | Installation `pip` globale bloquée | Utiliser `pipx install pre-commit` |
| `lychee: command not found` après `cargo install` | `~/.cargo/bin` absent du `PATH` | Ajouter `export PATH="$HOME/.cargo/bin:$PATH"` à votre shell |
| `markdownlint-cli2: command not found` | Dossier global npm absent du `PATH` | Vérifier `npm config get prefix` et l'ajouter au `PATH` |
| `traceroute` affiche uniquement `* * *` | Pare-feu ou ICMP filtré | Essayer un autre réseau ou `sudo traceroute -T -p 443` |
