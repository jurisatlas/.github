# Security, Privacy & Legal Notice

JurisAtlas is built for **lawyers, judges, legal researchers, and law-firm IT teams** who need verifiable access to official laws and court decisions without compromising client confidentiality or system stability.

Every line of JurisAtlas source code and every installer script is **100% open source under the MIT License** and can be audited before installation.

---

## What JurisAtlas Touches vs. Never Touches

| Category | What JurisAtlas Touches | What JurisAtlas **NEVER** Touches |
|:---|:---|:---|
| **Files & Folders** | **1 isolated local tool folder** (`%LOCALAPPDATA%\JurisAtlas\` on Windows or `~/.jurisatlas/` on macOS/Linux, plus standard `uv` runtime cache). | **Never** reads, indexes, uploads, or modifies Word documents, PDFs, matter folders, Desktop/Documents/Downloads files, or cloud drives (OneDrive, SharePoint, Google Drive, iCloud). |
| **Application Configs** | **1 server entry** inside the specific AI app configuration file(s) you explicitly select (e.g., Claude Desktop, Cursor, VS Code, Windsurf, Google Antigravity, LM Studio, Continue.dev, Codex CLI). | **Never** removes or alters your existing AI settings or other tools. Every configuration write creates an **automatic timestamped backup** (`*.bak.YYYYMMDD-HHMMSS`) and uses atomic file replacement. Unparseable files are preserved untouched rather than overwritten. |
| **System & Credentials** | Runs strictly as a standard user with **no administrator/root privileges** required. | **Never** modifies Windows Registry settings, macOS System Preferences, firewall rules, browser passwords, cookies, emails, or OS Keychain credentials. |
| **Analytics & Accounts** | Zero registration and zero mandatory API keys (only Norway supports an optional user-provided `LOVDATA_API_KEY`). | **Never** collects telemetry, usage analytics, crash beacons, IP logs, or personal identifiers. |

---

## Network Transparency & Data Flow

1. **Read-Only Outbound Queries Only:** JurisAtlas performs read-only HTTPS queries directly from your device to **public, official government legislation registries and court decision portals** (such as `legislation.gov.uk`, `caselaw.nationalarchives.gov.uk`, `publications.europa.eu`, `curia.europa.eu`, `mevzuat.gov.tr`, `resmigazete.gov.tr`, `bedesten.adalet.gov.tr`, `karararama.yargitay.gov.tr`, `emsal.uyap.gov.tr`, `kararlarbilgibankasi.anayasa.gov.tr`, `fedlex.admin.ch`, `data.bka.gv.at`, `legifrance.gouv.fr`, `courtlistener.com`, and official national portals across all 43 supported jurisdictions).
2. **Zero JurisAtlas Cloud Intermediaries (Local Mode):** When installed locally via Claude Desktop `.mcpb`, the desktop installer, or `uvx`, JurisAtlas runs entirely on your machine. **No JurisAtlas server ever sees your legal questions, prompts, or retrieved texts.**
3. **Optional Remote HTTPS Connector Mode (`--transport streamable-http`):** ChatGPT Desktop and Claude Web (`claude.ai`) connect to MCP tools via remote HTTPS connectors rather than local stdio config files. Law firms with strict data-residency requirements should run JurisAtlas locally or self-host the `streamable-http` server inside their own managed infrastructure.
4. **Open-Source Script Inspection:** Before running any bootstrap command, IT teams can inspect every script directly:
   - Windows bootstrap script: [`install.ps1`](https://github.com/jurisatlas/.github/blob/main/install.ps1)
   - macOS / Linux bootstrap script: [`install.sh`](https://github.com/jurisatlas/.github/blob/main/install.sh)
   - Unified server source: [`jurisatlas/jurisatlas-mcp`](https://github.com/jurisatlas/jurisatlas-mcp)
   - Türkiye 24-module national suite: [`jurisatlas/tr-legal-mcp`](https://github.com/jurisatlas/tr-legal-mcp)
   - Interactive installer source: [`jurisatlas/cli`](https://github.com/jurisatlas/cli)

---

## How to Uninstall Cleanly (1 Click)

JurisAtlas is completely reversible at any time:

- **Claude Desktop (`.mcpb` Extension):** Open **Claude Desktop → Settings → Extensions → JurisAtlas → Uninstall**.
- **Visual Installer (Windows & macOS):** Open the JurisAtlas Setup Utility and click **Uninstall / Remove JurisAtlas**.
- **Command Line:**
  ```bash
  uvx --from https://github.com/jurisatlas/cli/archive/refs/heads/main.zip jurisatlas --uninstall
  ```
- **What Uninstall Does:** Automatically creates a timestamped backup of each modified AI client config file, removes **only** JurisAtlas entries while leaving all your other tools untouched, and reports every file cleaned. To also remove the isolated local runtime folder, delete `%LOCALAPPDATA%\JurisAtlas` (Windows) or `~/.jurisatlas` (macOS/Linux).

---

## Why Windows or macOS May Show a First-Run Security Popup

Free, community-maintained open-source installers that do not purchase an expensive commercial code-signing certificate trigger a standard first-run prompt from **Windows Defender SmartScreen** or **macOS Gatekeeper**. This is normal for unsigned scripts and does not indicate malicious behavior:

- **Claude Desktop users** can avoid script popups altogether by installing the native **[`jurisatlas-mcp.mcpb`](https://github.com/jurisatlas/jurisatlas-mcp/releases/latest)** Desktop Extension directly inside Claude Desktop.
- **IT teams** can audit the plain-text source code in GitHub before approving or deploying via `uvx` or internal tooling.

---

## Citation Verification & Legal Notice

> [!IMPORTANT]
> **Research Aid Only — Not Legal Advice**
>
> JurisAtlas is a legal research and citation verification tool. It does **not** constitute legal advice, does **not** create an attorney-client relationship, and must not replace independent legal analysis by a qualified legal professional.
>
> - **Honest Verification Statuses:** Citation verification distinguishes between **`VERIFIED_OFFICIAL_RECORD`** (confirmed directly in an official government or court registry API/portal) and **`UNCONFIRMED_WEB_MATCH`** (matched only through fallback open-web search).
> - **Primary Source Verification:** Official government portals can experience temporary outages, consolidation delays, or incomplete historical coverage. Always confirm statutory text and judicial authority against official government gazettes and primary court publications before citing them in filings or client advice.

---

## Supported Versions

| Component | Supported Versions | Security Updates |
|:---|:---|:---|
| `jurisatlas/jurisatlas-mcp` (Unified Server & `.mcpb`) | `2.x` (`main`) | Active |
| `jurisatlas/tr-legal-mcp` (Türkiye 24-Module Suite & `.mcpb`) | `2.x` (`main`) | Active |
| `jurisatlas/cli` (Setup Wizard & Launchers) | `2.x` (`main`) | Active |
| Standalone Country Repositories (`*-legal-mcp`, 43 repos) | Latest `main` | Active |
| `.github` Bootstrap Scripts (`install.ps1`, `install.sh`) | Latest `main` | Active |

---

## Reporting a Security Vulnerability

We welcome responsible security disclosures from researchers, legal technologists, and law-firm IT teams.

- **Please do NOT report security vulnerabilities in public GitHub Issues.**
- **How to report privately:** Open a **Private Security Advisory** via the GitHub **Security → Advisories → Report a vulnerability** tab on the affected repository (for example, [`jurisatlas/jurisatlas-mcp`](https://github.com/jurisatlas/jurisatlas-mcp/security/advisories/new) or [`jurisatlas/cli`](https://github.com/jurisatlas/cli/security/advisories/new)).
- **What to include:** Affected repository/component, reproduction steps, potential impact, and any suggested remediation.
- **Response commitment:** We aim to acknowledge valid security reports within **72 hours**, provide a remediation plan or patch as quickly as possible, and credit reporters who wish to be acknowledged after a fix is released.
