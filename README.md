# OSS Audit Project — Deep Dive into Git

> **Student:** Pratik Kumawat (`24BCE10777`)
> **Course:** Open Source Software (NGMC)
> **Target Software:** Git (Version Control System)
> **License:** GNU General Public License v2

---

## About This Project

This is the capstone project for the Open Source Software course. Rather than a surface-level review, this project is a full, structured audit of **Git** — the tool that underpins virtually all modern open-source collaboration.

The audit covers:

- Why Linus Torvalds built Git in just 11 days, and what problem it solved
- How the GPL v2 license keeps Git permanently free and open
- A head-to-head comparison with corporate tools like Perforce and BitKeeper
- Five custom Bash scripts that automate system checks, permission audits, and more

---

## Folder Structure

```
oss-audit-24BCE10777/
├── scripts/
│   ├── MySystemInfo.sh       # Script 1: Basic system & license report
│   ├── CheckPackage.sh       # Script 2: Verifies if Git is installed
│   ├── FileAuditor.sh        # Script 3: Scans directory sizes & owners
│   ├── SearchLogs.sh         # Script 4: Finds errors/keywords in logs
│   └── CreateManifesto.sh    # Script 5: Interactive philosophy generator
├── report/
│   └── OSS_Git_Audit.pdf     # Final written analysis (12–16 pages)
└── README.md                 # This guide
```

---

## Getting the Scripts Running

All scripts are built to run on any standard Linux environment — Ubuntu, Fedora, or WSL on Windows.

### Step 1 — Set Permissions

Make all scripts executable in one command:

```bash
chmod +x scripts/*.sh
```

### Step 2 — Run the Tools

#### Script 1: System Check

```bash
./scripts/MySystemInfo.sh
```

Displays your kernel version, system uptime, and the licenses covering your installed OS packages.

#### Script 2: Package Inspection

```bash
./scripts/CheckPackage.sh
```

Checks whether Git is installed and prints its version. Uses a `case` statement to explain the "philosophy" behind Git's design decisions.

#### Script 3: Permission Audit

```bash
./scripts/FileAuditor.sh
```

Loops through key system directories to display file ownership, size, and permission flags — useful for identifying misconfigurations.

#### Script 4: Log Search

```bash
sudo ./scripts/SearchLogs.sh /var/log/syslog error
```

Searches system log files for a specified keyword (e.g., `error`, `warning`, `fail`). Run with `sudo` if the target log file requires elevated access.

**Usage:**
```bash
sudo ./scripts/SearchLogs.sh <log_file_path> <search_keyword>
```

#### Script 5: Manifesto Maker

```bash
./scripts/CreateManifesto.sh
```

An interactive script that prompts you with three questions about your open-source philosophy and writes your answers into a formatted `manifesto.txt` file.

---

## Quick Stats: Git at a Glance

| Field | Details |
|---|---|
| **Creator** | Linus Torvalds |
| **First Release** | April 2005 |
| **License** | GNU General Public License v2 |
| **Written In** | C |
| **Origin Story** | Built after the Git community lost free access to the BitKeeper VCS |
| **Current Maintainer** | Junio C Hamano (since 2005) |
| **Repo Hosting** | [git.kernel.org](https://git.kernel.org/pub/scm/git/git.git) |

---

## What the Audit Report Covers

The `OSS_Git_Audit.pdf` is a 12–16 page written analysis structured around these themes:

1. **The Origin Problem** — the BitKeeper dispute and why a new tool was needed
2. **Architecture Overview** — how Git's DAG (directed acyclic graph) model differs from centralized VCS tools
3. **License Analysis** — what GPL v2 permits, restricts, and guarantees for contributors and users
4. **Competitive Comparison** — Git vs. Perforce, Subversion, and BitKeeper on key dimensions
5. **Community & Governance** — how Git's development process itself models open-source best practices
6. **Script Walkthrough** — annotated explanation of each Bash script in this repo

---

## References & Resources

- **GPL v2 License Text** — [gnu.org/licenses/old-licenses/gpl-2.0.html](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html)
- **Bash Scripting Guide** — [linuxcommand.org](http://linuxcommand.org/tlcl.php)
- **The Cathedral and the Bazaar** — Eric S. Raymond ([catb.org](http://www.catb.org/~esr/writings/cathedral-bazaar/))
- **Git Official Documentation** — [git-scm.com/doc](https://git-scm.com/doc)
- **Pro Git Book (free)** — [git-scm.com/book](https://git-scm.com/book/en/v2)

---

## License

This project (scripts and report) is submitted as academic coursework for the Open Source Software course (NGMC).
The software being audited — **Git** — is licensed under the GNU General Public License v2.

---

*Pratik Kumawat · 24BCE10777 · OSS Capstone Audit*
