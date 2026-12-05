# Research on Patient Record Data in the NHS

## The NHS App

The NHS App is a thin front-end and holds almost no data itself. It renders data fetched live from other systems (GP systems via GP Connect, and national services on the Spine) behind an NHS login. Patients see a subset.

### Primary care data (GP systems)

NHS England Digital lists the patient-visible sections as:

| Section in App | What it shows |
|---|---|
| Prescriptions | "Medicines record" — items prescribed, prescription type |
| Appointments | "Appointment notes and other updates" — consultation notes and events |
| Test results | Some GP- and hospital-ordered results, with graphs over time |
| Health conditions | Allergies, adverse reactions, health conditions (depends on clinical system) |
| Documents | Uploaded/pushed documents, plus hospital letters |

Practices must give access to **new** information "as it is added" — "This applies to future (prospective) record entries and not historic data." Practices also "choose what patients can see in their health record and set how far back patients can view their record."

Sources:
  - [GP health records in the App — NHS England Digital](https://digital.nhs.uk/services/nhs-app/nhs-app-features/gp-health-records-in-the-app)

GP records come from each practice's clinical system (EMIS Web or SystmOne, ~99% of the market), accessed through GP Connect.

Sources:
  - [Spine — NHS England Digital](https://digital.nhs.uk/services/spine)

### Secondary care (hospital systems)

**Documents.** Documents from hospitals and specialists can be viewed in the App: Documents → Hospital documents.

Sources:
  - [Viewing documents — NHS App help, NHS.uk](https://www.nhs.uk/nhs-app/help/documents/)

**Appointments, referrals and waiting lists.** These come from the NHS e-Referral Service and the Patient Care Aggregator.

Sources:
  - [Hospital and specialist appointments in the NHS App — NHS England Digital](https://digital.nhs.uk/services/nhs-app/nhs-app-features/hospital-referrals-and-appointments-in-the-nhs-app)

**The hospital clinical record itself (the EPR)** is generally *not* in the App. Access "varies by Trust. Contact the [trust]".

Sources:
  - [West and North London ICB — Accessing your NHS health record](https://www.westandnorthlondon.icb.nhs.uk/how-we-are-run/your-information-feedback-and-your-rights/accessing-your-nhs-health-record)

**Local patient portals.** Where trusts do offer record access, it is usually a separate local patient portal (e.g. Gloucestershire Hospitals), not the NHS App.

Sources:
  - [Gloucestershire Hospitals — Patient Portal](https://www.gloshospitals.nhs.uk/your-visit/patient-portal/what-does-the-patient-portal-do/)

### National data (the Spine)

The Spine "provides a hosting platform for critical national services, including: Electronic Prescription Service (EPS), Personal Demographics Service (PDS), GP Connect, National Care Records Service (NCRS), Summary Care Record (SCR)".

Sources:
  - [Spine — NHS England Digital](https://digital.nhs.uk/services/spine)

## The Single Patient Record (SPR) initiative

The SPR is the intended fix for the per-controller gap above. "From 2028, we expect people to start viewing their SPR data through the NHS App."

Sources:
  - [NHS England — Single Patient Record](https://www.england.nhs.uk/digitaltechnology/the-single-patient-record/)
  - [Health Bill: single patient record fact sheet — GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)
  - [The King's Fund — The single patient record explained, 4 Aug 2026](https://www.kingsfund.org.uk/insight-and-analysis/long-reads/the-single-patient-record-explained-what-could-it-mean-for-patients-and-the-health-and-care-system)

## Patients' rights to access their data

Each patient has a right to see their data, but it is a right against *each organisation separately* (per controller), it is subject to exemptions, and it is a right to a *copy on request*, not to *digital, continuous access*.

**The right exists.** "You have a legal right to ask for a copy of the personal information a health and care organisation holds about you."

Sources:
  - [Subject access requests (SAR) guidance for patients — NHS England Digital](https://digital.nhs.uk/data-and-information/information-governance/guidance/subject-access-requests/guidance-for-patients-and-service-users)

**Legal basis.** It derives from the UK GDPR right of access (Article 15) plus the Data Protection Act 2018.

Sources:
  - [NHS England — Subject access requests (SAR)](https://www.england.nhs.uk/long-read/subject-access-requests-sar/)
  - [ICO — Right of access: health information](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/right-of-access/health-information/)

**Practical terms.** Normally free, one calendar month to respond, extendable by two further months for complex requests.

Sources:
  - [ICO — Getting copies of your information (SAR)](https://ico.org.uk/for-the-public/getting-copies-of-your-information-subject-access-request)
  - [Ashfords — DUAA changes for DSARs, 17 Feb 2026](https://www.ashfords.co.uk/insights/articles/the-data-use-and-access-act-changes-for-data-subject-access-requests)

**Exemptions.** The Information Commissioner's Office (ICO) confirms an exemption where disclosure "would likely cause serious harm to the physical or mental health of any person" (the **serious harm test**, only available to health professionals / those under their direction), plus rules on third-party information (e.g. family members), court-processed information, and information given in expectation of non-disclosure.

Sources:
  - [ICO — Health information](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/right-of-access/health-information/)

**The Data (Use and Access) Act 2025.** It wrote the "reasonable and proportionate" search standard into statute, so controllers are "not required to conduct an exhaustive search", and created a legal professional privilege exemption.

Sources:
  - [Ashfords — DUAA changes for DSARs, 17 Feb 2026](https://www.ashfords.co.uk/insights/articles/the-data-use-and-access-act-changes-for-data-subject-access-requests)
  - [GOV.UK — DUAA 2025 data protection changes](https://www.gov.uk/government/guidance/data-use-and-access-act-2025-data-protection-and-privacy-changes)
  - [ICO — A guide to subject access, updated 16 July 2026](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/subject-access-requests/a-guide-to-subject-access/)

### Where the default-on digital right does and does not reach

**GP practices** are contractually required to give patients online access to **new (prospective)** coded record information, under **regulation 71ZA** of the GP Contracts Regulations 2015 (inserted by the 2023 amendment, effective 31 October 2023 and 15 May 2023 triggers).

Sources:
  - [Regulation 71ZA — openlegislation transcription](https://openlegislation.uk/national-health-service-general-medical-services-contracts-regulations-2015/regulation-71ZA)
  - [Regulation 71ZA — legislation.gov.uk](https://www.legislation.gov.uk/uksi/2015/1862/regulation/71ZA)
  - [NHS England — Online access to new GP health record information](https://www.england.nhs.uk/long-read/online-access-to-new-gp-health-record-information/)
  - [NHS England Digital — Access to patient records through the NHS App](https://digital.nhs.uk/data-and-information/information-governance/guidance/access-to-patient-records-through-the-nhs-app)

**Historic GP entries** are *not* covered by that default. They fall back to being a SAR.

**Hospital records** have no equivalent default-on obligation identified. Access is ad hoc, trust-by-trust (see *The NHS App*).

**Parliament's own researchers** describe the resulting landscape as one of legal rights plus "plans to improve data sharing in the NHS in England" — i.e. work in progress.

Sources:
  - [House of Commons Library — Patient health records: access, sharing and confidentiality, 28 July 2025](https://commonslibrary.parliament.uk/research-briefings/sn07103/)
  - [House of Commons Library — Accessing and sharing health records FAQs](https://commonslibrary.parliament.uk/research-briefings/cbp-10686/)

## Major systems holding patient data today

### National platforms

| System | What it holds | Age | Scale |
|---|---|---|---|
| **NHS Spine (Spine ii)** | Messaging backbone; hosts EPS, PDS, SCR, GP Connect, NCRS, MESH, e-RS | Live since **August 2014**; moved to cloud, all physical data centres decommissioned **Jan 2024** | **44,000+ systems, 26,000 organisations**; **1.3 billion messages/month ≈ 43 million/day**; "platinum service" 24/7 |
| **PDS** | Demographics, NHS Number | Long-standing | National |
| **EPS** | Prescriptions | 2000s– | National (~all pharmacies) |
| **SCR** | Medications/allergies summary | 2000s | National |
| **NCRS** | National care records view | 2010s– | National |
| **NHS App** | Front-end only | 2019– | User count not verified |
| **NHS FDP** | Operational analytics platform | Awarded Dec 2023 | £182.2m contract, Palantir |

Sources:
  - [Spine — NHS England Digital](https://digital.nhs.uk/services/spine)
  - [Digital Health News — NHS data centres fully decommissioned, 4 Jan 2024](https://www.digitalhealth.net/2024/01/nhs-data-centres-now-fully-decommissioned-following-spine-move-to-cloud/)
  - [Data Centre Dynamics — NHS decommissions data centres after cloud migration](https://www.datacenterdynamics.com/en/news/uks-nhs-decommissions-data-centers-after-cloud-migration/)
  - [Contracts Finder — Federated Data Platform and Associated Services award notice](https://www.contractsfinder.service.gov.uk/Notice/0f8a65b5-23a2-4294-abb1-a7fd8efb3ad0)

### Primary care — the biggest single store of patient data by volume

| System | Vendor | Share | Notes |
|---|---|---|---|
| **EMIS Web** | Optum (UnitedHealth), UK arm now branded **Enlivio Health EMIS** in the 6B register | **~3 in 5 of 6,215 practices (~3,700)** | EMIS founded 1987; Web platform 2010s |
| **SystmOne** | TPP (The Phoenix Partnership, Leeds), founded **1997** | **~2 in 5 (~2,500)** | Single central database; **7,000+ orgs, 50.2m records**; also community, MH, prisons, 111, hospice |
| **Vision** | Cegedim | Residual/declining | Once the third major |
| **Medicus Health** | Medicus | New (TIF-approved **June 2025**) | 4 sites / 42,000 patients at approval |

Sources:
  - [GPonline — 'New generation' IT system approved for rollout to GP practices, 26 June 2025](https://www.gponline.com/new-generation-system-approved-rollout-gp-practices/article/1923366)
  - [GPonline — EMIS and SystmOne dominance a 'barrier to change', 12 June 2025](https://www.gponline.com/emis-systmone-dominance-gp-barrier-change-says-government-advisor/article/1921528)
  - [TPP corporate site — UK figures](https://tpp-asia.com/enterprise)
  - [NHS Tech Register — most commonly used EPRs](https://nhs-tech.6b.health/lists)

So ~3,700 + ~2,500 instances hold near-complete longitudinal records for essentially the whole population, whereas 214 trusts hold episodic records. And GP data is the *only* data with a contractual default-on route to patients (reg 71ZA).

### Secondary care — EPRs by trust count, type and vintage

| Product | Trusts | Type concentration | Vintage / notes |
|---|---:|---|---|
| **Oracle Health / Cerner Millennium** | 41 | Acute | US; Millennium 1990s; NPfIT-era supplier |
| **Access Rio** | 26 | Mental health / community | UK; the standard MH/community system |
| **TPP SystmOne** | 24 | Community, MH, specialist | 1997; cloud/SaaS from the start |
| **Epic** | 18 | Large acute, specialist, children's | US; NHS entry via Cambridge (2014), GOSH (2017); big-bang deployments |
| **System C (CareFlow)** | 17 | Acute, integrated care | UK (McKesson lineage) |
| **Nervecentre** | 13 | Acute | UK; started as ED/ePMA, expanded to EPR |
| **MEDITECH Expanse** | 11 | Acute, children's | US; newer NHS entrant |
| **Altera (Allscripts) Sunrise** | 11 | Acute | US |
| **Dedalus Lorenzo** | 8 | Acute | **NPfIT-era (2002–2011)**; famously delayed; Dedalus announced it would "cease offering" Lorenzo in the UK and switch to ORBIS (**March 2022**) |
| **Bespoke in-house EPRs** | 7 | Specialist, ambulance | PICS, PPM+, eP2, CHARTS, YAS ePR, Clinical Web Portal, UHS EPR |
| **ESO Siren Nova / Ortivus** | 5 | **Ambulance** (ePCR) | Distinct technology class |
| **Alcidion Miya** | 4 | Acute | Patient-flow heritage |
| **Civica Paris** | 4 | MH/community | Formerly InferMed/Paris |
| **Dedalus ORBIS U** | 3 | Acute | Lorenzo's successor |
| **InterSystems TrakCare** | 3 | Specialist | |
| **Cleric EPCR** | 3 | Ambulance | |
| **OneAdvanced CareNotes** | 3 | MH/community | Source lists it under two spellings |
| **Long tail** | 6 | MH/community/specialist/acute | IMS MAXIMS, CareDirector, Harris Flex, Dedalus OneResponse, CGI eCareLogic, EMIS |
| **No EPR** | 2 | — | |
| **Total** | **209** | | |

Sources:
  - [6B — List of EPRs in NHS Trusts in England](https://6b.health/insight/list-of-eprs-in-nhs-trusts-in-england/) (counts derived from the published table)
  - [NHS Tech Register — most commonly used EPRs](https://nhs-tech.6b.health/lists)
  - [Digital Health — Dedalus to replace Lorenzo EPR with Orbis, 3 Mar 2022](https://www.digitalhealth.net/2022/03/dedalus-replace-lorenzo-epr-orbis/)
  - [The Guardian — Leaked report reveals full extent of Lorenzo slippage, 19 June 2008](http://www.theguardian.com/technology/2008/jun/19/software.politics)
  - [Hansard — NHS: ICT, 12 Mar 2008](https://hansard.parliament.uk/commons/2008-03-12/debates/08031267000087/NHSICT)
  - [Future Health Intelligence — Dedalus supplier profile](https://futurehealthintelligence.com/wp-content/uploads/2026/04/dedalus-Supplier-Profile.pdf)
  - [Digital Health — Great Ormond picks Epic, 14 Feb 2017](https://www.digitalhealth.net/2017/02/exclusive-great-ormond-picks-epic/)
  - [Digital Health — Three years on from Cambridge's Epic go-live, 23 Aug 2017](https://www.digitalhealth.net/2017/08/three-years-on-cambridge-epic/)

### The other ~19 categories per trust

Beyond the EPR, every trust runs: **PAS** (patient administration), **TIE** (trust integration engine), **ePMA** (electronic prescribing), **MIS** (maternity), **LIMS** (pathology), **RIS** + **PACS** (radiology), **ED/urgent care**, **patient portal**, **data analytics platform**, **IAM**, **EDMS**, **AVT** (audio-visual/telehealth), **virtual ward / remote monitoring**, **TMS** (theatre management), **e-rostering**, **clinical decision support**, **diagnostic order comms**, **ophthalmology EPR**, plus GP-practice-level document management, digital triage and patient communication.

Sources:
  - [NHS Tech Register — Register](https://nhs-tech.6b.health/register/hsc-trusts)
  - [6B — NHS Tech Register expansion post](https://www.linkedin.com/posts/6b-health_nhstechregister-nhs-digitalhealth-activity-7525437194346336256-vRGB)

### Shared care records

"Some areas of England have made real progress through shared care records… But they only work at a regional level and do not connect nationally, and **they do not give patients direct access to their own information**." The stated target is that "By March 2027, clinicians in England will benefit from improved access to records for at least **80% of patients** through the connection of existing shared care records."

Sources:
  - [Health Bill: single patient record fact sheet — GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)
  - [Future Health Intelligence — English NHS acute EPR annual market report, June 2026](https://futurehealthintelligence.com/wp-content/uploads/2026/07/FHI-EPR-Snapshot-2026.pdf)

## How many systems are there?

### Instances

~44,000 Spine-connected systems overall, comprising ~214 trust-level EPR instances, ~6,215 practice-level instances, plus community/MH/ambulance/hospice/dentistry/optometry instances.

"Spine supports the IT infrastructure for health and social care in England, Wales and Isle of Man, joining together over **44,000 healthcare IT systems in 26,000 organisations**."

Sources:
  - [Spine — NHS England Digital](https://digital.nhs.uk/services/spine)
  - [NHS Spine Portal — NHS England Digital](https://digital.nhs.uk/services/care-identity-service/nhs-spine-portal)
  - [Service catalogue — NHS England Digital](https://digital.nhs.uk/services/service-catalogue/Alphabet/S/Taxonomies/core-infrastructure-and-productivity-tools)

Not all systems are connected to Spine. For example, local departmental tools, spreadsheets, imaging archives and rota systems are all excluded — so 44,000 is a floor, not a total.

Manchester University NHS Foundation Trust had "**over 1000 individual information systems**" across 10 hospitals before its HIVE EPR, and "None of these health information technology systems had the full functionality of an integrated electronic patient record".

Sources:
  - [Burns M — Challenges and successes in implementing an integrated electronic patient record (HIVE) at Manchester University NHS Foundation Trust, *Health Information Management Journal*, 2023 (PDF)](https://mft.nhs.uk/app/uploads/2023/12/burns-2023-challenges-and-successes-in-implementing-an-integrated-electronic-patient-record-hive-at-the-manchester-FINAL-PUBLISHED-PAPER.pdf) — DOI 10.1177/18333583231200417

Hospitals used "21 separate electronic systems to record patient health care", according to Imperial College research — systems that "cannot 'talk' to each other".

Sources:
  - [BBC News — NHS e-health systems 'risk patient safety', 7 Dec 2019](https://www.bbc.co.uk/news/health-50675361)

Staff needed "up to 15 different systems" / logins to do their job (ordering x-rays, lab results, A&E records, rotas).

Sources:
  - [BBC News — 'Outdated' IT leaves NHS staff with 15 different computer logins, 4 Jan 2020](https://www.bbc.co.uk/news/health-50972123)

### Secondary care (trusts)

- **~209–214 EPR instances**, one per trust, drawn from ~36 products. For the supplier-and-vintage breakdown, see *Major systems holding patient data today* above.
- Largest deployments, as counts of trusts (derived from 6B's table): Oracle Health/Cerner 41, Access Rio 26, SystmOne 24, Epic 18, System C 17, Nervecentre 13, MEDITECH Expanse 11, Altera Sunrise 11, Dedalus Lorenzo 8.
- By organisation type: Acute 115, Mental Health 25, Mental Health/Community 25, Community 13, Specialist 11, Ambulance 10, Integrated Care 5, Children's 3, Women's and Children's 1, Women's 1 (total 209).

6B's FOI/news-derived list covers "all **214** NHS Trusts in England and the Electronic Patient Record (EPR) they have implemented (as of February 2026)".

Sources:
  - [6B — List of EPRs in NHS Trusts in England](https://6b.health/insight/list-of-eprs-in-nhs-trusts-in-england/) (counts derived from the published table; 209 usable rows)

**Caveats on these numbers.** 6B self-describes the list as "our best attempt at gathering data from a mix of Freedom Of Information logs and news articles, it might not be completely accurate". It also lists one EPR per trust, though "Sometimes a NHS Trust will be running multiple EPRs", and it records the *incoming* system where a trust has signed a new contract — so it is a snapshot of intent as much as of current state.

Cross-check: an FOI to NHS England found **189 of 208 trusts (91%)** have an active EPR.

Sources:
  - [Building Better Healthcare — 91% of NHS Trusts have an EPR system, 4 Feb 2025](https://buildingbetterhealthcare.com/exclusive-91-of-nhs-trusts-have-an-epr)

Cross-check: **94% of acute trusts** have an EPR, per Future Health Intelligence's market snapshot.

Sources:
  - [Digital Health News — 94% of NHS acute trusts have an EPR in place, 9 May 2025](https://www.digitalhealth.net/2025/05/94-of-nhs-acute-trusts-have-an-epr-in-place-finds-report/)
  - [Future Health Intelligence — English NHS acute EPR annual market report, June 2026](https://futurehealthintelligence.com/wp-content/uploads/2026/07/FHI-EPR-Snapshot-2026.pdf)

The trust total varies by source (209 / 214 / 208 / 203) because of mergers and reconfiguration, so treat any single denominator as approximate.

### Primary care (practices)

**6,215 GP practices** in England. "Around three in five … currently use EMIS IT systems, while around two in five use TPP (SystmOne)". So roughly **~3,700 EMIS instances and ~2,500 SystmOne instances**.

Sources:
  - [GPonline — 'New generation' IT system approved for rollout to GP practices, 26 June 2025](https://www.gponline.com/new-generation-system-approved-rollout-gp-practices/article/1923366)

Market concentration is political: a DHSC strategic advisor called "the duopoly of SystmOne and EMIS … unfit for purpose … a barrier to change".

Sources:
  - [GPonline — EMIS and SystmOne dominance a 'barrier to change', 12 June 2025](https://www.gponline.com/emis-systmone-dominance-gp-barrier-change-says-government-advisor/article/1921528)
  - [British Journal of General Practice — We need to create a competitive market for electronic health record systems](https://bjgp.org/content/75/760/497)

The first new entrant in "the first shake-up of the GP IT market in quarter of a century" — **Medicus Health** — was approved in June 2025 and at that point ran at **4 sites / 42,000 patients**.

Sources:
  - [GPonline — 'New generation' IT system approved for rollout to GP practices, 26 June 2025](https://www.gponline.com/new-generation-system-approved-rollout-gp-practices/article/1923366)

### Community, mental health, and cross-setting

SystmOne is used beyond general practice: TPP claims "**over 7,000 NHS organisations**" and "**50.2 million** electronic health records" (about 70% of the UK population), centrally hosted.

Sources:
  - [TPP corporate site — UK figures](https://tpp-asia.com/enterprise)

Historical corroboration: SystmOne's database passed 20m records in 2011 and ~36m by 2015.

Sources:
  - [Digital Health — TPP SystmOne database holds 20m records, 15 Apr 2011](https://www.digitalhealth.net/2011/04/tpp-systmone-database-holds-20m-records/)
  - [Digital Health — EHI interview: Frank Hester, 12 Jan 2015](https://www.digitalhealth.net/2015/01/ehi-interview-frank-hester/)

### Products vs instances

The unit of the problem is the *instance* and its configuration, not the product.

**~36 distinct EPR products** are in use across English trusts (including bespoke in-house builds). Beyond the EPR, the register tracks **~20 product categories** per trust: `EPR, PAS, TIE, ePMA, MIS, LIMS, RIS, PACS, Emergency Department/Urgent Care, Patient Portal, Data Analytics Platform, Identity and Access Management, EDMS, AVT, Virtual Ward/Remote Monitoring, TMS, E-rostering/Clinical Workforce, Clinical Decision Support, Diagnostic Order Communications, Ophthalmology EPR`. Combining the two gives an order-of-magnitude estimate of **a few hundred distinct products** (≈20 categories × 4–8 products each), deployed ~44,000 times across 26,000 organisations. This is an estimate, not a published count.

Sources:
  - [NHS Tech Register — most commonly used EPRs](https://nhs-tech.6b.health/lists)
  - [NHS Tech Register — Register](https://nhs-tech.6b.health/register/hsc-trusts)

## Obligations of technology providers

Patients' rights run against the **data controller** (the NHS body), not the supplier. Suppliers are typically **processors**. Obligations reach suppliers only *indirectly*, through NHS contracts, framework terms, and mandated information standards.

NHS England publishes guidance on identifying controllers/processors precisely because it is contested and consequential. A supplier processing data on a trust's instructions is a processor; the right of access is owed by the controller.

Sources:
  - [NHS England Digital — Identifying controllers and processors in health and care](https://digital.nhs.uk/data-and-information/information-governance/guidance/identifying-controllers-and-processors-in-health-and-care)

Standard trust–supplier contracts reflect this: "The Trust acts as the Data Controller" and the supplier as processor. So a patient's Article 15 request goes to the practice/trust. The supplier has no freestanding duty to the patient, and cannot lawfully answer as controller.

Sources:
  - [University Hospitals of North Midlands — Data Processing Agreement (example)](https://www.uhnm.nhs.uk/media/j3xhwgkw/q3-20240816-data-processor-agreement-v3-08112022.pdf)

Existing obligations include the following:

| Mechanism | Binds | What it actually requires | Patient access? |
|---|---|---|---|
| **GP Contracts Regs 2015, reg 71ZA** | GP practices (controllers) | Give registered patients online access to **prospective** coded record info; configure clinical systems to allow it | Yes — but indirect and prospective-only |
| **Digital Care Services / GP IT Futures framework (IM1)** | Foundation suppliers (Optum/EMIS, TPP) | Must provide an "interface mechanism" so **third-party suppliers** can read/extract/write GP data | **No** — supplier-to-supplier, via a *Model Interface Licence* |
| **GP Connect compliance & governance** | Consumer systems | Assurance, clinical safety and IG prerequisites before accessing GP data | No — clinician-facing |
| **NHS Standard Contract** (Service Conditions / General Conditions, 2026/27) | Providers (trusts) | Data protection, information provision, service standards | No direct patient-access clause identified |
| **Data Security & Protection Toolkit, Data Security Standard 10** ("Accountable suppliers") | NHS organisations | Must have appropriate contracts with *their* suppliers | No |
| **Section 250 HSCA 2012 information standards (DAPB)** | Anyone processing NHS data | Must implement mandated standards (e.g. UK Core FHIR) | Enables, doesn't entitle |
| **Health Bill / SPR regulations (from 2026)** | TBC | SoS may specify "who can and who must share data with the single patient record", "who can see the data … as well as patients being able to see their own record", and "how the system will be enforced" | **Yes — first direct route** |

Sources:
  - [Regulation 71ZA — openlegislation transcription](https://openlegislation.uk/national-health-service-general-medical-services-contracts-regulations-2015/regulation-71ZA)
  - [NHS England — Online access to new GP health record information](https://www.england.nhs.uk/long-read/online-access-to-new-gp-health-record-information/)
  - [NHS England Digital — IM1 Pairing integration](https://digital.nhs.uk/services/digital-services-for-integrated-care/im1-pairing-integration) — the requirement is for foundation suppliers to give *consumer suppliers* access, gated by a Model Interface Licence; nothing about patients.
  - [NHS England Digital — GP Connect compliance and governance](https://digital.nhs.uk/services/gp-connect/compliance-and-governance)
  - [NHS England — NHS Standard Contract 2026/27, Service Conditions (full length), Jan 2026 (PDF)](https://www.england.nhs.uk/wp-content/uploads/2026/01/03-full-length-service-conditions-2627.pdf)
  - [NHS England — NHS Standard Contract 2026/27, General Conditions (full length), Nov 2025 (PDF)](https://www.england.nhs.uk/wp-content/uploads/2025/11/04-nhssc-26-27-full-length-general-conditions.pdf)
  - [NHS England Digital — DSPT: Your suppliers and contracts (10.1.1–10.3.1)](https://digital.nhs.uk/cyber-and-data-security/guidance-and-resources/data-security-and-protection-toolkit-assessment-guides/guide-10---accountable-suppliers/your-suppliers-and-contracts/)
  - [Health Bill: single patient record fact sheet — GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)

Patient-facing access is a feature (or not) of each product and a choice of each trust. Some trusts run their own portals (Gloucestershire); others offer nothing beyond letters in the App; "Access to hospital records varies by Trust."

Sources:
  - [Gloucestershire Hospitals — Patient Portal](https://www.gloshospitals.nhs.uk/your-visit/patient-portal/what-does-the-patient-portal-do/)
  - [West and North London ICB — Accessing your NHS health record](https://www.westandnorthlondon.icb.nhs.uk/how-we-are-run/your-information-feedback-and-your-rights/accessing-your-nhs-health-record)

Where suppliers *do* hold national-scale data, contractual transparency is contested: NHS England published a **586-page redacted** Palantir FDP contract that "blocks out significant parts of the content, including most of the information under the heading 'protection of personal data'". The FDP contract value is **£182,242,760**.

Sources:
  - [Digital Health News — NHSE publishes heavily redacted Palantir FDP contract, 8 Jan 2024](https://www.digitalhealth.net/2024/01/nhse-publishes-heavily-redacted-palantir-fdp-contract/)
  - [Contracts Finder — Federated Data Platform and Associated Services award notice](https://www.contractsfinder.service.gov.uk/Notice/0f8a65b5-23a2-4294-abb1-a7fd8efb3ad0)
  - [NHS England — NHS Federated Data Platform: contract explainer](https://www.england.nhs.uk/digitaltechnology/nhs-federated-data-platform/security-privacy/contract-explainer/)

## Patient data standards

There are over a hundred published standards, organised in a national directory, with several carrying legal force under s.250 of the Health and Social Care Act 2012. The binding core for records is roughly: **SNOMED CT** (clinical coding), **UK Core FHIR R4** (exchange), **PDS/NHS Number** (identity), **dm+d** (medicines), plus **DSPT** for security.

The **NHS Standards Directory** is a good place to start: "Discover recognised published standards that help data work together for users in health and adult social care within England." There are ~90 topics, including: Access to records; Care records; Coding; Continuity of care; Data definitions and terminologies; Demographics; Electronic Health Record; Health Level 7 (HL7); Interoperability (split into Semantic / Structural / Syntactic / Technical / Organisational / Knowledge / Skills); ISO/TC 215; Messaging; Metadata; Naming and Number; Open; Patient communication; Pharmacy, Medicines and Prescribing; Record; Referrals; Requests, Orders and Observation; Security, Safety and Privacy; Vaccination; W3C; Women's health.

Sources:
  - [NHS Standards Directory — published standards](https://standards.nhs.uk/published-standards)

The main standards relating to records are as follows.

| Standard | Role | Legal basis |
|---|---|---|
| **HL7 FHIR** ("a standard for health care data exchange, published by HL7®") | The modern exchange standard | Listed in NHS Standards Directory |
| **UK Core FHIR Release 4** | The UK profile of FHIR — "Underpins the development, maintenance and publication of the UK Core Fast Healthcare Interoperability Resources (FHIR) standard" | **DAPB4020 Amd 33/2021** — approved by the Data Alliance Partnership Board "under section 250 of the Health and Social Care Act 2012" |
| **HL7 v2** | Legacy messaging — still dominant in practice | Widely deployed |
| **SNOMED CT** | Clinical terminology/coding | National information standard |
| **dm+d** | Dictionary of medicines and devices | National standard |
| **PDS / NHS Number** | Identity and demographics | National service + standard |
| **OPCS-4 / ICD-10** | Secondary-care procedure/diagnosis coding | National standards |
| **GP Connect** | GP data access APIs | National service + assurance regime |
| **BaRS** (Booking and Referral Standard) | Referrals | National standard |
| **NCRS / SCR** | National care records views | National services |
| **MESH** | National messaging | National service |
| **Data Security & Protection Toolkit** | Cyber/IG assurance | Contractual/regulatory |
| **NHS Service Standard point 17** | "Make your service interoperable" | Mandatory for NHS-built services |
| **openEHR** | Clinical modelling approach — used by some NHS organisations/vendors | **Not** a mandated national standard |
| **PRSB record standards** (e.g. About Me) | Record content/care-set models | Published standards |

Sources:
  - [NHS Standards Directory — HL7 FHIR](https://standards.nhs.uk/published-standards/health-level-7-fast-healthcare-interoperability-resources)
  - [NHS Standards Directory — UK Core FHIR Release 4 governance](https://standards.nhs.uk/published-standards/uk-core-fhir-release-4-governance)
  - [Data Alliance Partnership Board — DAPB4020 Amd 33/2021 Specification and Guidance (PDF)](https://digital.nhs.uk/binaries/content/assets/website-assets/isce/4020/4020332021spec.pdf)
  - [HL7 — FHIR specification overview](https://hl7.org/fhir/overview.html)
  - [NHS digital service manual — 17. Make your service interoperable](https://service-manual.nhs.uk/standards-and-technology/service-standard-points/17-make-your-service-interoperable)
  - [NHS England Digital — Information standards for health and care](https://digital.nhs.uk/data-and-information/information-standards/)
  - [NHS England Digital — Standards, collections and NHS Standard Contract required collections](https://digital.nhs.uk/data-and-information/information-standards/governance/latest-activity/standards-and-collections)
  - [NHS England Digital — API and integration catalogue](https://digital.nhs.uk/developer/api-catalogue/Taxonomies/active/Taxonomies/api-standard)
  - [INTEROPen / Ripple Foundation — FHIR and openEHR, Mar 2019 (PDF)](https://www.ripple.foundation/wp-content/uploads/2019/03/INTEROPen-openEHR-and-FHIR.pdf)

The INTEROPen/Ripple paper describes the issue: "Poor interoperability between health and social care applications remains a critical barrier to the effective digitisation of health and social care. Whilst HL7 FHIR is rapidly becoming established as the preferred data exchange standard in the UK, a number of NHS organisations and vendors are deploying applications built [on other approaches]." That was 2019, and the FHIR-vs-everything-else tension is still visible in the 2023 pathways paper.

Sources:
  - [INTEROPen / Ripple Foundation — FHIR and openEHR, Mar 2019 (PDF)](https://www.ripple.foundation/wp-content/uploads/2019/03/INTEROPen-openEHR-and-FHIR.pdf)
  - [Future Healthcare Journal — Pathways to interoperable electronic patient records, Part 2, 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10753212/)

The Health Bill fact sheet now makes "**interoperable by design, so NHS systems work seamlessly together**" an explicit design requirement for the SPR.

Sources:
  - [Health Bill: single patient record fact sheet — GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)

## Summary

**1. The sheer number of systems: ~44,000 deployments of a few hundred products.**
Spine joins 44,000 systems; one trust had 1,000+; hospitals use ~21 for clinical care. The unit of the problem is the *instance* and its configuration, not the product.

Sources:
  - [Spine — NHS England Digital](https://digital.nhs.uk/services/spine)
  - [Burns M — HIVE EPR at Manchester University NHS Foundation Trust, 2023 (PDF)](https://mft.nhs.uk/app/uploads/2023/12/burns-2023-challenges-and-successes-in-implementing-an-integrated-electronic-patient-record-hive-at-the-manchester-FINAL-PUBLISHED-PAPER.pdf)
  - [BBC News — NHS e-health systems 'risk patient safety', 7 Dec 2019](https://www.bbc.co.uk/news/health-50675361)

**2. Strong legal rights but weak digital access.**
Article 15 gives a free, one-month right to a copy. But default-on digital access exists only for *prospective* GP data, by contract. Historic GP data and all hospital data fall back to SAR-by-email. Right ≠ access.

Sources:
  - [ICO — Right of access: health information](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/right-of-access/health-information/)
  - [Regulation 71ZA — openlegislation transcription](https://openlegislation.uk/national-health-service-general-medical-services-contracts-regulations-2015/regulation-71ZA)

**3. Access rights are per-controller, so "my record" doesn't exist as a legal object.**
The patient's right is against each of up to 26,000 organisations. The Health Bill fact sheet admits: "health and care information is fragmented… patients are left to fill in the gaps".

Sources:
  - [Health Bill: single patient record fact sheet — GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)
  - [Spine — NHS England Digital](https://digital.nhs.uk/services/spine)

**4. Suppliers are processors, so there is no patient-facing duty to design for patients.**
The obligations are supplier-to-supplier (IM1's Model Interface Licence), clinician-facing (GP Connect), or organisational (DSPT). Patient access is a *sold feature*, not a *contractual requirement*. The Health Bill's power to specify "who can see the data … as well as patients being able to see their own record" attempts to invert this.

Sources:
  - [NHS England Digital — IM1 Pairing integration](https://digital.nhs.uk/services/digital-services-for-integrated-care/im1-pairing-integration)
  - [NHS England Digital — GP Connect compliance and governance](https://digital.nhs.uk/services/gp-connect/compliance-and-governance)
  - [NHS England Digital — DSPT: Your suppliers and contracts](https://digital.nhs.uk/cyber-and-data-security/guidance-and-resources/data-security-and-protection-toolkit-assessment-guides/guide-10---accountable-suppliers/your-suppliers-and-contracts/)
  - [Health Bill: single patient record fact sheet — GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)

**5. Standards are abundant; adoption is uneven and legally fragmented.**
100+ standards in the directory, with a genuinely binding tier (DAPB4020 UK Core FHIR under s.250 HSCA 2012). But FHIR coexists with HL7 v2 and proprietary interfaces, and INTEROPen's 2019 warning about vendors "deploying applications built [on other approaches]" still holds. Note that the SPR is being specified as "interoperable by design" — i.e. as a new requirement, not a description of the status quo.

Sources:
  - [NHS Standards Directory — published standards](https://standards.nhs.uk/published-standards)
  - [Data Alliance Partnership Board — DAPB4020 Amd 33/2021 (PDF)](https://digital.nhs.uk/binaries/content/assets/website-assets/isce/4020/4020332021spec.pdf)
  - [INTEROPen / Ripple Foundation — FHIR and openEHR, Mar 2019 (PDF)](https://www.ripple.foundation/wp-content/uploads/2019/03/INTEROPen-openEHR-and-FHIR.pdf)

**6. Commercial confidentiality blocks scrutiny.**
The FDP contract is published 586 pages long, heavily redacted, including "most of the information under the heading 'protection of personal data'".

Sources:
  - [Digital Health News — NHSE publishes heavily redacted Palantir FDP contract, 8 Jan 2024](https://www.digitalhealth.net/2024/01/nhse-publishes-heavily-redacted-palantir-fdp-contract/)

**7. Legacy decommissioning is a live clinical risk.**
MFT's migration from ~1,000 systems had to preserve "access to the clinical history and ongoing operational reporting" during transition. Every consolidation event risks losing some or all of the longitudinal patient records.

Sources:
  - [Burns M — HIVE EPR at Manchester University NHS Foundation Trust, 2023 (PDF)](https://mft.nhs.uk/app/uploads/2023/12/burns-2023-challenges-and-successes-in-implementing-an-integrated-electronic-patient-record-hive-at-the-manchester-FINAL-PUBLISHED-PAPER.pdf)

**8. The timeline is long and staged, so the current state persists for years.**
2027: 80% of patients' records connected for clinicians via shared care records. 2028: patients view a *core set* in the App. 2030: "the whole population of England will have access to the full range of data".

Sources:
  - [Health Bill: single patient record fact sheet — GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)
