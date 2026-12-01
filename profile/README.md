<p align="center">
  <img src="/assets/hero-banner.svg" alt="JurisAtlas — Official Laws &amp; Court Decisions Inside Your AI Assistant" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Free_%26_Open_Source-MIT-122746?style=flat-square" alt="Free &amp; Open Source (MIT)" />
  <img src="https://img.shields.io/badge/Access-Read--Only-157347?style=flat-square" alt="Read-Only" />
  <img src="https://img.shields.io/badge/API_Keys-None_Required-157347?style=flat-square" alt="No API Keys" />
  <img src="https://img.shields.io/badge/Setup-No_Coding_Required-122746?style=flat-square" alt="No Coding Required" />
  <img src="https://img.shields.io/badge/Reversible-1--Click_Uninstall-334155?style=flat-square" alt="1-Click Uninstall" />
  <img src="https://img.shields.io/badge/Coverage-43_Jurisdictions-8A6523?style=flat-square" alt="43 Jurisdictions" />
</p>

**JurisAtlas connects your desktop AI assistant directly to official national legislation registries and multi-tier court databases across 43 jurisdictions — including the EU, UK, US, Switzerland, all 27 EU Member States, Western Balkans, and Türkiye's full 24-institution legal suite.** Instead of relying on AI memory or guessing legal citations, you can look up enacted statutes, search trial, appellate, and supreme court decisions, and verify every citation against official government portals with direct source links.

