# Research on Patient Record Data in the NHS

## The NHS app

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

  - Source: [GP health records in the App — NHS England Digital](https://digital.nhs.uk/services/nhs-app/nhs-app-features/gp-health-records-in-the-app)

GP records comes from each practice's clinical system (EMIS Web or SystmOne, ~99% of the market), accessed through GP Connect.

### Secondary care (Hospital systems)

- **Documents** from hospitals and specialists can be viewed in the App: Documents → Hospital documents.
  - Source: [Viewing documents — NHS App help, NHS.uk](https://www.nhs.uk/nhs-app/help/documents/)
- **Appointments, referrals and waiting lists** come from the NHS e-Referral Service and the Patient Care Aggregator.
  - Source: [Hospital and specialist appointments in the NHS App — NHS England Digital](https://digital.nhs.uk/services/nhs-app/nhs-app-features/hospital-referrals-and-appointments-in-the-nhs-app)
- **The hospital clinical record itself** (the EPR) is generally *not* in the App. Access "varies by Trust. Contact the [trust]".
  - Source: [West and North London ICB — Accessing your NHS health record](https://www.westandnorthlondon.icb.nhs.uk/how-we-are-run/your-information-feedback-and-your-rights/accessing-your-nhs-health-record)
- Where trusts do offer record access, it is usually a **separate local patient portal** (e.g. Gloucestershire Hospitals), not the NHS App.

Source: [Gloucestershire Hospitals — Patient Portal](https://www.gloshospitals.nhs.uk/your-visit/patient-portal/what-does-the-patient-portal-do/)

The national data comes from the **Spine**, which "provides a hosting platform for critical national services, including: Electronic Prescription Service (EPS), Personal Demographics Service (PDS), GP Connect, National Care Records Service (NCRS), Summary Care Record (SCR)".

Source: [Spine — NHS England Digital](https://digital.nhs.uk/services/spine)

Hospital records are in each trust's own EPR (Epic, Cerner, etc.), which are typically not exposed to patients at all.

## The Single Patient Record (SPR) initiative

"From 2028, we expect people to start viewing their SPR data through the NHS App."

Sources:
  - [NHS England — Single Patient Record](https://www.england.nhs.uk/digitaltechnology/the-single-patient-record/)
  - [Health Bill: single patient record fact sheet, GOV.UK, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)
  - [The King's Fund — The single patient record explained, 4 Aug 2026](https://www.kingsfund.org.uk/insight-and-analysis/long-reads/the-single-patient-record-explained-what-could-it-mean-for-patients-and-the-health-and-care-system)

## Patient's rights to access their data

Each patient has a right to see their data, but it is a right against *each organisation separately* (per controller), it is subject to exemptions, and it is a right to a *copy on request*, not to *digital, continuous access*.

- "You have a legal right to ask for a copy of the personal information a health and care organisation holds about you."
  - Source: [Subject access requests (SAR) guidance for patients — NHS England Digital](https://digital.nhs.uk/data-and-information/information-governance/guidance/subject-access-requests/guidance-for-patients-and-service-users)
- It derives from the **UK GDPR right of access** (Article 15) plus the Data Protection Act 2018.
  - Sources: [NHS England — Subject access requests (SAR)](https://www.england.nhs.uk/long-read/subject-access-requests-sar/) · [ICO — Right of access: health information](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/right-of-access/health-information/)
- Practical terms: normally **free**, **one calendar month** to respond, extendable by two further months for complex requests.
  - Sources: [ICO — Getting copies of your information (SAR)](https://ico.org.uk/for-the-public/getting-copies-of-your-information-subject-access-request) · [Ashfords — DUAA changes for DSARs, 17 Feb 2026](https://www.ashfords.co.uk/insights/articles/the-data-use-and-access-act-changes-for-data-subject-access-requests)

The Information Commissioner's Office (ICO) confirms an exemption where disclosure "would likely cause serious harm to the physical or mental health of any person" (the **serious harm test**, only available to health professionals / those under their direction), plus rules on **third-party information** (e.g. family members), court-processed information, and information given in expectation of non-disclosure.
- Source: [ICO — Health information](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/right-of-access/health-information/)

The Data (Use and Access) Act 2025 changed things, put the "reasonable and proportionate" search standard into statute, weakened the obligation for controllers ("not required to conduct an exhaustive search"), and created a legal professional privilege exemption.
- Source: [Ashfords, 17 Feb 2026](https://www.ashfords.co.uk/insights/articles/the-data-use-and-access-act-changes-for-data-subject-access-requests) · [GOV.UK — DUAA 2025 data protection changes](https://www.gov.uk/government/guidance/data-use-and-access-act-2025-data-protection-and-privacy-changes) · [ICO — A guide to subject access (updated 16 July 2026)](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/subject-access-requests/a-guide-to-subject-access/)

- **GP practices** are contractually required to give patients online access to **new (prospective)** coded record information, under **regulation 71ZA** of the GP Contracts Regulations 2015 (inserted by the 2023 amendment, effective 31 October 2023 and 15 May 2023 triggers).
  - Sources: [regulation 71ZA (openlegislation transcription)](https://openlegislation.uk/national-health-service-general-medical-services-contracts-regulations-2015/regulation-71ZA) · [legislation.gov.uk original](https://www.legislation.gov.uk/uksi/2015/1862/regulation/71ZA) · [NHS England — Online access to new GP health record information](https://www.england.nhs.uk/long-read/online-access-to-new-gp-health-record-information/) · [NHS England Digital — Access to patient records through the NHS App](https://digital.nhs.uk/data-and-information/information-governance/guidance/access-to-patient-records-through-the-nhs-app)
- **Historic** GP entries are *not* covered by that default. They fall back to being a SAR.
- **Hospital** records have no equivalent default-on obligation that I could find. Access is ad hoc, trust-by-trust (see Q1).
- Parliament's own researchers describe the resulting landscape as one of legal rights plus "plans to improve data sharing in the NHS in England" — i.e. work in progress.
  - Sources: [House of Commons Library — Patient health records: access, sharing and confidentiality, 28 July 2025](https://commonslibrary.parliament.uk/research-briefings/sn07103/) · [House of Commons Library — Accessing and sharing health records FAQs](https://commonslibrary.parliament.uk/research-briefings/cbp-10686/)


## Number of system instances

There are ~214 trust-level EPR instances + ~6,215 practice-level instances + community/MH/ambulance/hospice/dentistry/optometry instances + ~44,000 Spine-connected systems overall.

"Spine supports the IT infrastructure for health and social care in England, Wales and Isle of Man, joining together over **44,000 healthcare IT systems in 26,000 organisations**."

- Source: [Spine — NHS England Digital](https://digital.nhs.uk/services/spine) (repeated on the [NHS Spine Portal page](https://digital.nhs.uk/services/care-identity-service/nhs-spine-portal) and [service catalogue](https://digital.nhs.uk/services/service-catalogue/Alphabet/S/Taxonomies/core-infrastructure-and-productivity-tools))

Not all systems are connected to Spine. For exmaple, local departmental tools, spreadsheets, imaging archives, rota systems are all excluded.

Manchester University NHS Foundation Trust had "**over 1000 individual information systems**" across 10 hospitals before its HIVE EPR, and "None of these health information technology systems had the full functionality of an integrated electronic patient record".
  - Source: Burns M, *Health Information Management Journal*, 2023 — [PDF on MFT site](https://mft.nhs.uk/app/uploads/2023/12/burns-2023-challenges-and-successes-in-implementing-an-integrated-electronic-patient-record-hive-at-the-manchester-FINAL-PUBLISHED-PAPER.pdf), DOI 10.1177/18333583231200417

Hospitals used "21 separate electronic systems to record patient health care", according to Imperial College research — systems that "cannot 'talk' to each other".
  - Source: [BBC News — NHS e-health systems 'risk patient safety', 7 Dec 2019](https://www.bbc.co.uk/news/health-50675361)

Staff needed "up to 15 different systems" / logins to do their job (ordering x-rays, lab results, A&E records, rotas).
  - Source: [BBC News — 'Outdated' IT leaves NHS staff with 15 different computer logins, 4 Jan 2020](https://www.bbc.co.uk/news/health-50972123)

  
Breaking this down into primary and secondary care:
- Primary care is roughly **one instance per GP practice (~6,215)** from a duopoly of two products.
- Secondary care is roughly **one EPR instance per trust (~209–214 in England)**, drawn from ~36 products. 

### Secondary care (trusts)

6B's FOI/news-derived list covers "all **214** NHS Trusts in England and the Electronic Patient Record (EPR) they have implemented (as of February 2026)". I parsed the underlying table (209 usable rows) and counted supplier distribution:

| EPR product | Trusts | Notes |
|---|---:|---|
| Oracle Health / Cerner Millennium | 41 | Largest single share |
| TPP SystmOne | 24 | Also huge in community/MH |
| Access Rio | 26 | Mostly mental health / community |
| Epic | 18 | Large acute & specialist |
| System C (CareFlow) | 17 | |
| Nervecentre | 13 | ED-first, expanding to EPR |
| MEDITECH Expanse | 11 | |
| Altera (Allscripts) Sunrise | 11 | |
| Dedalus Lorenzo | 8 | NPfIT-era product, being retired |
| Alcidion Miya | 4 | |
| Civica Paris | 4 | |
| Dedalus ORBIS U | 3 | Lorenzo's designated successor |
| InterSystems TrakCare | 3 | |
| Cleric EPCR | 3 | Ambulance |
| ESO Siren Nova / Ortivus | 5 | Ambulance |
| Bespoke in-house EPRs | 8 | incl. PICS, PPM+, eP2, CHARTS |
| No EPR | 2 | |

By organisation type: Acute 115, Mental Health 25, Mental Health/Community 25, Community 13, Specialist 11, Ambulance 10, Integrated Care 5, Children's 3, Women's 1.
  - Source: [6B — List of EPRs in NHS Trusts in England](https://6b.health/insight/list-of-eprs-in-nhs-trusts-in-england/) (counts derived by me from the published table)

**FOI to NHS England: 189 of 208 trusts (91%)** have an active EPR.
  - Source: [Building Better Healthcare, 4 Feb 2025](https://buildingbetterhealthcare.com/exclusive-91-of-nhs-trusts-have-an-epr)

**94% of acute trusts** have an EPR, per Future Health Intelligence's market snapshot.
  - Sources: [Digital Health News, 9 May 2025](https://www.digitalhealth.net/2025/05/94-of-nhs-acute-trusts-have-an-epr-in-place-finds-report/) · [FHI EPR market report PDF](https://futurehealthintelligence.com/wp-content/uploads/2026/07/FHI-EPR-Snapshot-2026.pdf)

### Primary care (practices)

**6,215 GP practices** in England. "Around three in five … currently use EMIS IT systems, while around two in five use TPP (SystmOne)". So roughly **~3,700 EMIS instances and ~2,500 SystmOne instances**.
  - Source: [GPonline, 26 June 2025](https://www.gponline.com/new-generation-system-approved-rollout-gp-practices/article/1923366)

Market concentration is political: a DHSC strategic advisor called "the duopoly of SystmOne and EMIS … unfit for purpose … a barrier to change".
  - Sources: [GPonline, 12 June 2025](https://www.gponline.com/emis-systmone-dominance-gp-barrier-change-says-government-advisor/article/1921528) · [BJGP — We need to create a competitive market for EHR systems](https://bjgp.org/content/75/760/497)

The first new entrant in "the first shake-up of the GP IT market in quarter of a century" — **Medicus Health** — was approved in June 2025 and at that point ran at **4 sites / 42,000 patients**.
  - Source: [GPonline, 26 June 2025](https://www.gponline.com/new-generation-system-approved-rollout-gp-practices/article/1923366)

### Community, mental health, and cross-setting

SystmOne is used beyond general practice: TPP claims "**over 7,000 NHS organisations**" and "**50.2 million** electronic health records" (about 70% of the UK population), centrally hosted.
  - Source: [TPP corporate site (Chinese-language edition stating UK figures)](https://tpp-asia.com/enterprise)

Historical corroboration: SystmOne's database passed 20m records in 2011 and ~36m by 2015.
  - Sources: [Digital Health, 2011](https://www.digitalhealth.net/2011/04/tpp-systmone-database-holds-20m-records/) · [Digital Health, 2015](https://www.digitalhealth.net/2015/01/ehi-interview-frank-hester/)


## Number of system products

The 6B register enumerates the EPR products in use across English trusts and finds **~36 distinct EPR products** (including bespoke in-house builds).
- Source: [NHS Tech Register — most commonly used EPRs](https://nhs-tech.6b.health/lists).

The register also tracks ~20 *categories* per trust: `EPR, PAS, TIE, ePMA, MIS, LIMS, RIS, PACS, Emergency Department/Urgent Care, Patient Portal, Data Analytics Platform, Identity and Access Management, EDMS, AVT, Virtual Ward/Remote Monitoring, TMS, E-rostering/Clinical Workforce, Clinical Decision Support, Diagnostic Order Communications, Ophthalmology EPR`.
- Source: [NHS Tech Register — Register](https://nhs-tech.6b.health/register/hsc-trusts)


## Summary: products and system instances

- ~20 categories of product,
- ~4–8 products per category,
- a few hundred distinct products,
- deployed ~44,000 times,
- across 26,000 organisations.


## Obligations of technology providers

Patients' rights run against the **data controller** (the NHS body), not the supplier. Suppliers are typically **processors**. Obligations reach suppliers only *indirectly*, through NHS contracts, framework terms, and mandated information standards.

NHS England publishes guidance on identifying controllers/processors precisely because it is contested and consequential. A supplier processing data on a trust's instructions is a processor; the right of access is owed by the controller.
- Source: [NHS England Digital — Identifying controllers and processors in health and care](https://digital.nhs.uk/data-and-information/information-governance/guidance/identifying-controllers-and-processors-in-health-and-care)
- Standard trust–supplier contracts reflect this: "The Trust acts as the Data Controller" and the supplier as processor.
  - Source: [Example NHS Data Processing Agreement (UHNM)](https://www.uhnm.nhs.uk/media/j3xhwgkw/q3-20240816-data-processor-agreement-v3-08112022.pdf)
- So a patient's Article 15 request goes to the practice/trust. The supplier has no freestanding duty to the patient, and cannot lawfully answer as controller.


Existing obligations include the following:

| Mechanism | Binds | What it actually requires | Patient access? |
|---|---|---|---|
| **GP Contracts Regs 2015, reg 71ZA** | GP practices (controllers) | Give registered patients online access to **prospective** coded record info; configure clinical systems to allow it | Yes — but indirect and prospective-only |
| **Digital Care Services / GP IT Futures framework (IM1)** | Foundation suppliers (Optum/EMIS, TPP) | Must provide an "interface mechanism" so **third-party suppliers** can read/extract/write GP data | **No** — supplier-to-supplier, via a *Model Interface Licence* |
| **GP Connect compliance & governance** | Consumer systems | Assurance, clinical safety and IG prerequisites before accessing GP data | No — clinician-facing |
| **NHS Standard Contract** (Service Conditions / General Conditions, 2026/27) | Providers (trusts) | Data protection, information provision, service standards | Not found as a direct patient-access clause |
| **Data Security & Protection Toolkit, Data Security Standard 10** ("Accountable suppliers") | NHS organisations | Must have appropriate contracts with *their* suppliers | No |
| **Section 250 HSCA 2012 information standards (DAPB)** | Anyone processing NHS data | Must implement mandated standards (e.g. UK Core FHIR) | Enables, doesn't entitle |
| **Health Bill / SPR regulations (from 2026)** | TBC | SoS may specify "who can and who must share data with the single patient record", "who can see the data … as well as patients being able to see their own record", and "how the system will be enforced" | **Yes — first direct route** |

Sources:
- [reg 71ZA](https://openlegislation.uk/national-health-service-general-medical-services-contracts-regulations-2015/regulation-71ZA) · [NHS England — Online access to new GP health record information](https://www.england.nhs.uk/long-read/online-access-to-new-gp-health-record-information/)
- [NHS England Digital — IM1 Pairing integration](https://digital.nhs.uk/services/digital-services-for-integrated-care/im1-pairing-integration/interface-mechanisms-guidance) and [Interface mechanisms guidance](https://digital.nhs.uk/services/digital-services-for-integrated-care/im1-pairing-integration/interface-mechanisms-guidance) — note the requirement is for foundation suppliers to give *consumer suppliers* access, gated by a Model Interface Licence; nothing about patients.
- [NHS England Digital — GP Connect compliance and governance](https://digital.nhs.uk/services/gp-connect/compliance-and-governance)
- [NHS Standard Contract 2026/27 Service Conditions (full length), Jan 2026](https://www.england.nhs.uk/wp-content/uploads/2026/01/03-full-length-service-conditions-2627.pdf) · [General Conditions](https://www.england.nhs.uk/wp-content/uploads/2025/11/04-nhssc-26-27-full-length-general-conditions.pdf)
- [DSPT — Your suppliers and contracts (10.1.1–10.3.1)](https://digital.nhs.uk/cyber-and-data-security/guidance-and-resources/data-security-and-protection-toolkit-assessment-guides/guide-10---accountable-suppliers/your-suppliers-and-contracts/)
- [Health Bill: single patient record fact sheet, 19 May 2026](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)

Patient-facing access is a feature (or not) of each product and a choice of each trust. Some trusts run their own portals (Gloucestershire); others offer nothing beyond letters in the App; "Access to hospital records varies by Trust."
- Sources: [Gloucestershire Hospitals Patient Portal](https://www.gloshospitals.nhs.uk/your-visit/patient-portal/what-does-the-patient-portal-do/) · [West and North London ICB](https://www.westandnorthlondon.icb.nhs.uk/how-we-are-run/your-information-feedback-and-your-rights/accessing-your-nhs-health-record)

Where suppliers *do* hold national-scale data, contractual transparency is contested: NHS England published a **586-page redacted** Palantir FDP contract that "blocks out significant parts of the content, including most of the information under the heading 'protection of personal data'". The FDP contract value is **£182,242,760**.
- Sources: [Digital Health News, 8 Jan 2024](https://www.digitalhealth.net/2024/01/nhse-publishes-heavily-redacted-palantir-fdp-contract/) · [Contracts Finder award notice](https://www.contractsfinder.service.gov.uk/Notice/0f8a65b5-23a2-4294-abb1-a7fd8efb3ad0) · [NHS England — FDP contract explainer](https://www.england.nhs.uk/digitaltechnology/nhs-federated-data-platform/security-privacy/contract-explainer/)



## Patient data standards

There are over a hundred published standards, organised in a national directory, with several carrying legal force under s.250 of the Health and Social Care Act 2012. The binding core for records is roughly: **SNOMED CT** (clinical coding), **UK Core FHIR R4** (exchange), **PDS/NHS Number** (identity), **dm+d** (medicines), plus **DSPT** for security.

The **NHS Standards Directory** is a good place to start: "Discover recognised published standards that help data work together for users in health and adult social care within England.". There are ~90 topics including: Access to records; Care records; Coding; Continuity of care; Data definitions and terminologies; Demographics; Electronic Health Record; Health Level 7 (HL7); Interoperability (split into Semantic / Structural / Syntactic / Technical / Organisational / Knowledge / Skills); ISO/TC 215; Messaging; Metadata; Naming and Number; Open; Patient communication; Pharmacy, Medicines and Prescribing; Record; Referrals; Requests, Orders and Observation; Security, Safety and Privacy; SNOMED-adjacent coding; Vaccination; W3C; Women's health.

- Source: [standards.nhs.uk/published-standards](https://standards.nhs.uk/published-standards)

The main standards relating the records are as follows.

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
- [HL7 FHIR — NHS Standards Directory](https://standards.nhs.uk/published-standards/health-level-7-fast-healthcare-interoperability-resources)
- [UK Core FHIR Release 4 — Governance](https://standards.nhs.uk/published-standards/uk-core-fhir-release-4-governance)
- [DAPB4020 Amd 33/2021 Specification and Guidance (PDF)](https://digital.nhs.uk/binaries/content/assets/website-assets/isce/4020/4020332021spec.pdf)
- [NHS digital service manual — point 17: Make your service interoperable](https://service-manual.nhs.uk/standards-and-technology/service-standard-points/17-make-your-service-interoperable)
- [NHS England Digital — Information standards for health and care](https://digital.nhs.uk/data-and-information/information-standards/)
- [NHS England Digital — Standards, collections and NHS Standard Contract required collections](https://digital.nhs.uk/data-and-information/information-standards/governance/latest-activity/standards-and-collections)
- [NHS England Digital — API and integration catalogue](https://digital.nhs.uk/developer/api-catalogue/Taxonomies/active/Taxonomies/api-standard)
- [FHIR and openEHR — INTEROPen / Ripple Foundation, 2019](https://www.ripple.foundation/wp-content/uploads/2019/03/INTEROPen-openEHR-and-FHIR.pdf)
- [Pathways to interoperable electronic patient records, Part 2 — Future Healthcare Journal, 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10753212/)
- [HL7 FHIR specification overview](https://hl7.org/fhir/overview.html)

The INTEROPen/Ripple paper describes the issue: "Poor interoperability between health and social care applications remains a critical barrier to the effective digitisation of health and social care. Whilst HL7 FHIR is rapidly becoming established as the preferred data exchange standard in the UK, a number of NHS organisations and vendors are deploying applications built [on other approaches]." That was 2019, and the FHIR-vs-everything-else tension is still visible in the 2023 pathways paper.

The Health Bill fact sheet now makes "**interoperable by design, so NHS systems work seamlessly together**" an explicit design requirement for the SPR.


## Major systems holding patient data today

| System | What it holds | Age | Scale |
|---|---|---|---|
| **NHS Spine (Spine ii)** | Messaging backbone; hosts EPS, PDS, SCR, GP Connect, NCRS, MESH, e-RS | Live since **August 2014**; moved to cloud, all physical data centres decommissioned **Jan 2024** | **44,000+ systems, 26,000 organisations**; **1.3 billion messages/month ≈ 43 million/day**; "platinum service" 24/7 |
| **PDS** | Demographics, NHS Number | Long-standing | National |
| **EPS** | Prescriptions | 2005– | National (~all pharmacies) |
| **SCR** | Medications/allergies summary | 2000s | National |
| **NCRS** | National care records view | 2010s– | National |
| **NHS App** | Front-end only | 2019– | ~30m+ users (not verified) |
| **NHS FDP** | Operational analytics platform | Awarded Dec 2023 | £182.2m contract, Palantir |

Sources: [Spine](https://digital.nhs.uk/services/spine) · [Digital Health News — data centres decommissioned](https://www.digitalhealth.net/2024/01/nhs-data-centres-now-fully-decommissioned-following-spine-move-to-cloud/) · [DCD](https://www.datacenterdynamics.com/en/news/uks-nhs-decommissions-data-centers-after-cloud-migration/) · [Contracts Finder](https://www.contractsfinder.service.gov.uk/Notice/0f8a65b5-23a2-4294-abb1-a7fd8efb3ad0)

Specifically in Primary care (the biggest single store of patient data by volume):

| System | Vendor | Share | Notes |
|---|---|---|---|
| **EMIS Web** | Optum (UnitedHealth), UK arm now branded **Enlivio Health EMIS** in the 6B register | **~3 in 5 of 6,215 practices (~3,700)** | EMIS founded 1987; Web platform 2010s |
| **SystmOne** | TPP (The Phoenix Partnership, Leeds), founded **1997** | **~2 in 5 (~2,500)** | Single central database; **7,000+ orgs, 50.2m records**; also community, MH, prisons, 111, hospice |
| **Vision** | Cegedim | Residual/declining | Once the third major |
| **Medicus Health** | Medicus | New (TIF-approved **June 2025**) | 4 sites / 42,000 patients at approval |

Sources: [GPonline 2025](https://www.gponline.com/new-generation-system-approved-rollout-gp-practices/article/1923366) · [GPonline — duopoly](https://www.gponline.com/emis-systmone-dominance-gp-barrier-change-says-government-advisor/article/1921528) · [TPP](https://tpp-asia.com/enterprise) · [6B register list](https://nhs-tech.6b.health/lists)

So ~3,700 + ~2,500 instances hold near-complete longitudinal records for essentially the whole population, whereas 214 trusts hold episodic records. And GP data is the *only* data with a contractual default-on route to patients (reg 71ZA).

Contrast with secondary care EPRs (by trust count, type, and vintage):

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
| **Alcidion Miya** | 4 | Acute | Patient-flow heritage |
| **Civica Paris** | 4 | MH/community | Formerly InferMed/Paris |
| **Dedalus ORBIS U** | 3 | Acute | Lorenzo's successor |
| **InterSystems TrakCare** | 3 | Specialist | |
| **Cleric / Ortivus / ESO** | 8 | **Ambulance** (ePCR) | Distinct technology class |
| **Bespoke in-house** | ~8 | Specialist, ambulance | PICS, PPM+, eP2, CHARTS, YAS ePR |
| **IMS MAXIMS, CareDirector, CareNotes, Flex, OneResponse, Lilie, PCMIS, Iaptus** | long tail | MH/community/specialist | |

Sources: [6B list](https://6b.health/insight/list-of-eprs-in-nhs-trusts-in-england/) · [NHS Tech Register list](https://nhs-tech.6b.health/lists) · [Digital Health — Dedalus to replace Lorenzo with Orbis, 2022](https://www.digitalhealth.net/2022/03/dedalus-replace-lorenzo-epr-orbis/) · [Guardian — Lorenzo slippage, 2008](http://www.theguardian.com/technology/2008/jun/19/software.politics) · [Hansard — NHS: ICT, 2008](https://hansard.parliament.uk/commons/2008-03-12/debates/08031267000087/NHSICT) · [Dedalus supplier profile (FHI)](https://futurehealthintelligence.com/wp-content/uploads/2026/04/dedalus-Supplier-Profile.pdf) · [Digital Health — GOSH picks Epic](https://www.digitalhealth.net/2017/02/exclusive-great-ormond-picks-epic/) · [Digital Health — Cambridge Epic](https://www.digitalhealth.net/2017/08/three-years-on-cambridge-epic/)


Beyond the EPR, every trust runs: **PAS** (patient administration), **TIE** (trust integration engine), **ePMA** (electronic prescribing), **MIS** (maternity), **LIMS** (pathology), **RIS** + **PACS** (radiology), **ED/urgent care**, **patient portal**, **data analytics platform**, **IAM**, **EDMS**, **AVT** (audio-visual/telehealth), **virtual ward / remote monitoring**, **TMS** (theatre management), **e-rostering**, **clinical decision support**, **diagnostic order comms**, **ophthalmology EPR**, plus GP-practice-level document management, digital triage and patient communication.
- Sources: [NHS Tech Register — Register](https://nhs-tech.6b.health/register/hsc-trusts) · [6B — register expansion post](https://www.linkedin.com/posts/6b-health_nhstechregister-nhs-digitalhealth-activity-7525437194346336256-vRGB)

"Some areas of England have made real progress through shared care records… But they only work at a regional level and do not connect nationally, and **they do not give patients direct access to their own information**."
- Source: [Health Bill SPR fact sheet](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)
- Target: "By March 2027, clinicians in England will benefit from improved access to records for at least **80% of patients** through the connection of existing shared care records."
- The EPR market report tracks the same consolidation: "94% of NHS acute trusts have an EPR in place".
  - [FHI EPR Snapshot 2026 (PDF)](https://futurehealthintelligence.com/wp-content/uploads/2026/07/FHI-EPR-Snapshot-2026.pdf)



## Summary

**1. The shere number of systems: ~44,000 consisting of a few hundred products.**
Spine joins 44,000 systems ([NHS England Digital](https://digital.nhs.uk/services/spine)); one trust had 1,000+ ([Burns 2023](https://mft.nhs.uk/app/uploads/2023/12/burns-2023-challenges-and-successes-in-implementing-an-integrated-electronic-patient-record-hive-at-the-manchester-FINAL-PUBLISHED-PAPER.pdf)); hospitals use ~21 for clinical care ([BBC](https://www.bbc.co.uk/news/health-50675361)). The unit of the problem is the *instance* and its configuration, not the product.

**2. Strong legal rights but weak digital access.**
Article 15 gives a free, one-month right to a copy ([ICO](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/right-of-access/health-information/)). But default-on digital access exists only for *prospective* GP data, by contract ([reg 71ZA](https://openlegislation.uk/national-health-service-general-medical-services-contracts-regulations-2015/regulation-71ZA)). Historic GP data and all hospital data fall back to SAR-by-email. Right ≠ access.

**3. Access rights are per-controller, so "my record" doesn't exist as a legal object.**
The patient's right is against each of up to 26,000 organisations. The Health Bill fact sheet admits: "health and care information is fragmented… patients are left to fill in the gaps".

**4. Suppliers are processors, so there is no patient-facing duty to design for patients.**
The obligations are supplier-to-supplier (IM1's Model Interface Licence), clinician-facing (GP Connect), or organisational (DSPT). Patient access is a *sold feature*, not a *contractual requirement*. The Health Bill's power to specify "who can see the data … as well as patients being able to see their own record" attempts to invert this.

**5. Standards are abundant; adoption is uneven and legally fragmented.**
100+ standards in the directory, with a genuinely binding tier (DAPB4020 UK Core FHIR under s.250 HSCA 2012). But FHIR coexists with HL7 v2 and proprietary interfaces, and INTEROPen's 2019 warning about vendors "deploying applications built [on other approaches]" still holds. Note that the SPR is being specified as "interoperable by design" — i.e. as a new requirement, not a description of the status quo.

**6. Market concentration creates weak negotiation position.**
Two suppliers hold ~100% of 6,215 GP practices; five hold ~125 of ~214 trusts' EPRs. A government advisor calls the GP duopoly "unfit for purpose… a barrier to change". Where the state needs supplier cooperation to deliver patient access, it negotiates from weakness.

**7. Commercial confidentiality blocks scrutiny.**
The FDP contract is published 586 pages long, heavily redacted, including "most of the information under the heading 'protection of personal data'".

**8. Legacy decommissioning is a live clinical risk.**
MFT's migration from ~1,000 systems had to preserve "access to the clinical history and ongoing operational reporting" during transition. Every consolidation event risks losing some or all of the longitudinal patient records.

**9. The timeline is long and staged, so the current state persists for years.**
2027: 80% of patients' records connected for clinicians via shared care records. 2028: patients view a *core set* in the App. 2030: "the whole population of England will have access to the full range of data". Until then, the answer to Q1 remains: a partial GP record plus some letters.
- Source: [Health Bill SPR fact sheet](https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet)