> **Prefer a guided web page with zero GitHub clutter?** Visit the friendly front door at **[jurisatlas.github.io](https://jurisatlas.github.io)** — choose your countries, pick your AI app, and get step-by-step setup instructions in under two minutes.

<p align="center">
  <img src="/assets/workflow-demo.svg" alt="Visual example of a lawyer verifying [2024] UKSC 12 in Claude Desktop via JurisAtlas and receiving a VERIFIED_OFFICIAL_RECORD result with a direct official link" width="100%" />
</p>

> [!NOTE]
> **Will this break my computer or read my client files? No.**
> - **Read-only official portals:** Connects only to public government legislation and court websites — never edits external systems and sends zero queries to JurisAtlas servers.
> - **Personal & client files are never touched:** Never reads or alters Word documents, PDFs, matter folders, emails, browser passwords, or Windows/macOS system settings.
> - **Isolated & backed up automatically:** Installs into one isolated tool folder and adds one entry to the AI app you select, automatically saving a timestamped backup before every change.
> - **1-click uninstall anytime:** Remove JurisAtlas cleanly whenever you want from the setup window or Claude Desktop Extensions.
>
> Review the full plain-language security overview in our **[Security & Privacy Policy (SECURITY.md)](https://github.com/jurisatlas/.github/blob/main/SECURITY.md)**.

<p align="center">
  <img src="/assets/safety-architecture.svg" alt="Three-box diagram showing Personal Files Never Touched, isolated from JurisAtlas Local Read-Only Bridge, which connects read-only over HTTPS to Public Official Court and Statute Portals" width="100%" />
</p>

---

### Choose Your Path

- **Lawyers, Judges, Paralegals & Legal Researchers (No Coding):** Continue directly below for the 2-minute visual setup.
- **Engineers, Developers & Law-Firm IT Teams:** **[Jump directly to CLI, Unified MCP & Technical Reference ↓](#for-developers--it-teams)**

---

## Quick Start for Lawyers & Legal Researchers

JurisAtlas now ships as a **Unified Setup (`jurisatlas-mcp`)**: **one lightweight package** where you pick a single country, a regional bundle (*EU + UK + Switzerland*, *DACH*, *Common Law*, *Nordics*, *Western Balkans*, *Türkiye & Europe*), or all 43 jurisdictions — without installing dozens of separate tools or cluttering your AI assistant. *(Selecting **Türkiye** automatically pairs our dedicated 24-module national legal suite, **[`tr-legal-mcp`](https://github.com/jurisatlas/tr-legal-mcp)**.)*

### Option A — 1-File Auto-Downloading Installer (No ZIP Needed — All Desktop AI Apps)

Download a **single installer file** directly from GitHub Releases — **no ZIP extraction needed**. Double-clicking this one file automatically fetches everything required from GitHub in the background and opens the JurisAtlas visual setup window:

<p align="left">
  <a href="https://github.com/jurisatlas/cli/releases/latest/download/Click_Here_To_Install_Windows.bat"><img src="https://img.shields.io/badge/Download_for_Windows-Click__Here__To__Install__Windows.bat-122746?style=for-the-badge" alt="Download Click_Here_To_Install_Windows.bat for Windows" /></a>
  <a href="https://github.com/jurisatlas/cli/releases/latest/download/Click_Here_To_Install_Mac.command"><img src="https://img.shields.io/badge/Download_for_macOS-Click__Here__To__Install__Mac.command-157347?style=for-the-badge" alt="Download Click_Here_To_Install_Mac.command for macOS" /></a>
</p>

1. Click your platform above to download **[`Click_Here_To_Install_Windows.bat`](https://github.com/jurisatlas/cli/releases/latest/download/Click_Here_To_Install_Windows.bat)** (Windows) or **[`Click_Here_To_Install_Mac.command`](https://github.com/jurisatlas/cli/releases/latest/download/Click_Here_To_Install_Mac.command)** (macOS).
2. Double-click the downloaded file — it automatically downloads the latest JurisAtlas installer files from GitHub in the background and opens the visual setup window.
3. Choose your countries or a regional preset, confirm the **auto-detected AI apps** on your computer, and click **Install**.
4. Restart your chosen AI app to begin researching. Re-open the same file anytime to add countries or click **Uninstall / Remove JurisAtlas**.

*(Optional: Prefer the full package archive instead? Download a complete ZIP from **[JurisAtlas Installer Releases](https://github.com/jurisatlas/cli/releases/latest)** or **[`jurisatlas/cli`](https://github.com/jurisatlas/cli)** → **Code → Download ZIP**.)*

<details>
<summary><strong>Seeing a Windows or Mac security popup? (Normal &amp; Safe)</strong></summary>

Because JurisAtlas is a free, community-maintained open-source project without a paid commercial code-signing certificate, Windows and macOS display a standard first-run check when you run an unsigned desktop script. This is expected and safe.

**On Windows (Windows Defender SmartScreen — "Windows protected your PC"):**
1. On the blue SmartScreen prompt, click **More info**.
2. Click **Run anyway** — the single-file installer automatically fetches what it needs from GitHub and opens the visual setup window.

**On macOS (Gatekeeper — "Unidentified developer" or "Apple could not verify"):**
1. Click **Done** or **Cancel** on the initial popup.
2. Open **System Settings → Privacy & Security**, scroll down to the **Security** section, and click **Open Anyway** next to `Click_Here_To_Install_Mac.command`.
3. Confirm with your Mac login password or Touch ID. *(On older macOS versions, you can also Control-click the file and choose **Open**.)*

**Tip for Claude Desktop users:** Use **Option B (`jurisatlas-mcp.mcpb` / `tr-legal-mcp.mcpb`)** below to install directly inside Claude Desktop without running any `.bat` or `.command` scripts at all.

</details>

### Option B — 1-Click `.mcpb` Extensions & Direct MCP Links

- **Claude Desktop (1-Click `.mcpb` Extension):** Download **[`jurisatlas-mcp.mcpb`](https://github.com/jurisatlas/jurisatlas-mcp/releases/latest/download/jurisatlas-mcp.mcpb)** (all 43 jurisdictions) or **[`tr-legal-mcp.mcpb`](https://github.com/jurisatlas/tr-legal-mcp/releases/latest/download/tr-legal-mcp.mcpb)** (full 24-module Türkiye suite), then double-click or drag-and-drop it into **Claude Desktop**, pick your countries, and click **Install**. Manage or uninstall anytime under **Settings → Extensions**.
- **Cursor & VS Code (1-Click Deep Links):** Open **[jurisatlas.github.io](https://jurisatlas.github.io)**, choose your jurisdictions, and click the **1-Click Install in Cursor** or **1-Click Install in VS Code** link — your editor adds JurisAtlas automatically with no manual editing.

#### How to Connect Using an MCP Link

People commonly refer to two different kinds of "MCP links" — here is how each works with JurisAtlas:

1. **Local Desktop MCP Links & Config (Directly from GitHub — Free, Private, Zero Servers):** Desktop apps (**Claude Desktop**, **Cursor**, **VS Code**, **Windsurf**, **Google Antigravity**, **LM Studio**, **Continue.dev**, **Claude Code CLI**, **Gemini CLI**, **OpenAI Codex CLI**) run JurisAtlas directly on your computer straight from GitHub using a 1-click `.mcpb` extension, a Cursor/VS Code deep link on **[jurisatlas.github.io](https://jurisatlas.github.io)**, the 1-file installer above, or the ready-to-paste JSON/TOML snippets in **[Manual Client Configuration Snippets ↓](#manual-client-configuration-snippets)**. No central server sits between you and official court portals.
2. **Live `https://.../mcp` Connector URL (For Claude Web & ChatGPT Connectors):** Browser-only apps (**Claude Web** and **ChatGPT**) cannot launch local desktop programs and require a live public `https://.../mcp` URL instead. Because JurisAtlas runs 100% locally by default with no hosted server, you or your firm's IT team can deploy your own private `https://.../mcp` URL in minutes using the ready-to-deploy **FastMCP Cloud** or **Render** files in [`jurisatlas/jurisatlas-mcp`](https://github.com/jurisatlas/jurisatlas-mcp) — see **[Deploying a Live HTTPS MCP URL ↓](#deploying-a-live-https-mcp-url-fastmcp-cloud--render)**.

### Supported AI Applications

| AI Application | Setup Support |
|:---|:---|
| **Claude Desktop** *(standard & Windows Store MSIX)* | 1-click `.mcpb` extension or 1-file Visual Installer |
| **Cursor** & **VS Code** *(GitHub Copilot, Cline, Roo Code)* | 1-click deep link via [jurisatlas.github.io](https://jurisatlas.github.io) or 1-file Visual Installer |
| **Windsurf**, **Google Antigravity**, **LM Studio**, **Continue.dev** | 1-file Visual Installer (auto-detected) |
| **Claude Code CLI**, **Gemini CLI**, **OpenAI Codex CLI** | 1-file Visual Installer or Terminal Wizard |
| **ChatGPT Web & Claude Web (`claude.ai`)** | Requires a live `https://.../mcp` URL — deploy your own in minutes via **[FastMCP Cloud / Render ↓](#deploying-a-live-https-mcp-url-fastmcp-cloud--render)** *(browser-only apps cannot launch local GitHub desktop tools directly)* |

---

## Try It Right Away (Copy-Paste Legal Prompts)

Once you restart your AI assistant, paste any of these questions directly into a new chat to test live official lookup:

1. **Statute Lookup (European Union / GDPR)**
   > Look up Articles 6 and 17 of the EU General Data Protection Regulation (CELEX:32016R0679) from official EU legislation sources, summarize the lawful bases for processing, and include direct EUR-Lex links.

2. **Tiered Court Precedent Search (Switzerland)**
   > Search Swiss Federal Supreme Court (BGer) and cantonal appellate court decisions interpreting OR Art. 97 on breach of contractual obligations, grouped by court tier with official portal links.

3. **Citation Verification (United Kingdom)**
   > Verify the citation [2024] UKSC 12 against the official UK National Archives case-law registry, confirm whether it is a verified official record, and summarize the court's holding with the official link.

4. **Turkish Case Law & Legislation Lookup (Türkiye — Yargıtay & TBK)**
   > 6098 sayılı Türk Borçlar Kanunu madde 344 kapsamındaki kira tespit davalarına ilişkin güncel Yargıtay Hukuk Genel Kurulu ve 3. Hukuk Dairesi emsal kararlarını bul, esas/karar numaralarıyla özetle.

---

## Supported Jurisdictions (43 Official Legal Systems)

Every supported jurisdiction indexes enacted statutes and judicial decisions across three procedural tiers — **First Instance**, **Intermediate Appellate**, and **Supreme / Constitutional Courts** — and is available both through the unified **[`jurisatlas-mcp`](https://github.com/jurisatlas/jurisatlas-mcp)** setup and as standalone country repositories.

### Regional Overview

| Region | Coverage | Included Jurisdictions |
|:---|:---|:---|
| **Common Law & Supranational** | 5 | United States, European Union & ECHR, United Kingdom, Australia, New Zealand |
| **European Union Member States** | 27 | Austria, Belgium, Bulgaria, Croatia, Cyprus, Czechia, Denmark, Estonia, Finland, France, Germany, Greece, Hungary, Ireland, Italy, Latvia, Lithuania, Luxembourg, Malta, Netherlands, Poland, Portugal, Romania, Slovakia, Slovenia, Spain, Sweden |
| **EFTA & Alpine** | 4 | Switzerland, Norway, Iceland, Liechtenstein |
| **Southeastern Europe, Western Balkans & Türkiye** | 7 | Albania, Bosnia and Herzegovina, Kosovo, Montenegro, North Macedonia, Serbia, **[Türkiye](https://github.com/jurisatlas/tr-legal-mcp)** |
<!-- TURKEY_JURISDICTION_SLOT -->

Expand any region below to inspect its official portals, court hierarchy coverage, and standalone repository links:

<details>
<summary><strong>Common Law &amp; Supranational (5 Jurisdictions)</strong> — UK, US, Australia, New Zealand, EU &amp; ECHR</summary>

| Jurisdiction | Repository | First & Intermediate Appellate Tiers | Courts of Last Resort | Primary Official Portals |
|:---|:---|:---|:---|:---|
| **United Kingdom** | [jurisatlas/uk-legal-mcp](https://github.com/jurisatlas/uk-legal-mcp) | County, Crown, High Court (EWHC), First-tier & Upper Tribunals, Court of Appeal (EWCA Civ/Crim) | UK Supreme Court (UKSC), Judicial Committee of the Privy Council (JCPC) | legislation.gov.uk, caselaw.nationalarchives.gov.uk, judiciary.uk |
| **United States** | [jurisatlas/us-legal-mcp](https://github.com/jurisatlas/us-legal-mcp) | 94 Federal District Courts, Bankruptcy Courts, 13 Federal Circuit Courts of Appeals, State Trial & Appellate Courts | Supreme Court of the United States (SCOTUS), 50 State Supreme Courts | uscode.house.gov, ecfr.gov, courtlistener.com |
| **Australia** | [jurisatlas/au-legal-mcp](https://github.com/jurisatlas/au-legal-mcp) | State District & Magistrates Courts, Federal Court (FCA), State Supreme & Appellate Courts (NSWCA, VSCA, QCA) | High Court of Australia (HCA) | legislation.gov.au, caselaw.nsw.gov.au, hcourt.gov.au |
| **New Zealand** | [jurisatlas/nz-legal-mcp](https://github.com/jurisatlas/nz-legal-mcp) | District Court (NZDC), Employment, Family & Environment Courts, High Court (NZHC), Court of Appeal (NZCA) | Supreme Court of New Zealand (NZSC) | legislation.govt.nz, courtsofnz.govt.nz |
| **European Union & ECHR** | [jurisatlas/eu-legal-mcp](https://github.com/jurisatlas/eu-legal-mcp) | National Referring Courts (Art. 267 TFEU), General Court of the European Union (EGC) | Court of Justice of the EU (CJEU), European Court of Human Rights (ECHR) | publications.europa.eu (CELLAR), curia.europa.eu |

</details>

<details>
<summary><strong>EFTA &amp; Alpine Jurisdictions (4 Jurisdictions)</strong> — Switzerland, Norway, Iceland, Liechtenstein</summary>

| Jurisdiction | Repository | First & Intermediate Appellate Tiers | Courts of Last Resort | Primary Official Portals |
|:---|:---|:---|:---|:---|
| **Switzerland** | [jurisatlas/ch-legal-mcp](https://github.com/jurisatlas/ch-legal-mcp) | District Courts (Bezirksgerichte), 26 Cantonal Appellate Courts (Obergerichte / Kantonsgerichte), Federal Administrative & Criminal Courts (BVGer, BStGer) | Federal Supreme Court (BGer / TF) | fedlex.admin.ch, entscheidsuche.ch, bger.ch |
| **Norway** | [jurisatlas/no-legal-mcp](https://github.com/jurisatlas/no-legal-mcp) | 23 District Courts (Tingretter), 6 Courts of Appeal (Lagmannsretter) | Supreme Court of Norway (Norges Høyesterett) | api.lovdata.no, lovdata.no, domstol.no |
| **Iceland** | [jurisatlas/is-legal-mcp](https://github.com/jurisatlas/is-legal-mcp) | 8 District Courts (Héraðsdómstólar), Court of Appeal (Landsréttur) | Supreme Court of Iceland (Hæstiréttur Íslands) | althingi.is/lagasafn, domstolar.is |
| **Liechtenstein** | [jurisatlas/li-legal-mcp](https://github.com/jurisatlas/li-legal-mcp) | Princely Court of First Instance (Fürstliches Landgericht), Court of Appeal (Fürstliches Obergericht) | Supreme Court (OGH), Constitutional Court (StGH), Administrative Court (VGH) | gesetze.li, gerichtsentscheide.li |

</details>

<details>
<summary><strong>European Union Member States (27 Jurisdictions)</strong> — Austria through Sweden</summary>

| Jurisdiction | Repository | First & Intermediate Appellate Tiers | Courts of Last Resort | Primary Official Portals |
|:---|:---|:---|:---|:---|
| **Austria** | [jurisatlas/at-legal-mcp](https://github.com/jurisatlas/at-legal-mcp) | District & Regional Courts (Bezirksgerichte, Landesgerichte), 4 Higher Regional Courts (OLG Wien, Graz, Linz, Innsbruck), 9 LVwG, BVwG, BFG | Supreme Court (OGH), Constitutional Court (VfGH), Supreme Admin Court (VwGH) | data.bka.gv.at/ris/api/v2.6 |
| **Belgium** | [jurisatlas/be-legal-mcp](https://github.com/jurisatlas/be-legal-mcp) | Courts of First Instance (Tribunaux de première instance / Rechtbanken van eerste aanleg), 5 Courts of Appeal | Court of Cassation, Constitutional Court, Council of State | juportal.be, ejustice.just.fgov.be |
| **Bulgaria** | [jurisatlas/bg-legal-mcp](https://github.com/jurisatlas/bg-legal-mcp) | 113 District Courts (Районни съдилища), 28 Regional & 28 Administrative Courts, 5 Courts of Appeal (Апелативни съдилища) | Supreme Court of Cassation (ВКС), Supreme Admin Court (ВАС), Constitutional Court | legalacts.justice.bg, dv.parliament.bg |
| **Croatia** | [jurisatlas/hr-legal-mcp](https://github.com/jurisatlas/hr-legal-mcp) | Municipal & Commercial Courts (Općinski / Trgovački sudovi), 15 County Courts (Županijski sudovi), High Commercial, Admin & Criminal Courts | Supreme Court (Vrhovni sud RH), Constitutional Court (Ustavni sud RH) | odluke.sudovi.hr, narodne-novine.nn.hr |
| **Cyprus** | [jurisatlas/cy-legal-mcp](https://github.com/jurisatlas/cy-legal-mcp) | 6 District Courts (Επαρχιακά Δικαστήρια), Administrative & Commercial Courts, Court of Appeal (Εφετείο) | Supreme Constitutional Court, Supreme Court of Cyprus | cylaw.org |
| **Czechia** | [jurisatlas/cz-legal-mcp](https://github.com/jurisatlas/cz-legal-mcp) | 86 District Courts (Okresní soudy), 8 Regional Courts (Krajské soudy), 2 High Courts (Vrchní soudy) | Supreme Court (Nejvyšší soud), Supreme Admin Court (NSS), Constitutional Court (Ústavní soud) | rozhodnuti.justice.cz, nsoud.cz, e-sbirka.cz |
| **Denmark** | [jurisatlas/dk-legal-mcp](https://github.com/jurisatlas/dk-legal-mcp) | 24 District Courts (Byretter), Maritime & Commercial High Court, Eastern & Western High Courts (Østre & Vestre Landsret) | Supreme Court of Denmark (Højesteret) | domsdatabasen.dk, retsinformation.dk |
| **Estonia** | [jurisatlas/ee-legal-mcp](https://github.com/jurisatlas/ee-legal-mcp) | 4 County Courts (Maakohtud), 2 Administrative Courts (Halduskohtud), 2 Circuit Courts (Ringkonnakohtud) | Supreme Court of Estonia (Riigikohus) | riigiteataja.ee/kohtulahendid, riigikohus.ee |
| **Finland** | [jurisatlas/fi-legal-mcp](https://github.com/jurisatlas/fi-legal-mcp) | 20 District Courts (Käräjäoikeudet), 6 Administrative Courts (Hallinto-oikeudet), 5 Courts of Appeal (Hovioikeudet) | Supreme Court (Korkein oikeus / KKO), Supreme Admin Court (KHO) | finlex.fi/fi/oikeus |
| **France** | [jurisatlas/fr-legal-mcp](https://github.com/jurisatlas/fr-legal-mcp) | Judicial, Commercial & Administrative Trial Courts, 36 Courts of Appeal (Cours d'appel), 9 Administrative Courts of Appeal (CAA) | Cour de cassation, Conseil d'État, Conseil constitutionnel | courdecassation.fr (Judilibre), legifrance.gouv.fr |
| **Germany** | [jurisatlas/de-legal-mcp](https://github.com/jurisatlas/de-legal-mcp) | Local & Regional Trial Courts (Amtsgerichte, Landgerichte, VG, ArbG, SG, FG), 24 Higher Regional Courts (OLG), OVG/VGH, LAG, LSG | Federal Constitutional Court (BVerfG), BGH, BVerwG, BFH, BAG, BSG | de.openlegaldata.io, rechtsprechung-im-internet.de, gesetze-im-internet.de |
| **Greece** | [jurisatlas/gr-legal-mcp](https://github.com/jurisatlas/gr-legal-mcp) | Courts of First Instance (Πρωτοδικεία), 19 Civil, Criminal & Administrative Courts of Appeal (Εφετεία) | Supreme Civil & Criminal Court (Άρειος Πάγος), Council of State (Συμβούλιο της Επικρατείας) | areiospagos.gr, adjustice.gr, et.gr |
| **Hungary** | [jurisatlas/hu-legal-mcp](https://github.com/jurisatlas/hu-legal-mcp) | 113 District Courts (Járásbíróságok), 20 Regional Courts (Törvényszékek), 5 Regional Courts of Appeal (Ítélőtáblák) | Curia of Hungary (Kúria), Constitutional Court (Alkotmánybíróság) | eakta.birosag.hu, njt.hu |
| **Ireland** | [jurisatlas/ie-legal-mcp](https://github.com/jurisatlas/ie-legal-mcp) | District Court, Circuit Court, High Court of Ireland (IEHC), Court of Appeal (IECA) | Supreme Court of Ireland (IESC) | courts.ie/judgments, irishstatutebook.ie |
| **Italy** | [jurisatlas/it-legal-mcp](https://github.com/jurisatlas/it-legal-mcp) | Ordinary Trial Courts (Tribunali Ordinari), 20 Regional Administrative Courts (TAR), 26 Courts of Appeal (Corti d'Appello) | Corte Suprema di Cassazione, Consiglio di Stato, Corte Costituzionale | italgiure.giustizia.it, giustizia-amministrativa.it, normattiva.it |
| **Latvia** | [jurisatlas/lv-legal-mcp](https://github.com/jurisatlas/lv-legal-mcp) | 9 District & City Courts (Rajona tiesas), Administrative District Court, 5 Regional Courts (Apgabaltiesas) | Supreme Court Senate (Augstākā tiesa), Constitutional Court (Satversmes tiesa) | eli.tiesas.lv, likumi.lv |
| **Lithuania** | [jurisatlas/lt-legal-mcp](https://github.com/jurisatlas/lt-legal-mcp) | 12 District Courts (Apylinkės teismai), 5 Regional Courts (Apygardos teismai), Court of Appeal of Lithuania | Supreme Court (LAT), Supreme Admin Court (LVAT), Constitutional Court | liteko.teismai.lt, e-tar.lt |
| **Luxembourg** | [jurisatlas/lu-legal-mcp](https://github.com/jurisatlas/lu-legal-mcp) | Justices of the Peace (Justices de paix), 2 District Courts (Tribunaux d'arrondissement), Administrative Tribunal, Courts of Appeal | Court of Cassation (Cour de cassation), Constitutional Court | justice.public.lu, legilux.public.lu |
| **Malta** | [jurisatlas/mt-legal-mcp](https://github.com/jurisatlas/mt-legal-mcp) | Court of Magistrates, Civil Court (First Hall, Commercial, Family), Court of Appeal (Qorti tal-Appell) | Constitutional Court of Malta | ecourts.gov.mt, legislation.mt |
| **Netherlands** | [jurisatlas/nl-legal-mcp](https://github.com/jurisatlas/nl-legal-mcp) | 11 District Courts (Rechtbanken), 4 Courts of Appeal (Gerechtshoven), CRvB, CBb | Supreme Court (Hoge Raad der Nederlanden), Council of State (Raad van State) | data.rechtspraak.nl, wetten.overheid.nl |
| **Poland** | [jurisatlas/pl-legal-mcp](https://github.com/jurisatlas/pl-legal-mcp) | 318 District Courts (Sądy Rejonowe), 47 Regional Courts (Sądy Okręgowe), 16 Voivodeship Admin Courts (WSA), 11 Courts of Appeal | Supreme Court (Sąd Najwyższy), Supreme Admin Court (NSA), Constitutional Tribunal | saos.org.pl, orzeczenia.ms.gov.pl, api.sejm.gov.pl |
| **Portugal** | [jurisatlas/pt-legal-mcp](https://github.com/jurisatlas/pt-legal-mcp) | 23 Judicial District Courts (Tribunais de Comarca), Admin & Tax Courts (TAF), 5 Courts of Appeal (Tribunais da Relação), 2 TCA | Supreme Court of Justice (STJ), Supreme Admin Court (STA), Constitutional Court | dgsi.pt, diariodarepublica.pt |
| **Romania** | [jurisatlas/ro-legal-mcp](https://github.com/jurisatlas/ro-legal-mcp) | 176 Local Courts (Judecătorii), 42 County Courts (Tribunale), 15 Courts of Appeal (Curți de Apel) | High Court of Cassation and Justice (ÎCCJ), Constitutional Court (CCR) | rejust.ro, scj.ro, legislatie.just.ro |
| **Slovakia** | [jurisatlas/sk-legal-mcp](https://github.com/jurisatlas/sk-legal-mcp) | District & City Courts (Okresné / Mestské súdy), 3 Administrative Courts, 8 Regional Courts (Krajské súdy) | Supreme Court (Najvyšší súd SR), Supreme Admin Court (NSS SR), Constitutional Court | obcan.justice.sk, slov-lex.sk |
| **Slovenia** | [jurisatlas/si-legal-mcp](https://github.com/jurisatlas/si-legal-mcp) | 44 Local Courts (Okrajna sodišča), 11 District Courts (Okrožna sodišča), 4 Higher Courts (Višja sodišča) | Supreme Court (Vrhovno sodišče RS), Constitutional Court (Ustavno sodišče RS) | sodnapraksa.si, pisrs.si |
| **Spain** | [jurisatlas/es-legal-mcp](https://github.com/jurisatlas/es-legal-mcp) | First Instance, Commercial & Social Courts (Juzgados), 50 Provincial Courts (Audiencias Provinciales), 17 High Courts of Justice (TSJ), Audiencia Nacional | Supreme Court (Tribunal Supremo), Constitutional Court (Tribunal Constitucional) | poderjudicial.es (CENDOJ), boe.es |
| **Sweden** | [jurisatlas/se-legal-mcp](https://github.com/jurisatlas/se-legal-mcp) | 48 District Courts (Tingsrätter), 12 Administrative Courts (Förvaltningsrätter), 6 Courts of Appeal (Hovrätter), 4 Admin Courts of Appeal (Kammarrätter) | Supreme Court (Högsta domstolen / HD), Supreme Admin Court (HFD) | rattspraxis.etjanst.domstol.se, data.riksdagen.se |

</details>

<details>
<summary><strong>Southeastern Europe &amp; Western Balkans (6 Jurisdictions)</strong> — Albania, Bosnia &amp; Herzegovina, Kosovo, Montenegro, North Macedonia, Serbia</summary>

| Jurisdiction | Repository | First & Intermediate Appellate Tiers | Courts of Last Resort | Primary Official Portals |
|:---|:---|:---|:---|:---|
| **Albania** | [jurisatlas/al-legal-mcp](https://github.com/jurisatlas/al-legal-mcp) | 13 First-Instance General Courts, First-Instance Administrative Courts, Courts of Appeal (General & Administrative), Special Anti-Corruption Courts (GJKKO) | Supreme Court (Gjykata e Lartë), Constitutional Court (Gjykata Kushtetuese) | gjykatat.gov.al, gjykataelarte.gov.al, qbz.gov.al |
| **Bosnia and Herzegovina** | [jurisatlas/ba-legal-mcp](https://github.com/jurisatlas/ba-legal-mcp) | 28 FBiH Municipal Courts, 19 RS Basic Courts, all 10 FBiH Cantonal Courts (Kantonalni sudovi), 6 RS District Courts (Okružni sudovi), Brčko Appellate Court | Constitutional Court of BiH (Ustavni sud BiH), Court of BiH (Sud BiH), Supreme Courts of FBiH & RS | sudskapraksa.pravosudje.ba, katsud-*.pravosudje.ba, sluzbenilist.ba |
| **Kosovo** | [jurisatlas/xk-legal-mcp](https://github.com/jurisatlas/xk-legal-mcp) | 7 Basic Courts (Gjykatat Themelore), Commercial Court (Gjykata Komerciale), Court of Appeals (Gjykata e Apelit) | Supreme Court of Kosovo (Gjykata Supreme), Constitutional Court (Gjykata Kushtetuese) | gjyqesori-rks.org/aktgjykimet, gzk.rks-gov.net |
| **Montenegro** | [jurisatlas/me-legal-mcp](https://github.com/jurisatlas/me-legal-mcp) | 15 Basic Courts (Osnovni sudovi), Commercial Court, Higher Courts (Podgorica & Bijelo Polje), Appellate Court & Administrative Court | Supreme Court (Vrhovni sud CG), Constitutional Court (Ustavni sud CG) | sudovi.me/odluke-sudova, sluzbenilist.me |
| **North Macedonia** | [jurisatlas/mk-legal-mcp](https://github.com/jurisatlas/mk-legal-mcp) | 27 Basic Courts (Osnovni sudovi), 4 Appellate Courts (Skopje, Bitola, Gostivar, Štip), Administrative & Higher Administrative Courts | Supreme Court (Vrhoven sud na RSM), Constitutional Court (Ustaven sud na RSM) | sud.mk, vsrm.mk, slvesnik.com.mk |
| **Serbia** | [jurisatlas/rs-legal-mcp](https://github.com/jurisatlas/rs-legal-mcp) | 66 Basic Courts (Osnovni sudovi), 25 Higher Courts (Viši sudovi), 16 Commercial Courts, 4 Appellate Courts (Beograd, Novi Sad, Niš, Kragujevac), Administrative Court | Supreme Court (Vrhovni sud Srbije), Constitutional Court (Ustavni sud Srbije) | pravno-informacioni-sistem.rs, vrhovni.sud.rs, *.ap.sud.rs |

</details>

<details>
<summary><strong>Türkiye — Full 24-Institution National Legal Suite (1 Jurisdiction · 58 Specialized Tools)</strong> — Yargıtay, Danıştay, AYM, UYAP, Mevzuat &amp; 13 Regulatory Authorities</summary>

| Jurisdiction | Repository | First & Intermediate Appellate Tiers | Courts of Last Resort | Primary Official Portals |
|:---|:---|:---|:---|:---|
| **Türkiye** | [jurisatlas/tr-legal-mcp](https://github.com/jurisatlas/tr-legal-mcp) | First-Instance Civil, Commercial, Labor, Family, Consumer, Enforcement, Criminal, Administrative & Tax Courts (UYAP Emsal & Bedesten); Regional Courts of Appeal (BAM) & Regional Administrative Courts (BİM) | Constitutional Court (AYM — Norm Review & Individual Application), Court of Cassation (Yargıtay — Chambers & HGK/CGK), Council of State (Danıştay — Chambers & İDDK/VDDK), Court of Jurisdictional Disputes, Court of Accounts (Sayıştay) & ECtHR (HUDOC) | mevzuat.gov.tr, resmigazete.gov.tr, bedesten.adalet.gov.tr, karararama.yargitay.gov.tr, karararama.danistay.gov.tr, emsal.uyap.gov.tr, kararlarbilgibankasi.anayasa.gov.tr |

**All 24 Turkish Judicial, Legislation & Regulatory Modules Included in [jurisatlas/tr-legal-mcp](https://github.com/jurisatlas/tr-legal-mcp):**

| Category | Count | Official Institutions & Modules |
|:---|:---|:---|
| **Courts & Case Law** | 8 | Yargıtay, Danıştay, Anayasa Mahkemesi (Norm Denetimi & Bireysel Başvuru), UYAP Emsal, UYAP Bedesten Birleşik İçtihat, Uyuşmazlık Mahkemesi, Sayıştay, AİHM (HUDOC) |
| **Legislation & Official Gazette** | 2 | UYAP Mevzuat Bilgi Sistemi (Laws, Regulations, Presidential Decrees, Communiqués & Article Trees), Resmî Gazete (Daily Index & Full Text) |
| **Regulatory & Supervisory Bodies** | 13 | KİK / EKAP, Rekabet Kurumu, KVKK, BDDK, BTK, EPDK, GİB Özelge, HSK, KDK (Ombudsman), Reklam Kurulu, Sigorta Tahkim Komisyonu, SPK, TBB Disiplin Kurulu |
| **Semantic Precedent Search** | 1 | Optional Semantik İçtihat Arama (local or OpenRouter embeddings) |

</details>

---

## Frequently Asked Questions

<details>
<summary><strong>1. Will this break my PC or read my client files?</strong></summary>

No. JurisAtlas runs as a standard user with no administrator privileges and is strictly isolated to one local tool folder plus one entry inside the AI app you choose. It never reads Word documents, PDFs, client folders, emails, or browser passwords, and it automatically saves a timestamped backup before updating any AI app configuration file. See [SECURITY.md](https://github.com/jurisatlas/.github/blob/main/SECURITY.md) for the complete breakdown.

</details>

<details>
<summary><strong>2. Why did Windows or macOS show a security warning?</strong></summary>

Windows SmartScreen and macOS Gatekeeper automatically flag free, community open-source scripts that do not carry an expensive commercial signing certificate. You can follow the step-by-step instructions under *Seeing a Windows or Mac security popup?* above, inspect every line of the source code on GitHub, or — if you use Claude Desktop — install the native `.mcpb` Desktop Extension to skip script warnings altogether.

</details>

<details>
<summary><strong>3. How do I completely uninstall JurisAtlas?</strong></summary>

- **Claude Desktop (`.mcpb`):** Go to **Settings → Extensions → JurisAtlas → Uninstall**.
- **All Other Desktop AI Apps:** Re-open the JurisAtlas visual installer and click **Uninstall / Remove JurisAtlas** (it cleans only JurisAtlas entries after creating a timestamped backup, leaving all your other AI tools intact). You can also delete `%LOCALAPPDATA%\JurisAtlas` (Windows) or `~/.jurisatlas` (macOS/Linux) if you wish to remove the isolated folder.

</details>

<details>
<summary><strong>4. Can my law firm's IT or security team review it first?</strong></summary>

Yes — JurisAtlas is 100% open source under the MIT License. Your IT team can inspect our plain-language [Security & Privacy Policy (SECURITY.md)](https://github.com/jurisatlas/.github/blob/main/SECURITY.md), review the unified server source in [`jurisatlas/jurisatlas-mcp`](https://github.com/jurisatlas/jurisatlas-mcp) and the Türkiye 24-module suite in [`jurisatlas/tr-legal-mcp`](https://github.com/jurisatlas/tr-legal-mcp), and audit every installer line in [`jurisatlas/cli`](https://github.com/jurisatlas/cli), [`install.ps1`](https://github.com/jurisatlas/.github/blob/main/install.ps1), and [`install.sh`](https://github.com/jurisatlas/.github/blob/main/install.sh).

</details>

<details>
<summary><strong>5. Which AI app should I use with JurisAtlas?</strong></summary>

For lawyers and legal researchers who want the simplest zero-code experience, **Claude Desktop** (via 1-click `.mcpb` extension or the 1-file installer) is the easiest starting point. If you already use **Cursor**, **VS Code**, **Windsurf**, **Google Antigravity**, **LM Studio**, **Continue.dev**, or **Codex CLI**, the 1-file installer or deep links on [jurisatlas.github.io](https://jurisatlas.github.io) configure them automatically. If your firm works inside **Claude Web** or **ChatGPT**, your IT team can deploy a private `https://.../mcp` URL using FastMCP Cloud, Render, or Docker (see below).

</details>

> [!IMPORTANT]
> **Legal Notice — Not Legal Advice**
>
> JurisAtlas is an open-source legal research and citation verification aid. It does **not** provide legal advice and does **not** establish an attorney-client relationship. Always verify retrieved statutes and judicial decisions against official government gazettes and primary court publications before relying on them in legal advice or court filings.

---

## For Developers & IT Teams

JurisAtlas v2.0.1 consolidates all 43 jurisdictions into a single FastMCP 2.x multi-jurisdiction server (**[`jurisatlas/jurisatlas-mcp`](https://github.com/jurisatlas/jurisatlas-mcp)**) paired with the dedicated 24-module Turkish legal suite (**[`jurisatlas/tr-legal-mcp`](https://github.com/jurisatlas/tr-legal-mcp)**) and an atomic, auto-detecting setup utility (**[`jurisatlas/cli`](https://github.com/jurisatlas/cli)**), while maintaining all standalone `<cc>-legal-mcp` repositories.

### Unified Multi-Jurisdiction Server (`jurisatlas-mcp`) & Türkiye Suite (`tr-legal-mcp`)

- **1 lightweight Python process, 7 clean tools** (replacing 42+ concurrent `uvx` processes and 250+ duplicate tools that exceed IDE tool budgets and spike RAM usage).
- **Country scoping:** Pass `--countries tr,eu,uk,ch` (or set `JURISATLAS_COUNTRIES=tr,eu,uk,ch`; defaults to `all`) to expose only the jurisdictions your team needs.
- **Türkiye 24-module companion server (`tr-legal-mcp`):** Selecting `tr` (or All 43) in `jurisatlas/cli` automatically configures `jurisatlas/tr-legal-mcp` (58 tools across 8 courts, UYAP Mevzuat, Resmî Gazete, 13 Turkish regulatory bodies, and optional semantic search; also preserves the legacy `yargi-mcp` console entrypoint).

```bash
# Run unified server locally over stdio for selected jurisdictions (no Git required)
uvx --from https://github.com/jurisatlas/jurisatlas-mcp/archive/refs/heads/main.zip jurisatlas-mcp --countries eu,uk,ch

# Run the dedicated 24-module Türkiye legal suite standalone
uvx --from https://github.com/jurisatlas/tr-legal-mcp/archive/refs/heads/main.zip tr-legal-mcp
```

> **100% Local from GitHub (No Hosted Server):** JurisAtlas operates no hosted HTTPS backend by default. All desktop clients fetch directly from GitHub and run locally over `stdio`.

#### Deploying a Live HTTPS MCP URL (FastMCP Cloud & Render)

Need a pasteable `https://.../mcp` connector URL for **Claude Web (`claude.ai`)**, **ChatGPT Connectors**, or a shared law-firm endpoint? [`jurisatlas/jurisatlas-mcp`](https://github.com/jurisatlas/jurisatlas-mcp) ships with ready-to-deploy cloud configs:

- **FastMCP Cloud:** Connect `jurisatlas/jurisatlas-mcp` and set entrypoint `src/jurisatlas_mcp/server.py:mcp`.
- **Render (1-Click Blueprint):** Deploy directly from `render.yaml` (free tier supported) to get a live `https://<your-service>.onrender.com/mcp` URL.
- **Fly.io / Docker:** Deploy with the included `fly.toml` or `Dockerfile` (binds `--transport streamable-http --host 0.0.0.0 --port ${PORT:-8000}`).

```bash
# Self-host over Streamable HTTP locally or behind your organization's TLS reverse proxy
uvx --from https://github.com/jurisatlas/jurisatlas-mcp/archive/refs/heads/main.zip jurisatlas-mcp \
  --countries eu,uk,ch \
  --transport streamable-http \
  --host 0.0.0.0 \
  --port 8000
```

### Interactive Setup Wizard (`jurisatlas/cli`)

Repository: **[https://github.com/jurisatlas/cli](https://github.com/jurisatlas/cli)**

- Auto-detects installed desktop AI clients (including Windows Store / MSIX Claude Desktop and real LM Studio paths), writes VS Code's native `"servers"` schema (`"type": "stdio"`), creates timestamped backups (`*.bak.YYYYMMDD-HHMMSS`), tolerates JSONC comments, and uses atomic file writes.

```bash
# Launch interactive GUI / wizard (defaults to unified jurisatlas-mcp; pairs tr-legal-mcp when tr is selected)
uvx --from https://github.com/jurisatlas/cli/archive/refs/heads/main.zip jurisatlas

# Headless terminal mode, scoped countries, dry-run preview, or clean 1-click uninstall
uvx --from https://github.com/jurisatlas/cli/archive/refs/heads/main.zip jurisatlas --cli --countries tr,eu,uk,ch
uvx --from https://github.com/jurisatlas/cli/archive/refs/heads/main.zip jurisatlas --dry-run --countries eu,de
uvx --from https://github.com/jurisatlas/cli/archive/refs/heads/main.zip jurisatlas --uninstall
```

*(Pass `--mode standalone` if you explicitly prefer individual per-country `<cc>-legal-mcp` server entries.)*

**Bootstrap Scripts (Auto-Install `uv` First — Inspect Source Before Running):**

- **Windows PowerShell** — [Inspect `install.ps1` source](https://github.com/jurisatlas/.github/blob/main/install.ps1):
  ```powershell
  irm https://raw.githubusercontent.com/jurisatlas/.github/main/install.ps1 | iex
  ```
- **macOS / Linux** — [Inspect `install.sh` source](https://github.com/jurisatlas/.github/blob/main/install.sh):
  ```bash
  curl -fsSL https://raw.githubusercontent.com/jurisatlas/.github/main/install.sh | bash
  ```

### Standardized Tool Interface, Native Prompts & Verification Semantics

The unified `jurisatlas-mcp` server exposes **7 standardized tools** (each legal tool accepts a `jurisdiction` code such as `"tr"`, `"uk"`, `"ch"`, `"eu"`, `"de"`, `"us"`):

| Tool | Function |
|:---|:---|
| `list_jurisdictions` | Lists enabled jurisdiction codes, names, and primary official portal domains. |
| `search_legislation` | Queries enacted national statutes, codes, decrees, and official gazette publications. |
| `search_case_law` | Queries national case-law registries and ECLI-indexed judgments. |
| `search_tiered_court_decisions` | Filters jurisprudence by procedural tier (`first_instance`, `appellate_regional`, `supreme_constitutional`) or specific court key (`sub_court`). |
| `list_court_hierarchy` | Returns the complete three-tier judicial structure and official court sub-portal endpoints for the jurisdiction. |
| `get_legal_document_markdown` | Retrieves full statutory or judicial texts and converts them into structured Markdown. |
| `verify_citation` | Cross-references statutory and judicial citations against official registries with strict source-tier verification. |

- **Native `@mcp.prompt` Templates:** Automatically exposes `verify_citations_in_draft`, `research_statute_and_precedent`, and `map_court_hierarchy` in MCP-compatible clients.
- **Honest Citation Verification & Portal Error Transparency:**
  - `VERIFIED_OFFICIAL_RECORD` — Returned **only** when at least one result matches an official portal or API (`source_tier: "official_registry_api"`).
  - `UNCONFIRMED_WEB_MATCH` — Returned when a hit originates solely from open-web archive fallback (`source_tier: "web_search_fallback"`), with an explicit verification notice.
  - `NOT_FOUND` — Returned when no matching record exists; official portal timeouts, rate limits, or HTTP errors are surfaced in structured `warnings` rather than silently collapsed into empty results.

### Manual Client Configuration Snippets

<details>
<summary><strong>Standard <code>mcpServers</code> JSON</strong> (Claude Desktop, Cursor, Windsurf, Antigravity, Gemini CLI, LM Studio, Cline, Roo Code)</summary>

```json
{
  "mcpServers": {
    "jurisatlas": {
      "command": "uvx",
      "args": [
        "--from",
        "https://github.com/jurisatlas/jurisatlas-mcp/archive/refs/heads/main.zip",
        "jurisatlas-mcp",
        "--countries",
        "eu,uk,ch"
      ],
      "env": {
        "PYTHONIOENCODING": "utf-8"
      }
    },
    "tr-legal-mcp": {
      "command": "uvx",
      "args": [
        "--from",
        "https://github.com/jurisatlas/tr-legal-mcp/archive/refs/heads/main.zip",
        "tr-legal-mcp"
      ],
      "env": {
        "PYTHONIOENCODING": "utf-8"
      }
    }
  }
}
```

</details>

<details>
<summary><strong>VS Code <code>Code/User/mcp.json</code></strong> (Native <code>servers</code> Schema)</summary>

```json
{
  "servers": {
    "jurisatlas": {
      "type": "stdio",
      "command": "uvx",
      "args": [
        "--from",
        "https://github.com/jurisatlas/jurisatlas-mcp/archive/refs/heads/main.zip",
        "jurisatlas-mcp",
        "--countries",
        "eu,uk,ch"
      ],
      "env": {
        "PYTHONIOENCODING": "utf-8"
      }
    }
  }
}
```

</details>

<details>
<summary><strong>OpenAI Codex CLI (<code>~/.codex/config.toml</code>) &amp; Standalone Country Override</strong></summary>

```toml
[mcp_servers.jurisatlas]
command = "uvx"
args = ["--from", "https://github.com/jurisatlas/jurisatlas-mcp/archive/refs/heads/main.zip", "jurisatlas-mcp", "--countries", "eu,uk,ch"]
env = { PYTHONIOENCODING = "utf-8" }
```

To pin a single standalone repository instead of the unified server, replace `jurisatlas-mcp` with `<country-code>-legal-mcp` (for example, `ch-legal-mcp` or `tr-legal-mcp`):

```json
{
  "mcpServers": {
    "ch-legal-mcp": {
      "command": "uvx",
      "args": [
        "--from",
        "https://github.com/jurisatlas/ch-legal-mcp/archive/refs/heads/main.zip",
        "ch-legal-mcp"
      ],
      "env": {
        "PYTHONIOENCODING": "utf-8"
      }
    }
  }
}
```

</details>

---

## Security Policy & License

- **Security & Privacy Policy:** [SECURITY.md](https://github.com/jurisatlas/.github/blob/main/SECURITY.md)
- **Web Front Door & Country Picker:** [https://jurisatlas.github.io](https://jurisatlas.github.io)
- **License:** All packages, installers, and documentation in this organization are released under the **MIT License**.
