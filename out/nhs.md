---
title: "Research on Patient Records in the NHS"
author: "Dr Timothy Corbett-Clark"
date: "2026-12-12"
edition: "LLM agent edition (Markdown)"
source: "https://github.com/tcorbettclark/nhs"
---
# How to use this edition

This is the Markdown edition of a cited research note. The PDF is the edition of
record; this file exists so that a machine can read it.

- This file is the complete note: About, twelve numbered sections and the
  reference list, in that order. Section 1 has nine subsections. If a copy
  stops before the References, it was truncated; fetch the rest rather than
  inferring the contents from About or the list below.
- Headings carry the same numbers as the PDF. A `###` subsection is the natural
  retrieval unit; keep its heading with the text.
- Citation numbers such as [12] refer to the reference list at the end, which
  gives the publisher, title and URL of each source. Attribute a claim to that
  source, not to this note.
- Tables carry the same data as the PDF's tables. The PDF's charts appear here
  as tables of their numbers. The system map appears as a table of its edges;
  each activity's ladder is omitted because the step table beneath it has the
  same rows.
- Every factual statement carries its citation, and a quotation keeps the
  source's wording and punctuation.
- Each numbered section is also published on its own under `sections/`, for a
  fetch that caps before the whole file arrives.
- Figures and counts are current at the date on the cover. A later edition may
  differ.

## Contents

- [1 Systems overview](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/01-systems-overview.md)
- [2 System breakdown by type](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/02-system-breakdown-by-type.md)
- [3 Routine activities](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/03-routine-activities.md)
- [4 The NHS App](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/04-the-nhs-app.md)
- [5 Patients’ rights and supplier obligations](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/05-patients-rights-and-supplier-obligations.md)
- [6 Patient data standards](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/06-patient-data-standards.md)
- [7 The devolved nations](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/07-the-devolved-nations.md)
- [8 Current initiatives](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/08-current-initiatives.md)
- [9 Outages and ransomware attacks](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/09-outages-and-ransomware-attacks.md)
- [10 Summary](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/10-summary.md)
- [11 Glossary](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/11-glossary.md)
- [12 Appendix](https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/sections/12-appendix.md)

This document synthesises information from public sources to try to address the following questions:

1.  What are the major systems holding patient records today, and how many are there?
2.  How does data move between them, and where are the copies kept?
3.  Which systems take part in a routine activity, such as a repeat prescription, and in what order?
4.  What is in the NHS App, and where does the data come from?
5.  What rights do patients have, and what are the obligations of the suppliers?
6.  What are the relevant standards?
7.  What are the differences among the devolved nations?
8.  What are the recent and current initiatives?

Health and social care is devolved, as is the management of the systems, but access law is UK-wide.

England is covered in the most detail.

## 1 Systems overview

### 1.1 NPfIT-era systems in use

The Public Accounts Committee records that the National Programme for IT (NPfIT), launched in 2002, was “designed to reform the way that the NHS in England uses information” through centrally specified systems bought under a small number of large contracts. [1] It was dismantled in 2011, with a forecast cost of £9.8 billion. [1] The Guardian described it as “the biggest IT failure ever seen”. [2] The programme’s electronic patient record (EPR) products are still in use. [3] Lorenzo, an NPfIT-era product described as “much-delayed” by the Guardian in 2008, remains in eight trusts (Section 1.6). [4], [3]

### 1.2 National platforms

**Table 1: National platforms that hold, index, or show patient data in England, Wales, and the Isle of Man. [5], [6], [7]**

| System | What it holds | Age | Scale |
|----|----|----|----|
| **NHS Spine (Spine ii)** | National messaging service; hosts EPS, PDS, SCR, GP Connect, NCRS; carries GP2GP | Live since August 2014; moved to cloud, all physical data centres decommissioned Jan 2024 | 44,000+ systems, 26,000 organisations; 1.3 billion messages/month ≈ 43 million/day; NHS England Digital calls it a "platinum service" running 24/7 |
| **PDS** | Demographics, NHS Number | Long-standing | National |
| **EPS** | Prescriptions | 2000s– | National (~all pharmacies) |
| **SCR** | Medications/allergies summary | 2000s | National |
| **NCRS** | National care records view | 2010s– | National |
| **NHS App** | Shows data held by other systems; keeps messages, not records | 2019– | 16.7m unique users in England in Sept 2026, up 24% year on year |
| **NHS Federated Data Platform (FDP)** | Operational analytics platform | Awarded Dec 2023 | £182.2m contract, Palantir |

NHS England Digital states that the Spine “provides a hosting platform for critical national services”. [5] Those are the Electronic Prescription Service (EPS), the Personal Demographics Service (PDS), GP Connect, the National Care Records Service (NCRS), and the Summary Care Record (SCR). Each is described in Section 2, with the direction its data travels and whether it holds a copy.

### 1.3 Shared care records

A shared care record joins the records that the organisations in one area hold about a person and shows them together. NHS England calls it “a safe and secure way of bringing all your separate records from different health and care organisations together digitally in one place”. [8] Only authorised users reach it, “for direct care purposes only”. [8]

Responsibility for delivery sits with local Integrated Care Boards (ICB), and each one is built “in response to the health and care needs of the local area, existing systems and future planning”. [9] The reach therefore varies: “some of their shared care records are available to neighbouring ICBs, while others are only supported within their own ICB”. [9] The platforms include Graphnet, Interweave, Orion, InterSystems, Plexus, and Bettercare. [10]

NHS England lists what a shared care record may hold: address and contact numbers, prescribed medications, allergies, test results, care plans, outpatient appointments, inpatient stays, discharge letters, personal preferences, and clinical contacts. [8] A summary care record holds less. It is “created from GP medical records only” [9], [11]

**Table 2: Source, breadth, and access of the summary care record and the shared care record. [12], [11], [8], [13]**

| Aspect | Core SCR | SCR with additional information | Shared care record |
|----|----|----|----|
| **Assembled from** | GP record only | GP record, plus entries other organisations send to the practice | The organisations in the area that take part |
| **Where the copy sits** | Spine, national | Spine, national | A regional platform |
| **Breadth** | Demographics, repeat medication, allergies and adverse reactions | Adds history, immunisations, care plans, anticipatory care, test results, specialist care | Address, medications, allergies, test results, care plans, appointments, discharge letters |
| **Who reads it** | Clinicians away from the usual practice | Clinicians away from the usual practice | Clinicians in the area, for direct care |
| **Patient access** | None | None | None |
| **Coverage** | National | National | Region by region |

The Department of Health and Social Care’s fact sheet says that shared care records “only work at a regional level and do not connect nationally, and they do not give patients direct access to their own information”. [13]

### 1.4 Instances

NHS England reports that the Spine joins “over 44,000 healthcare IT systems in 26,000 organisations” across England, Wales, and the Isle of Man; the Spine Portal page gives the same two numbers for England alone. [5], [14] Nothing published defines what counts as a “system” or lists the organisations.

NHS England Digital describes the Spine, taken in-house in 2016, as “the infrastructure that connects more than 28,000 healthcare IT systems” across 21,000 organisations, carrying 6 billion messages a year. [15] It passed 1 billion messages in a month for the first time in October 2018. [16] By 2023 NHS England Digital was reporting “handling more than 1.3 billion electronic messages a month”, with 26,000 organisations connected. NHS England Digital’s Message Exchange for Social Care and Health (MESH) page reports about 22,000 active mailboxes a month, each a queue that holds files for one organisation until it collects them, and 30 to 60 million messages a month. [17] The system count has grown by 57%, from 28,000 systems in 2016 to over 44,000, and message volume more than doubled. [18], [15], [5]

Those systems comprise roughly 6,215 practice-level instances, 209–214 trust-level EPR instances, and further hospice, dentistry, optometry, and social care systems. The 209 trusts include the community, mental health, and ambulance trusts counted below. Systems without a Spine connection, including local departmental tools, spreadsheets, imaging archives, and rota systems, are not counted in these figures.

England had 10,388 community pharmacies open at 31 March 2026. Each is a Spine-connected organisation, since 97% of the 1.19 billion items pharmacies dispensed arrived through the Electronic Prescription Service. [19] This note estimates that practices (6,215), pharmacies (about 10,400), and trusts (209–214) account for about 17,000 of the 26,000 organisations. The trusts’ 19 further categories add at most 19 × 209, or 3,971, instances on top of the EPRs, so those three groups reach about 21,000 of the 44,000 systems. The rest belongs to hospice, dentistry, optometry, and social care organisations, for which no equivalent published counts exist. [20], [19], [3]

Individual organisations are similarly fragmented. Manchester University NHS Foundation Trust had “over 1000 individual information systems” across 10 hospitals before its HIVE EPR, and none of them “had the full functionality of an integrated electronic patient record”. [21]

Hospitals used “21 separate electronic systems to record patient health care”, according to Imperial College research, and those systems “cannot ‘talk’ to each other”. [22]

Staff needed “up to 15 different systems” to do their job, covering everything from ordering x-rays and reading lab results to A&E records and rotas. [23]

### 1.5 Primary care

**Table 3: Clinical systems used by GP practices in England. [20], [24], [25], [26], [27]**

| System | Vendor | Share | Notes |
|----|----|----|----|
| **EMIS Web** | Optum (UnitedHealth), UK arm now branded Enlivio Health EMIS in the 6B register | ~60% of practices | Web platform 2010s |
| **SystmOne** | TPP (The Phoenix Partnership, Leeds), founded 1997 | ~40% of practices | Single central database; 7,800+ orgs, 61m records; also community, mental health, prisons, 111, and hospices |
| **Vision** | OneAdvanced (bought from INPS, 2025) | 0.1% (nine practices) | Once the third major system, down to nine practices by 2024 |
| **Medicus Health** | Medicus | New: Tech Innovation Framework, June 2025 | 4 sites / 42,000 patients at approval |

The EMIS Web instances, branded Enlivio Health EMIS in the 6B register, and SystmOne hold the longitudinal GP record. England has about 6,215 GP practices. GPonline reports that “Around three in five … currently use EMIS IT systems, while around two in five use TPP (SystmOne)”, so about 60% of practices use EMIS Web and about 40% SystmOne. The two products cover about 99% of the market, up from 73% in 2011 as competitors left. Vision, from INPS, was down to nine practices by 2024, 0.1% of the total. INPS, a Cegedim subsidiary, went into administration in December 2024, and OneAdvanced bought the Vision business from it in 2025. [20], [28], [27]

A strategic adviser at the Department of Health and Social Care called “the duopoly of SystmOne and EMIS … unfit for purpose … a barrier to change”. [24], [28]

NHS England approved Medicus Health in June 2025, the first new entrant in what it called “the first shake-up of the GP IT market in quarter of a century”. It then ran at four sites covering 42,000 patients. [20]

### 1.6 Secondary care

**Table 4: EPR products in use across about 200 English trusts (209 rows in the 6B table), by count, type, and vintage. [3], [29], [4], [30], [31], [32], [33]**

| Product | Vendor | Trusts | Trust types | Vintage / notes |
|----|----|----|----|----|
| **Millennium** | Oracle Health (Cerner) | 41 | Acute | US; Millennium 1990s; NPfIT-era supplier |
| **Rio** | Access | 26 | Mental health / community | UK; the standard mental health and community system |
| **SystmOne** | TPP | 24 | Community, mental health | 1997; cloud/SaaS from the start |
| **Epic** | Epic | 18 | Large acute, specialist, and children's | US; NHS entry via Cambridge (2014), GOSH (2017); big-bang deployments |
| **CareFlow** | System C | 17 | Acute, integrated care | UK (McKesson lineage) |
| **Nervecentre** | Nervecentre | 13 | Acute | UK; started as an emergency department (ED) system and electronic prescribing and medicines administration (ePMA), expanded to EPR |
| **Expanse** | MEDITECH | 11 | Acute, children's | US; newer NHS entrant |
| **Sunrise** | Altera (Allscripts) | 11 | Acute | US |
| **Lorenzo** | Dedalus | 8 | Acute, mental health, community, specialist | NPfIT-era (2002–2011); much delayed; Dedalus announced it would "cease offering" Lorenzo in the UK and switch to ORBIS (March 2022) |
| **Bespoke in-house** | various | 7 | Acute, specialist, ambulance | PICS, PPM+, eP2, YAS ePR, Clinical Web Portal, UHS EPR, EPR |
| **Siren Nova, MobiMed, Ortivus ePCR** | ESO / Ortivus | 5 | Ambulance (ePCR) | Distinct technology class |
| **Miya** | Alcidion | 4 | Acute | Patient-flow heritage |
| **Paris** | Civica | 4 | Mental health / community | Formerly InferMed/Paris |
| **ORBIS U** | Dedalus | 3 | Acute | Lorenzo's successor |
| **TrakCare** | InterSystems | 3 | Acute, specialist |  |
| **EPCR** | Cleric | 3 | Ambulance |  |
| **CareNotes** | OneAdvanced | 3 | Mental health / community | Source lists it under two spellings |
| **Long tail** | 6 further products | 6 | Acute, mental health, integrated care, ambulance | IMS MAXIMS, CareDirector, Harris Flex, Dedalus OneResponse, CGI eCareLogic, EMIS |
| **No EPR** |  | 2 |  |  |
| **Total** |  | 209 |  |  |

Counts and type bands are derived from 6B’s published table, which lists 209 trusts — its text gives “all 214” — and includes two trusts recorded with no EPR.

The 6B table gives three counts. The first is about 207–214 EPR instances, typically one per trust, drawn from 31 named systems: 24 commercial products and seven bespoke in-house builds. The second is the largest deployments, as counts of trusts. The third is the trusts by organisation type. Table 5 gives the products by kind and the trusts by type; Table 6 gives the nine largest deployments.

**Table 5: EPR products by kind and trusts by organisation type. [3]**

| Kind       | Products |
|------------|----------|
| Commercial | 24       |
| In-house   | 7        |

| Trust type                  | Trusts |
|-----------------------------|--------|
| Acute                       | 115    |
| Mental health               | 25     |
| Mental health and community | 25     |
| Community                   | 13     |
| Specialist                  | 11     |
| Ambulance                   | 10     |
| Integrated care             | 5      |
| Children's                  | 3      |
| Women's and children's      | 1      |
| Women's                     | 1      |

**Table 6: EPR products by number of English trusts. [3], [29]**

| Product     | Trusts |
|-------------|--------|
| Millennium  | 41     |
| Rio         | 26     |
| SystmOne    | 24     |
| Epic        | 18     |
| CareFlow    | 17     |
| Nervecentre | 13     |
| Expanse     | 11     |
| Sunrise     | 11     |
| Lorenzo     | 8      |

6B’s Freedom of Information (FOI) and news-derived list covers “all 214 NHS Trusts in England and the Electronic Patient Record (EPR) they have implemented (as of February 2026)”. [3]

The figures have limits. 6B calls the list “our best attempt at gathering data from a mix of Freedom Of Information logs and news articles”. It says the list “might not be completely accurate”. It lists one EPR per trust, though “Sometimes a NHS Trust will be running multiple EPRs”. Where a trust has signed a new contract it records the incoming system, so the list reflects intention as well as current use.

An FOI to NHS England found 189 of 208 trusts (91%) with an active EPR, and Future Health Intelligence puts the acute figure at 94%. [34], [35]

The total varies with the source. 6B’s table has 209 rows and its own text says “all 214” NHS trusts; an FOI to NHS England counted 208 trusts with an active EPR. [3], [34]

### 1.7 Community and mental health

TPP supplies SystmOne well beyond general practice. [25] TPP claims its systems assist “more than 300,000 users and 7,800 NHS organisations” and that SystmOne “makes the 61 million electronic health records stored on our database securely available across the NHS”.

SystmOne held 20 million records in 2011 and about 36 million by 2015. [36], [37]

### 1.8 Other categories of system

The 6B register tracks 19 further categories of system for each trust, from patient administration systems and diagnostic order communications to electronic document management and e-rostering. One of them is patient portals (Section 8.3). GP practices separately run document management, digital triage and patient communication tools. [38], [39]

The 6B register’s first category, the EPR, holds 31 products used across English trusts — 24 commercial and seven bespoke in-house builds, listed in Section 1.6. The other 19 categories are in the table below.

**Table 7: Categories of system tracked per trust in the 6B register. [38], [39]**

| Term | Expansion | What it does |
|----|----|----|
| **PAS** | Patient administration system | Records admissions, transfers, and discharges. |
| **TIE** | Trust integration engine | Moves messages between a trust's systems. |
| **ePMA** | Electronic prescribing and medicines administration | Records prescribing and medicine administration inside a trust. |
| **MIS** | Maternity information system | Records antenatal, delivery, and postnatal care. |
| **LIMS** | Laboratory information management system | Manages specimens and results in a laboratory. |
| **RIS** | Radiology information system | Manages imaging requests, reporting, and appointments. |
| **PACS** | Picture archiving and communication system | Stores and serves medical images. |
| **ED** | Emergency department system | Records attendance and treatment in an emergency department. |
| **IAM** | Identity and access management | Controls who can reach which system. |
| **EDMS** | Electronic document management system | Stores and indexes scanned and electronic documents. |
| **AVT** | Ambient voice technology | Turns dictation into clinical notes. |
| **TMS** | Theatre management system | Schedules operating theatres and staff. |
| **Virtual ward** | Virtual ward and remote patient monitoring | Monitors patients at home. |
| **E-rostering** | E-rostering and clinical workforce | Schedules staff rotas. |
| **Clinical decision support** | Clinical decision support | Prompts and checks at the point of care. |
| **Diagnostic order communications** | Diagnostic order communications | Sends test requests to laboratories and imaging. |
| **Patient portal** | Patient portal | Trust-run site that shows part of a patient's record. |
| **Data analytics platform** | Data analytics platform | Reports on operational and clinical data. |
| **Ophthalmology EPR** | Ophthalmology electronic patient record | Record of eye care. |

The register as a whole tracks 416 technology products across 36,166 recorded implementations. [38]

### 1.9 Relevant specifications

Most of these specifications are Fast Healthcare Interoperability Resources (FHIR) APIs. [40] They are published in three places: the API catalogue for interfaces, the Standards Directory for mandated standards, and programme papers for architecture. [41], [42]

**Table 8: Specifications behind the systems. [41], [42]**

| Specification | Covers | Published as |
|----|----|----|
| NHS Wayfinder Services technical specification, v6.0 | The Patient Care Aggregator: logical architecture, data flows, retention, security | Programme paper |
| NHS App technical specification | App architecture, integration patterns, deployment | Programme paper |
| Patient Care Aggregator – FHIR API; Get Appointments API standard; Record Service API | App to aggregator; trust or portal to aggregator | API catalogue |
| NHS App API | Messages and push notifications into the App | API catalogue |
| IM1 API standards | Consumer-app access to a GP system: record, appointments, prescriptions | API catalogue |
| GP Connect Access Record: HTML and Structured | A clinician's read of a GP record | API catalogue |
| GP Connect Patient Facing APIs: Access Record, Prescriptions, User Permissions | A patient's read of a GP record; new market entrants only | API catalogue |
| GP Connect Send Document, over GP Connect Messaging | A document pushed into a practice | API catalogue |
| Transfer of Care Acute Inpatient Discharge | The discharge document a trust sends to a practice over MESH | Standards directory |
| MESH API | Organisation-to-organisation transport, with workflow IDs and delivery reports | API catalogue |
| National Record Locator – FHIR API | Where a shared document is, and how to retrieve it | API catalogue |
| Booking and Referral – FHIR API (BaRS) | Referrals, bookings, and document pointers | Standards directory |
| EPS FHIR Prescribing API; EPS Prescription Tracker FHIR API | Creating a prescription; tracking one | API catalogue |
| PDS – FHIR API; PDS MESH | Demographics and NHS number; bulk extracts | API catalogue |
| e-RS Patient Care – FHIR API | Referrals and bookings, on behalf of the aggregator | API catalogue |
| NHS login | Patient identity and single sign-on | API catalogue |

The Technical Specification for NHS Wayfinder Services, v6.0, approved on 19 June 2025, sets out the logical architecture, the data exchanged, and the security of the Patient Care Aggregator, its reporting service and the National Waiting List Service. It is marked OFFICIAL and partly redacted. It names its reviewers by role (cyber security, information governance, legal), and it states, flow by flow, whether data is stored in a database, held in a cache or transient. The specification expects the Directions to allow caching, and the transient flags for the Patient Care Aggregator flows rest on it. [43]

All of these specifications are national. One is mandatory: NHS England states that “Providing access to patient records via GP Connect is mandated for all GP practices in England”. [44] The rest are optional. NHS England Digital states that Send Document is “no longer onboarding suppliers”. The Patient Facing APIs are open to new market entrants only, which is why they serve Medicus and not the 99% of practices on EMIS Web or SystmOne. The REST prescription tracker is deprecated in favour of a FHIR replacement. [45], [46], [47]

## 2 System breakdown by type

A system is one of six classes:

- *Store*: holds the record.
- *Copy*: holds some of it nationally.
- *Index*: knows where it is.
- *Transfer mechanism*: moves the record between holders.
- *Portal*: shows it to a person.
- *Transaction*: keeps one kind of record for itself, such as a referral in the e-Referral Service (e-RS), or a call and its assessment in 111.

The following five aspects are described for each system:

- *Stores*: what the system keeps.
- *Accepts*: what it takes in, and from whom.
- *Serves*: what it gives out, and to whom.
- *Direction*: which way the data travels.
- *Copy*: whether it holds a copy or a pointer.

The GP systems, the national copies, the indexes, and the portal are described below; the transfer mechanisms in Section 2.3; the App’s message store in Section 4.

### 2.1 Stores and copies

Two GP systems hold the GP record.

**Table 9: Location and retention of GP records. [48], [20], [25]**

| System | Holds | Instances | Kept for | Read by |
|----|----|----|----|----|
| **EMIS Web** | The longitudinal GP record: consultations, coded entries, test results, documents, appointments | About 60% of practices | For life, and ten years after death | The practice; the patient through the Interface Mechanism 1 (IM1) |
| **SystmOne** | The longitudinal GP record, in one shared database | About 40% of practices, 24 trusts, community, and mental health | For life, and ten years after death | The practice; the patient through the Interface Mechanism 1 (IM1) |

**EMIS Web:**

- *Stores*: the longitudinal GP record for about 60% of practices, covering consultations, coded entries, test results, documents, and appointments.
- *Accepts*: entries from practice staff; transfers by GP2GP when a patient changes practice; letters and discharge summaries arriving over MESH; pathology results; repeat-prescription requests sent from the App.
- *Serves*: the App through IM1, the SCR by upload, GP Connect, e-RS, and MESH.
- *Direction*: both.
- *Copy*: none beyond itself. It is the system of record, and everything else here derives from it or points at it. [20], [49]

**SystmOne:**

- *Stores*: the longitudinal GP record in one shared database rather than a server per practice. TPP puts it at “61 million electronic health records”, “more than 300,000 users and 7,800 NHS organisations”; it covers about 40% of practices and the records of 24 trusts, in community and mental health care as well as general practice.
- *Accepts*: entries from practice staff; transfers by GP2GP when a patient changes practice; letters and discharge summaries arriving over MESH; pathology results; repeat-prescription requests sent from the App.
- *Serves*: the App through IM1, the SCR by upload, GP Connect, e-RS, and MESH.
- *Direction*: both.
- *Copy*: none beyond itself. It is the system of record. [20], [3], [49]

NHS England sets retention in the Records Management Code of Practice. [48] GP records of living patients are under “continual retention”, and kept for ten years after death. Adult health records not covered by any other section of the schedule are kept for least eight years. Children’s records are kept until the patient’s 25th or 26th birthday.

Three national services hold copies of parts of it.

**Table 10: National services that hold part of the GP record. [12], [50], [51]**

| Copy | Of what | Holder | Kept for | In the App |
|----|----|----|----|----|
| **SCR** | Current medication, allergies, and adverse reactions, plus additional information where the patient agreed | NHS England, on the Spine | Until the patient declines the additional information by form | No |
| **EPS dispense record** | The prescription and what was dispensed | NHS England; the NHS Business Services Authority (NHSBSA) for payment | For payment and audit | Status and barcode only |
| **App message store** | Correspondence sent by a provider | NHS England, NHS App Messaging Service | For as long as the NHS login exists | Yes |

**SCR:**

- *Stores*: a national copy of the parts of the GP record a clinician may need in a hurry (current medication, allergies, and adverse reactions, plus additional information where the patient has agreed). In June 2020 NHS England Digital put the coverage at over 96% of people in England. A patient may decline additional information by returning a form to the practice.
- *Accepts*: from GP clinical systems, by automatic upload.
- *Serves*: clinicians in direct care, through NCRS, trust portals, 111, and out-of-hours services.
- *Direction*: push in, pull out.
- *Copy*: yes: a summary of GP data held nationally by NHS England, which decides its controller status case by case (Section 5.2). [12], [52], [53]

NHS England names two tiers of summary care record. The core SCR holds name, address, date of birth, NHS number, current repeat medication, and allergies and adverse reactions, with discontinued repeat medication from the last six months and acute medication from the last twelve. The additional information adds significant medical history, immunisations, care plans, anticipatory and end-of-life care, reasonable adjustments, test results, and specialist care such as maternity or mental health; some of it originates outside the practice and reaches the SCR the same way as any other entry, by the practice recording it. [11]

The dispense record appears with the transfer mechanisms in Section 2.3.

### 2.2 Indexes

**Table 11: Index pointers and exclusions. [54], [55], [43], [56]**

| Index | Points at | Asked by | Never holds |
|----|----|----|----|
| **PDS** | The patient: NHS number, demographics, registered GP, nominated pharmacy | Every system in this section; the App | Clinical data |
| **Patient Care Aggregator (PCA)** | Which booking system knows which NHS number; flags for documents and questionnaires | The App | The appointment, the letter, the questionnaire |
| **National Record Locator (NRL)** | A DocumentReference for each shared document | Clinicians | The document |

**PDS:**

- *Stores*: demographics and nothing clinical: NHS number, name, address, date of birth, contact details, registered GP, and nominated pharmacy, across 80 million records, 60 million of them for people currently registered with a GP.
- *Accepts*: registrations and amendments from practices and trusts, and trace requests over PDS MESH. A trace request arrives as a file, and PDS returns a reply.
- *Serves*: more than 150 applications, including every system here and the App.
- *Direction*: in by push, out by pull.
- *Copy*: yes, of demographics only. It is the national index and a national identifier, with no user interface and no record of care. [54], [57]

**PCA:**

- *Stores*: record locators, which say which booking system knows which NHS number so that it can ask only the relevant ones. NHS England’s specification records appointments, referrals, documents, and questionnaires as *transient*, so they pass through and are not kept.
- *Accepts*: from the e-Referral Service, and from trust booking systems and patient portals.
- *Serves*: the NHS App and nothing else. NHS England Digital restricts the API, at present, to its own service: “the patient-facing Patient Care Aggregator API can only be used by our own NHS App”.
- *Direction*: pull on request, push for locators and notifications.
- *Copy*: no: an index of locators. [55], [43]

**NRL:**

- *Stores*: a pointer for each shared document — what it is, who holds it and how to fetch it.
- *Accepts*: pointers that provider organisations publish. The Booking and Referral Standard programme is looking at using the NRL to locate booking and referral records, in place of a copy of the document.
- *Serves*: consumers that search by NHS number, so that a clinician can ask what exists without the content moving.
- *Direction*: push in from the provider, pull for the consumer.
- *Copy*: none: a pointer. [56]

### 2.3 Transfer mechanisms

**Table 12: Transfer mechanisms, their contents and retention. [58], [17], [46], [50]**

| Mechanism | Carries | Direction | Latency | Keeps content |
|----|----|----|----|----|
| **IM1** | Queries and writes against a GP system | Pull, with write paths | Real time | No: a licence condition |
| **GP Connect** | Queries against a GP system; Send Document pushes in | Pull, one push path | Real time | No |
| **MESH** | Files between organisations | Push, store, and forward | Until collected; non-delivery after five days | Until collected |
| **EPS** | A prescription to the dispenser, and status back | Push out, pull status | Not published | Yes: the dispense record |

**IM1:**

- *Stores*: nothing. It is the supplier’s own interface into the system that does.
- *Accepts*: requests from a consumer application that has paired with that supplier and been assured — the Pairing Integration Pack is supplier-specific, and each practice consents to the link for its patients.
- *Serves*: patient-facing applications through its Patient API, and practice-side products through Transaction and Bulk; EMIS adds a Partner API.
- *Direction*: pull, with write paths in the Patient and Transaction suites — booking, repeat requests, filing a document.
- *Copy*: none. The Patient API “cannot be used by the consuming system to view, retain, cache, analyse, process, or store any of the data displayed to the user”. [58], [59]

**GP Connect:**

- *Stores*: nothing.
- *Accepts*: requests from approved consumers.
- *Serves*: clinicians, through Access Record, and patients, through the Patient Facing APIs used by the App.
- *Direction*: pull, except for Send Document, which pushes a PDF the other way into the practice.
- *Copy*: none. The response is assembled from the practice’s own system at the time of the call. It is the national counterpart to IM1: a set of APIs and a mediation service in front of the same practice system, so that a consumer integrates once rather than once per supplier. [44], [60], [46], [45]

**MESH:**

- *Stores*: message files in per-organisation mailboxes until the recipient collects them (up to 50GB per file through the API and Client, a non-delivery report to the sender if nothing collects them within five days, and delivery status the sender can track).
- *Accepts*: any file from any connected organisation, about 22,000 active mailboxes in a month, moving 30 to 60 million messages a month.
- *Serves*: any connected organisation, sending or receiving a file.
- *Direction*: push, store, and forward.
- *Copy*: none. It carries the discharge summary to the practice, the pathology result back to the GP, and the PDS trace. [17], [57], [61]

GP records move with the patient. NHS England Digital records that GP2GP, “part of the Spine secure messaging platform”, “allows healthcare workers to transfer patients’ electronic health records securely and quickly between their old and new practices”. [62] The GP contract “requires practices to use the GP2GP facility for the transfer of patient records between practices”. [63] GP2GP is not used where both practices use SystmOne. [62]

No national service to transfer hospital records between trusts could be found. A trust’s record stays in its own EPR, one per trust (Section 1.6), and a second trust treating the same patient builds its own. Exchange between trusts is limited to the discharge summary. The NHS Standard Contract requires the trust to send the discharge summary to the GP (Section 2.3). [64]

The Transfer of Care standard for acute inpatient discharge governs “the creation and issue of … discharge documents from acute trusts to GP Practice systems”. Conformance with it “is a requirement of the NHS Standard Contract, Service Condition 11” for every acute trust and independent provider of ordinary and day-case admissions. [64]

**EPS:**

- *Stores*: the prescription and its outcome: items, prescriber, nominated dispenser, dispensing status, and the barcode a patient without a nominated pharmacy shows to collect. NHS England states that it “is not a clinical prescribing system”, only “responsible for managing the workflow of prescriptions from prescribers to dispensers”.
- *Accepts*: from prescribers in general practice and, increasingly, in hospitals and community services.
- *Serves*: pharmacy systems, the NHSBSA for payment, and the App for status and the barcode. [65]
- *Direction*: push out to the dispenser, pull for status.
- *Copy*: the dispense record, which the NHSBSA uses to pay pharmacies; over 95% of prescriptions in England are electronic. [50], [19]

### 2.4 Portals

**NCRS:**

- *Stores*: the chargeable status of a patient, and nothing else; everything else it shows comes from another service.
- *Accepts*: birth notifications, which it registers on PDS, and chargeable-status updates from overseas visitor managers.
- *Serves*: clinicians in direct care. NHS England Digital says it gives a clinician “a quick, secure and free to use way … to access national patient information” in a single view.
- *Direction*: pull.
- *Copy*: none: a portal. [66]

## 3 Routine activities

**Table 13: System interactions [5], [12], [50], [54], [55], [56], [17], [66], [49]**

| From | To  | Carries            |
|------|-----|--------------------|
| S1   | C1  | upload             |
| S1   | C2  | prescribe          |
| S1   | I1  | register           |
| I1   | S1  | identity           |
| S1   | T1  | GP2GP              |
| T1   | S1  | discharge, results |
| T2   | P2  | read               |
| P2   | T2  | write              |
| T2   | S1  | queries            |
| C2   | P2  | status             |
| I1   | P2  | demographics       |
| I2   | P2  | appointments       |
| I3   | P2  | pointers           |
| C2   | X1  | dispense           |
| S2   | T1  | discharge          |
| S2   | I3  | pointer            |
| S2   | I2  | slots              |
| I2   | S2  | booking            |
| X2   | I2  | referrals          |
| T1   | I1  | trace request      |
| I1   | T1  | reply              |
| P2   | P3  | link               |
| S2   | P3  | documents          |
| C1   | X3  | summary            |
| T2   | X3  | entries            |
| C1   | P1  | summary            |
| I1   | P1  | demographics       |
| C1   | P3  | summary            |
| P1   | I1  | birth notification |

Each subsection below walks through a different routine activity, using the same ids as shown in the map at Table 13.

### 3.1 Registering at a practice

A patient joins a practice so that one practice holds the record of their care. The practice creates that record in its own system, so that it can treat them from it.

NHS England states that a patient needs no identity document, no proof of address, and no NHS number to register. An NHS number “can make it easier to find your medical records”. [67]

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient | Practice | Name, date of birth, and address, with no identity document required |  | [67] |
| 2 | Practice |  | A trace request, sent as a file; the reply carries the NHS number or reports no match | PDS MESH | [57] |
| 3 |  |  | The registered GP, recorded against the NHS number | PDS | [54] |
| 4 |  |  | Current medication, allergies, and adverse reactions, uploaded automatically | SCR | [12] |

PDS records the registered practice, and the SCR holds a copy of part of the record. The practice also decides what the patient sees in the App (Section 4).

### 3.2 Changing an address or a name

A patient changes their address or name at the practice so that the services that read PDS send to the right one. The practice amends the demographics in its own system, and PDS carries the change out. No clinical data moves.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Practice |  | The new address or name, entered in the practice’s system |  | [54] |
| 2 |  |  | An amendment to demographics | PDS | [54] |
| 3 |  |  | The new address | PDS | *inferred* |

Step 3 is inferred: PDS serves the App, and PDS is the only source of demographics on the map. [54], [49]

PDS holds the new demographics, and the SCR copy is unchanged, because the SCR holds medication and not an address.

### 3.3 Changing the nominated pharmacy

A patient chooses a pharmacy in order to have every prescription sent there. The practice’s record holds that choice, so that EPS can route each prescription to it.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | The pharmacy chosen |  | [65] |
| 2 |  |  | The nomination, written into the record through the write path | IM1 | *inferred* |
| 3 |  |  | The nominated dispenser on the next prescription | EPS | [50] |

Step 2 is inferred: IM1′s Patient API carries the App’s booking and repeat requests into the practice’s system, which holds the nomination. [58], [50]

EPS puts the nomination on each prescription, and keeps it there until the patient changes it.

### 3.4 A repeat prescription

A patient asks for a repeat item in order to have a prescriber issue it without an appointment. A prescriber issues it so that the dispenser can supply it, and EPS carries the prescription there and the outcome back.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | The request for an item |  | [65] |
| 2 |  |  | The request, with the NHS login credentials | IM1 Patient API | [58] |
| 3 |  |  | The request, written into the record | IM1 Transaction API | [58] |
| 4 |  |  | The prescription, once a prescriber has issued it | EPS | [50] |
| 5 |  |  | The prescription, to the nominated dispenser | EPS | [50] |
| 6 |  |  | The dispense record | EPS | [50] |
| 7 |  |  | Status and the barcode a patient shows at collection | EPS | [65] |
| 8 |  | NHSBSA | The dispense record, which payment to the pharmacy depends on |  | [19] |

EPS holds the prescription and its outcome. The NHSBSA pays the pharmacy from the dispense record, and over 95% of prescriptions in England are electronic. [50]

### 3.5 An appointment lookup and booking

A patient asks the App for their appointments and referrals, so that booking one does not need a telephone call. The App asks the Patient Care Aggregator, which asks the locator for the booking system for this patient.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | A request for this patient’s appointments and referrals |  | [55] |
| 2 |  |  | A request about referrals for this NHS number | Wayfinder | [43] |
| 3 |  |  | A request about slots | Wayfinder | [55], [43] |
| 4 |  |  | The referrals |  | [55] |
| 5 |  |  | The slots |  | [55] |
| 6 |  |  | The merged answer |  | [55] |
| 7 |  |  | The booking, where the patient books one | Wayfinder | *inferred* |

Step 7 is inferred: the aggregator answers the lookup, and the booking is the write the App makes where the trust offers one. [43], [58]

NHS England’s specification records appointments, referrals, documents, and questionnaires as transient, so the index keeps none of them. [43] The trust’s booking system holds the appointment.

### 3.6 A referral to a specialist

A practice refers a patient to a specialist so that the specialist can see them. The referral goes to e-RS, and the specialist answers through it so that the practice knows the outcome.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | The referral | e-RS | [68] |
| 2 |  |  | The referral, with the patient’s details |  | *inferred* |
| 3 |  |  | The outcome of the appointment |  | *inferred* |
| 4 |  |  | The outcome, in the practice’s view of the referral |  | *inferred* |

Steps 2 to 4 are inferred: no source describes the whole path. They follow from what e-RS keeps (Section 2), what the App shows of referrals, and the statement that a trust’s record stays in its own EPR. [68], [3], [55]

e-RS holds the referral. The consultation stays in the specialist’s record, and only the outcome comes back.

### 3.7 A discharge

A trust sends the practice a summary of a patient’s admission so that the practice knows what changed in their care. The record of the admission stays where it was made. The NHS Standard Contract requires an acute trust to send the summary. [64]

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | The discharge summary | Transfer of Care standard | [64], [17] |
| 2 |  |  | The discharge summary, collected by the practice | MESH | [17] |
| 3 |  |  | A pointer to the discharge document, where the trust publishes one | NRL | [56] |
| 4 |  |  | The pointer, to a reader searching by NHS number | NRL | [56], [69] |

The practice now holds the summary, and the trust still holds the admission. A patient sees the summary in the App only if the practice has switched access on and the entry was added afterwards. [70]

### 3.8 Moving practice

A patient registers with a new practice so that the new practice holds the whole record when it treats them. GP2GP moves the record over the Spine.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient | Practice | The registration at the new practice |  | [67] |
| 2 |  |  | The whole record, as GP2GP messages | GP2GP, HL7 V3 on the Spine | [62], [61] |
| 3 |  |  | The record, filed into the new system | GP2GP | [63] |
| 4 |  |  | The change of registered practice | PDS | [54] |

The new practice’s system holds the record, and the old practice stops holding it. The GP contract requires practices to use GP2GP. Where both practices run SystmOne, the record does not move at all, because the two share one database. [62], [63]

### 3.9 Unscheduled care

A patient calls 111 or attends an out-of-hours service so that a clinician can treat them while the practice is closed. The clinician reads a national summary or queries the practice’s system directly.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | A request for the summary: medication, allergies, adverse reactions | SCR | [12] |
| 2 |  |  | A query against the practice’s system | GP Connect | *inferred* |
| 3 |  |  | The query | GP Connect | [60] |
| 4 |  |  | The entries the practice holds | GP Connect | [60] |
| 5 |  |  | The entries, back to the clinician | GP Connect | [60] |

Steps 2 to 4 are inferred: the SCR serves 111 and out-of-hours services, and GP Connect’s Access Record is the route to the record. [12], [60]

Neither route writes to the practice’s record. 111 holds the call and its assessment.

### 3.10 Reading the GP record

A patient opens the record in the App to read it without asking the practice for a copy. The practice decides what appears, and the App reads it from the practice’s system through IM1 and keeps nothing.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | An identity, proved through NHS login | NHS login | [71] |
| 2 |  |  | The request for the record, with the NHS login credentials | IM1 Patient API | [58] |
| 3 |  |  | The query against the practice’s record | IM1 | [59] |
| 4 |  |  | The entries added since the practice switched access on | IM1 | [70] |
| 5 |  |  | The record on screen | IM1 | [59] |

The practice’s system holds the record, and chooses what appears and how far back. IM1′s licence condition forbids the consuming system to retain what it displays. [58], [70]

### 3.11 Reading a test result

A laboratory reports a test result to the practice’s system, which holds it. At a later time, with no connection to the report, the patient signs in to the App and reads the result there. NHS England states that patients can see “some GP and hospital ordered test results” in the App, and only entries added since the practice switched access on. [17], [70]

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | The result, sent when the trust’s laboratory reports it | MESH | [17] |
| 2 | Patient |  | A request to see the record, at a later time | NHS login | [71] |
| 3 |  |  | The request for the record, with the NHS login credentials | IM1 Patient API | [58] |
| 4 |  |  | The query against the practice’s record | IM1 | [59] |
| 5 |  |  | The result, as an entry in the practice’s record | IM1 | [70] |
| 6 |  |  | The result on screen | IM1 | [59] |
| 7 |  | Patient | An explanation of what the result means |  | [72] |

Steps 1 and 2 are separate events. The practice holds the result whether or not the patient signs in.

The result is a finding the practice now holds, so the App shows it through the practice’s record. The trust’s EPR is never read (Section 4.7).

### 3.12 Finding a document

A clinician searches by NHS number for a letter held somewhere else, in order to find it without knowing which organisation holds it. The holder publishes a pointer so that the search finds the document, and returns the content when asked.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Clinician |  | A search by NHS number | NRL | [56] |
| 2 |  |  | The pointer: what the document is, who holds it, how to fetch it | NRL | [56] |
| 3 |  |  | A request for the document |  | [69] |
| 4 |  |  | The document | FHIR document reference | [56], [40] |

The index holds pointers and no content. The App shows the documents a trust publishes and opens the trust’s portal for the rest. [69]

### 3.13 Charging an overseas visitor

An overseas visitor manager records that a patient is chargeable, so that the trust can bill for their care. The manager looks the patient up in the national view and records the status there.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Overseas visitor manager |  | A search for the patient, by NHS number | NCRS | [66] |
| 2 |  |  | The patient’s name, address, and NHS number | PDS | [66], [54] |
| 3 |  | Overseas visitor manager | The demographics, with any status already recorded | NCRS | [66] |
| 4 | Overseas visitor manager |  | The chargeable status, recorded in the portal | NCRS | [66] |

NCRS holds the chargeable status and nothing else of its own; the demographics it shows come from PDS. [66], [54]

### 3.14 Asking for a copy

A patient asks each holder for a copy of the record, to see what each one holds. The right is owed by each controller separately.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | A subject access request to the practice | UK GDPR Article 15 | [73] |
| 2 | Patient |  | A second request, to the trust | UK GDPR Article 15 | [73] |
| 3 |  | Patient | A “reasonable and proportionate search” of what the practice holds | Data (Use and Access) Act 2025, s.78 | [74], [75] |
| 4 |  | Patient | A “reasonable and proportionate search” of what the trust holds | Data (Use and Access) Act 2025, s.78 | [74], [75] |

The patient asks twice and receives two copies, which can differ in what they include. The App cannot be used for either of these type of request. [76]

## 4 The NHS App

The NHS App holds no clinical record of its own. It shows data held by other systems: it reads a GP system directly, and it reads national services hosted on the Spine. It keeps the messages sent to it. Patients see a subset of their record. [49], [51]

No route from a trust’s EPR to the App appears on Table 13. A patient sees a trust’s document only where the trust publishes it, or through an entry the practice has filed. The limits are set out in Section 4.7.

The practice and the trust decide what a patient sees. NHS England reports that all 134 acute and specialist acute trusts in England were connected to the App for referrals and appointments in its April 2026 newsletter. In all, 149 trusts were live with some feature, 14 of them mental health trusts. Trusts choose whether to provide letters and questionnaires in the App. The NHS website states that some healthcare providers do not share hospital documents and questionnaires in the App. [77], [69]

### 4.1 NHS login

The App authenticates through **NHS login**, which NHS England Digital describes as “a simple, secure and re-usable way to access multiple digital health and care services” for “patients and the public”. [71] 16.7 million people logged in to the App in England during September 2026, 24% more than in the same month a year before, and 39.3 million were registered. [78] Patients who cannot use it — no smartphone, no email address, or failing online identity proofing — fall back on the rights in Section 5.

### 4.2 Proxy access

GP practices can grant **family and carer access**, also known as proxy access. The NHS website states that a parent, family member or carer “may be able to add someone to your NHS App” to order prescriptions, book appointments, or view all or part of the GP health record, but that “You and the other person need to be registered at the same GP surgery to do this.” [79], [80] Like the rest of digital access, proxy access is arranged by each practice.

### 4.3 The GP record

**Table 28: Sections of the GP record visible in the NHS App. [70]**

| Section in App | What it shows |
|----|----|
| **Prescriptions** | "Medicines record", covering items prescribed and prescription type |
| **Appointments** | "Appointment notes and other updates", covering consultation notes and events |
| **Test results** | Some GP- and hospital-ordered results, with graphs over time |
| **Health conditions** | Allergies, adverse reactions, health conditions (depends on clinical system) |
| **Documents** | Uploaded/pushed documents, plus links to hospital letters |

Access covers entries added since the practice switched the feature on, not the historic record. NHS England Digital states that this applies to “future (prospective) record entries and not historic data”. Practices choose what patients can see and how far back they can see it. [70] A patient who wants more requests the detailed coded record, which the practice also controls, down to the date range and the level of detail. [49]

The record comes from the practice’s clinical system, EMIS Web or SystmOne (Section 1). The App reads it through **IM1**, the supplier’s own interface into that system (Section 2.3). There is no single national endpoint: each supplier publishes its own, a consumer pairs with each separately, and each practice authorises the pairing locally, which is why access is arranged practice by practice. The GP Connect Patient Facing APIs serve practices on Medicus instead. [49], [46], [58], [81]

### 4.4 Hospital data

**Table 29: Hospital and specialist data available in the App, and its origin. [69], [68], [55], [82], [83]**

| Topic | What it shows | In the App | Where the copy sits |
|----|----|----|----|
| **Documents** | Letters and questionnaires from hospitals and specialists | Yes, where the trust provides it | The trust's patient portal, opened from the App |
| **Appointments, referrals, and waiting lists** | From the NHS e-Referral Service and the Patient Care Aggregator | Yes | The national waiting-list store, built from trusts' returns; the trust's booking system for appointments |
| **The hospital clinical record** | The trust's own record of care, in its electronic patient record | No | The trust's system |
| **Local patient portals** | Trust-run record access | Linked, not merged | The trust's portal |

Appointments and referrals come from the e-Referral Service (e-RS) and the Patient Care Aggregator (Section 2). Waiting-list positions and estimated waits come from a national store built from trusts’ statutory returns, so those are a copy rather than a query. Letters and questionnaires arrive as a flag: the App shows the ones the trust publishes and links to the trust’s portal for the rest. The trust’s record itself never appears in the App. [55], [43], [69]

### 4.5 Integrations

**Table 30: Use cases in the NHS App, with the pattern each one follows and whether it reads or writes. [49], [69], [55], [51]**

| Use case | Comes from | Pattern | Direction | Copy kept |
|----|----|----|----|----|
| **GP record** | EMIS Web or SystmOne through IM1; Medicus through the GP Connect Patient Facing APIs | Supplier interface | Read | No; the record stays in the practice system |
| **GP documents and test results** | The same record, where the practice has uploaded a letter or a trust has filed a result | Supplier interface | Read | No |
| **Repeat prescription request** | The practice record for the request; EPS for status and the collection barcode | Supplier interface | Write | No in the App; EPS keeps the dispense record |
| **Appointment booking** | e-Referral Service and the Patient Care Aggregator | Aggregator | Write | No at the aggregator |
| **Appointments, referrals, waiting lists** | e-Referral Service and the Patient Care Aggregator; national waiting-list returns | Aggregator | Read | No at the aggregator; the waiting list is a national copy |
| **Hospital letters and questionnaires** | The trust's patient portal, opened from the App | Link out | None | No; the letter stays in the portal |
| **Messages** | NHS App Messaging Service | Push | Receive | Yes, for as long as the NHS login exists |
| **Nominated pharmacy** | PDS, with NHS Service Search for the choice | National API | Read and write | No in the App; it is a PDS record |
| **Organ donation decision** | NHS Blood and Transplant | National API | Write | No in the App; held by NHS Blood and Transplant |

NHS England’s specification lists three integration patterns for the App’s twenty integrations. Figure 15 sets them out, splitting the API pattern by which organisation holds the interface.

- **National API.** The App calls the NHS API platform, which calls the producer, with the NHS login ID token, and formats the answer for the screen.
- **Supplier interface.** The GP record, its documents and test results, and the repeat request go through IM1 to the practice’s system.
- **Aggregator.** The Patient Care Aggregator asks the e-Referral Service and the trust’s booking system, merges the answers and keeps none of them.
- **Embedded web application.** The App frames another organisation’s site and signs the patient in once through NHS login. The data never passes through the App.
- **Link out.** The App opens a browser window.
- **Push.** A sending organisation pushes a message, and the App holds it for as long as the NHS login exists. [51]

Health information, service search, 111, online consultation, vaccination booking, the national data opt-out, Be Part of Research, the proxy-application pilot, and the Digital Health Check are external web pages, embedded or opened in a browser. Only the first three patterns put NHS data on a screen the App controls. Embedded web application and link out hand the patient to another organisation’s page, and push stores a message rather than a record.

The SCR and NCRS are clinician-facing and have no patient route, so a medication list in the App came from the practice’s system rather than from the national summary. [12], [66] The Federated Data Platform appears only as a destination. NHS England states that the App sends anonymised analytics to it. [49]

**Figure 15: Patterns of exchange between the NHS App and the organisations behind it.**

### 4.6 App architecture

NHS England runs the App as one of the National Digital Channels. [49] The Department of Health and Social Care announced the App in July 2018. NHS Digital and NHS England developed it, and Kainos worked on design and delivery, through the beta and after launch. [84], [85]

The iOS and Android apps are native shells around a web application. The web layer holds the business logic, and the native shell supplies biometrics, notifications, file storage, the calendar, and the camera used at registration. The same web layer serves a browser, so the App runs on a desktop, with some features mobile only. [49]

The service runs on Microsoft Azure in two UK regions, mostly on Azure Kubernetes Service, with serverless components for the rest. Traffic arrives through Akamai and a Kona web application firewall, and Azure Traffic Manager. The platform adds and removes capacity as load changes. [49]

The App hands authentication to NHS login over OAuth. [49] Registration checks a passport or driving licence and a liveness test through iProov. NHS login proofs accounts to p0, p5, or p9. p5 proves identity from answers to questions; p9 proves it by matching the person to the photo on their document. The App accepts p5 and p9. GP systems lift an account to p9 after the IM1 linkage check. [49]

NHS England counts three integration patterns: API, responsive web, and link out. [49] Many APIs are reached through the NHS API management platform, which handles authentication with NHS login. Third-party services send messages through the NHS App API, which is how NHS Notify reaches the App. [49], [86]

### 4.7 Limitations

**The trust’s record.** The App does not read it. A hospital’s contribution arrives as a copy: a document or a questionnaire the trust publishes, which the App lists, or an entry the practice has added to its own record, such as a test result (Section 3.11). [69], [55]

**The historic GP record.** The App shows entries added after the practice switched access on. It shows nothing from before that date unless the patient asks for the detailed coded record; the practice then sets what it contains. [70], [49]

**Mental health records.** A mental health trust joins the App the same way an acute trust does. Of the 149 trusts live with some feature in April 2026, 14 were mental health trusts. [77]

**Prescription tracking.** 3,376 pharmacy sites were live with the national tracking service in October 2026, 32% of the total. The rest had no tracking. [78]

**Vaccination booking.** The App stopped taking COVID-19 and flu vaccination bookings in September 2026 and restored flu booking on 7 December 2026. The release note of 24 September 2026 records the removal without giving a reason. [72]

### 4.8 Release history

The App was in private beta by September 2018 and in the Apple and Google stores in December 2018. [85] NHS England began the public rollout on 23 January 2019; it was expected then that most practices would be live between April and June and all of them by 1 July 2019. [87]

By December 2023, its fifth anniversary, 33.6 million people had registered, and there were 25.8 million monthly logins in November 2023. [88]

NHS England’s release notes list 113 releases between 10 January 2023, version 2.26, and 7 December 2026, version 4.88. In 2026 there were 37, one every nine days. Most fix bugs, change wording, or widen accessibility; features arrive between them. [72]

In October 2026 the App had 39.6 million registered users, 101.8 million login sessions, and 8.0 million repeat prescription orders. [78]

## 5 Patients’ rights and supplier obligations

Access is a copy on request. Each organisation owes it separately. Exemptions apply, and the right is not continuous digital access. [89], [90]

**Legal right.** NHS England states: “You have a legal right to ask for a copy of the personal information a health or care organisation holds on you.” [89]

**Legal basis.** The right derives from the UK General Data Protection Regulation (UK GDPR), Article 15, and the Data Protection Act

1.  [91], [90]

**Practical terms.** Access is in most cases free, must be answered within one month of receipt, and can be extended by up to two further months where necessary, if the request is complex or the controller receives several requests of the same kind from the person. [75] Since 5 February 2026 the one-month period has paused while a controller awaits clarification of the request. [92]

**Exemptions.** The Information Commissioner’s Office (ICO) recognises an exemption where disclosure “would likely cause serious harm to the physical or mental health of any person”. This is the serious harm test. A health professional may apply it. Anyone else may rely on it only with an opinion from the appropriate health professional, obtained within the last six months. There are further rules on third-party information such as family members, on information processed by a court, and on information given in the expectation that it would not be disclosed. [90]

**The Data (Use and Access) Act 2025.** The Act inserted Article 15(1A) into the UK GDPR, which bounds the duty: the controller must make a “reasonable and proportionate search” of the information it holds. [73] It added a legal professional privilege exemption to the law enforcement provisions of the Data Protection Act 2018 (section 45A); the UK GDPR right of access already excluded privileged material under paragraph 19 of Schedule 2 to that Act. [74], [93], [94]

**Other rights.** Access is Article 15 of UK GDPR. The remaining individual rights — rectification of inaccurate data (Article 16), erasure (Article 17), restriction (Article 18), portability (Article 20), and objection (Article 21) — are owed by the same controllers. [95] A patient corrects an error by identifying which system holds it and asking that organisation, not “the NHS”. The rights regime matches the fragmented storage described in Section 1.

### 5.1 Automatic online access

GP practices must give patients online access to new record information, subject to the exceptions in the regulation, under **regulation 71ZA** of the National Health Service (General Medical Services Contracts) Regulations 2015. Statutory Instrument 2020/226 inserted it on 1 April 2020 and Statutory Instrument 2023/449 substituted it on 15 May 2023. [96], [97], [98], [53]

Automatic access covers prospective entries. A patient asks the practice for the historic coded record, and uses a subject access request for what the practice will not show. [96], [53]

The practice decides which parts of the record to show; Section 4 sets out what the App displays. [70]

The House of Commons Library describes the position as legal rights plus “plans to improve data sharing in the NHS in England”, and says the government intends to create a single patient record. [99]

### 5.2 Controllers and processors

Patients’ rights are owed by the data controller, the organisation that decides why and how the record is used. Suppliers are typically processors, and the obligations that reach them do so indirectly, through NHS contracts, framework terms, and mandated information standards. [76], [100]

NHS England Digital publishes guidance on identifying controllers and processors because the distinction decides which party owes the right of access. A supplier processing data on a trust’s instructions is a processor. [76]

One trust’s standard supplier contract states that “The Trust acts as the Data Controller”, with the supplier as processor. A patient’s Article 15 request therefore goes to the practice or trust. In the typical processor arrangement the supplier owes the patient no freestanding duty and is not the one to answer the request, though controller status is decided case by case, and a supplier processing data for its own purposes would itself be a controller for that processing. [100], [76]

### 5.3 Supplier obligations

**Table 31: Mechanisms that bind technology suppliers, directly or indirectly. [96], [53], [101], [44], [102], [103], [104], [105], [106]**

| Mechanism | Binds | What it actually requires | Patient access? |
|----|----|----|----|
| **GP Contracts Regs 2015, reg 71ZA** | GP practices (controllers) | Give registered patients online access to prospective coded record info; configure clinical systems to allow it | Yes, but indirect and prospective-only |
| **Digital Care Services / GP IT Futures framework** | Foundation suppliers (Optum/EMIS, TPP) | Must provide an "interface mechanism" so third-party suppliers can read/extract/write GP data | Indirect, supplier-to-supplier via a Model Interface Licence; the Patient Facing Services APIs let a consumer application show a patient their GP record, and PKB describes copying GP data into its own record |
| **GP Connect compliance & governance** | Consumer systems | Assurance, clinical safety, and information governance prerequisites before accessing GP data | Indirect: the Patient Facing APIs serve the App |
| **NHS Standard Contract (Service Conditions / General Conditions, 2026/27)** | Providers (trusts) | Data protection, information provision, and service standards; the General Conditions flow data-protection terms to sub-contractors (GC21.16) and Annex B is the Provider Data Processing Agreement | No direct patient-access clause identified |
| **Data Security and Protection Toolkit, Data Security Standard 10 ("Accountable suppliers")** | NHS organisations | Must have appropriate contracts with their suppliers | No |
| **Section 250 of the Health and Social Care Act 2012 information standards** | Bodies and IT providers that a standard names | Must implement mandated standards (e.g. UK Core FHIR) | Enables but does not entitle |

Patient-facing access is a product feature. Each trust decides whether to offer it. [82], [83]

## 6 Patient data standards

NHS England publishes standards in a national directory. [42] Some carry legal force as information standards published under section 250 of the Health and Social Care Act 2012; the Data Security and Protection Toolkit (DSPT) binds through the NHS Standard Contract instead. [105], [107] The binding core for records is SNOMED CT (Systematized Nomenclature of Medicine Clinical Terms) for clinical coding, UK Core FHIR R4 for exchange, PDS and the NHS Number for identity, dm+d for medicines, and the DSPT for security. [108], [109] Section 1.9 covers how those standards travel between systems.

NHS England publishes the **NHS Standards Directory**, which lists standards that “help data work together for users in health and adult social care within England”. Its roughly 90 topics run from access to records and continuity of care through coding, demographics, messaging, and referrals to security, vaccination, and women’s health. [42]

**Table 32: Main standards relating to patient records. [40], [110], [107], [111], [112], [113], [114], [41], [115], [108], [109], [116], [117]**

| Standard | Role | Legal basis |
|----|----|----|
| **HL7 FHIR ("a standard for health care data exchange, published by HL7®")** | The modern exchange standard | Listed in NHS Standards Directory |
| **UK Core FHIR Release 4** | The UK profile of FHIR. "Underpins the development, maintenance and publication of the UK Core Fast Healthcare Interoperability Resources (FHIR) standard" | DAPB4020 Amd 33/2021, approved by the Data Alliance Partnership Board "under section 250 of the Health and Social Care Act 2012" |
| **HL7 v2** | Legacy messaging | Not mandated |
| **SNOMED CT** | Clinical terminology/coding | National information standard |
| **dm+d** | Dictionary of medicines and devices | National standard |
| **PDS / NHS Number** | Identity and demographics | National service and standard |
| **OPCS-4 (Office of Population Censuses and Surveys Classification of Surgical Operations and Procedures) and ICD-10 (International Classification of Diseases)** | Secondary-care procedure/diagnosis coding | National standards |
| **GP Connect** | GP data access APIs | National service and assurance regime |
| **BaRS (Booking and Referral Standard)** | Referrals | National standard |
| **NCRS / SCR** | National care records views | National services |
| **MESH** | National messaging | National service |
| **Data Security and Protection Toolkit** | Cyber security and information governance assurance | Contractual/regulatory |
| **NHS Service Standard point 17** | "Make your service interoperable" | Mandatory for NHS-built services |
| **openEHR** | Clinical modelling approach, used by some NHS organisations and vendors | Not a mandated national standard |
| **Professional Record Standards Body (PRSB) record standards, such as About Me** | Record content/care-set models | Published standards |

Three authors from INTEROPen, the openEHR Foundation, and the Ripple Foundation wrote in March 2019: “Poor interoperability between health and social care applications remains a critical barrier to the effective digitisation of health and social care. Whilst HL7 FHIR is rapidly becoming established as the preferred data exchange standard in the UK, a number of NHS organisations and vendors are deploying applications built on the openEHR standard.” A 2023 review in Future Healthcare Journal records openEHR deployments in London and Wales alongside FHIR. [115], [118]

## 7 The devolved nations

The systems and counts in Section 1 describe England. The other three nations and the Isle of Man hold their records differently: each keeps them in a few hundred practices and a few dozen trusts or health boards.

**Table 33: Patient-record arrangements in the four nations of the United Kingdom, December 2026. The Isle of Man is described at the end of the section. The populations are Office for National Statistics mid-2025 estimates; practice counts from each nation’s own source; Section 1 gives 6,215 practices and the trust EPR instances, and the section 250 row of the obligations table comes from the Act. [119], [120], [121], [122], [105]**

| Nation | Population | GP practices | Primary care records | Secondary care records | Patient access |
|----|----|----|----|----|----|
| **England** | 58.8m (mid-2025) | 6,215 | Two suppliers: EMIS Web, SystmOne (~99%) | 209 EPR instances across ~31 named systems | NHS App: prospective GP entries; trust portals ad hoc |
| **Scotland** | 5.5m | 887 (Apr 2025) | One national system (Vision 3); 67% of practices use it (Dec 2026) | Per health board; national summaries (Emergency Care Summary, Key Information Summary) | MyCare.scot (nationwide Apr 2026; app from June 2026) |
| **Wales** | 3.2m | 368 (end 2025) | One system: EMIS Web (all practices, June 2026) | National services: Welsh Clinical Portal, Welsh Nursing Care Record | NHS Wales App (\>750,000 registered users; NHS login) |
| **Northern Ireland** | 1.9m | 305 (Mar 2025) | Own systems; outside encompass | One record for all: encompass (Epic), live in all trusts (May 2025) | My Care portal (~300,000 users, ~15% of adults) |

### 7.1 Scotland

Scotland had 887 GP practices in April 2025, and is consolidating them onto a single clinical system. The 2019 GP IT framework, £65m across three suppliers, collapsed to one. Microtest and EMIS pulled out, and INPS, whose Vision Digital Health described as “the main GP software for Scotland”, entered administration and was bought by OneAdvanced. [120], [123], [27] Practices have been migrating to Vision 3 since August 2025; four health boards had fully moved and about 67% of practices were on it by December

1.  Pamela Doran, practice manager at Kenmure Medical Practice in

Bishopbriggs, said: “We are using a product that is not fit for purpose and we have real safety concerns around this.” One health board’s FOI response showed Vision “may silently replace the original dosage instruction with its default” on a copied methotrexate prescription. The British Medical Association (BMA) says it is “extremely concerned by the level of disruption experienced by some practices”. The health secretary said the system was performing safely for hundreds of practices in Scotland and that reported incidents were falling. [123]

The national programmes the Cabinet Secretary described to Parliament are platform- and data-level — the National Digital Platform, a National Clinical Data Store, an Integrated Social Care and Health Record, regional clinical portals — plus national summaries. The Cabinet Secretary wrote to the Health, Social Care and Sport Committee on 17 January 2024 that community pharmacists “can now access the Emergency Care Summary (ECS) and Key Information Summary (KIS)”, Scotland’s analogues of the SCR. [124]

MyCare.scot, which Digital Healthcare Scotland calls its “Digital Front Door”, launched for a dermatology cohort in NHS Lanarkshire in December 2025, went nationwide in April 2026 and reached the app stores in June 2026. The first version shows medications, allergies, and vaccination history, and appointment booking is reported to be years away. [125], [126], [127]

### 7.2 Wales

Wales had 368 GP practices at the end of 2025, and since June 2026 every one of them uses EMIS Web, after 193 practices were migrated from Vision in what DHCW called “the move to a single clinical system across Welsh primary care”, with more than 1.75 million patient records moved. [128], [121], [129] Digital Health and Care Wales (DHCW) runs the national services above them. DHCW states that the Welsh Clinical Portal “gives NHS health professionals in Wales access to patients’ digital health records in one place”. [130] The Welsh Nursing Care Record has standardised nursing documentation since 2021. [131]

Wales also uses the Spine, which “supports the IT infrastructure for health and social care in England, Wales and Isle of Man”. [5] On 29 September 2026 DHCW reported that community pharmacies in Wales are now able to receive Electronic Prescription Service prescriptions. Full GP implementation was targeted for November 2026, and DHCW has published no confirmation that the target was met. [132], [131] Patients use the NHS Wales App, which DHCW reports has more than three-quarters of a million registered users. NHS Wales states that it authenticates through NHS login, which “is provided by NHS England and is not currently available in Welsh”, and it shows the practice’s summary care record, medicines, and allergies, with fuller record access where the practice enables it. Patients Know Best (PKB), the patient-held record of Section 8.3, is integrated into the NHS Wales App as well as England’s. [131], [133], [134], [135]

### 7.3 Northern Ireland

Northern Ireland replaced its trusts’ records rather than connecting them. The encompass programme, built with Epic, completed region-wide go-live in May 2025; the Department of Health says it “allows for a single digital care record for every citizen in Northern Ireland who receives health and social care”. Implemented first in the South Eastern Trust, it now runs hospital and community care. [136] Primary care is not part of it: the Department of Health states that “Primary Care is not currently using encompass”, so the 305 GP practices keep their own systems while hospital and community care run on one. [136], [122]

The patient side is My Care, the portal the Department of Health says allows almost 300,000 people — around 15% of the adult population — to “view medication, appointments and some test results online”. [136]

### 7.4 Isle of Man

The Isle of Man sits inside the Spine’s geography: NHS England Digital’s directions record the island’s access to the NHS App and NHS login, and its GPs run a patient IT system supplied through the Isle of Man Government. [137], [138]

## 8 Current initiatives

Several initiatives address the gap in Section 5, where access is owed by each controller separately. Two are national programmes and one is a patient-held record (Section 8.3). Each sits above the existing records rather than replacing them.

### 8.1 Single Patient Record

The SPR will join patient data from existing source systems into one record, available to clinicians and to patients. [13], [139] NHS England states: “From 2028, we expect people to start viewing their SPR data through the NHS App.” [140]

The Health Bill, introduced in May 2026, would supply the statutory framework. It establishes the purpose of the SPR, to bring patient information from existing sources together and make it available to patients and to their providers. It allows the Secretary of State to specify in regulations who can and must share data with the record, who can see it, and how the system is enforced. [13] As of December 2026 the bill has finished its Commons stages and is in Lords committee. [141], [142] The same bill abolishes NHS England and transfers its functions to the Department of Health and Social Care and to integrated care boards. [143], [141]

The Bill’s fact sheet states that the approach to the SPR will be “interoperable by design, so NHS systems work seamlessly together”. [13]

The SPR is to be built on existing EPRs and shared care records rather than replacing them, delivered through contracts with multiple suppliers and no single supplier dominating. It will be rolled out first along the maternity and frailty pathways. [13]

The Department of Health and Social Care gives three dates:

- By March 2027, clinicians are to have improved access to records for at least 80% of patients, by connecting existing shared care records.
- From 2028, the ambition is that patients view a *core set* of their data in the NHS App.
- By 2030, the goal is that the whole population of England has access to the full range of data. [13]

### 8.2 Federated Data Platform

The Federated Data Platform (FDP) is separate from the SPR. It is an operational analytics platform, awarded in November 2023 to a consortium led by Palantir. The award notice gives the value as £182,242,760, says it is not a committed amount, and forecasts up to £330m. The platform connects operational information across the NHS and does not hold the patient record. [7], [144], [139]

NHS England published the contract in January 2024, 586 pages long. Digital Health News reported that it “blocks out significant parts of the content, including most of the information under the heading ‘protection of personal data’”; it was republished with fewer redactions in March

1.  [145], [146]

In November 2026 the government announced it would not exercise the February 2027 break clause, so the contract runs until March 2029 with a fresh procurement planned from the second half of 2027. At that point 170 trusts were viewing data through the platform and 142 were live. [147] The chair of the Commons Science, Innovation and Technology Committee called the decision “deeply disappointing” and said it reinforced concerns about “vendor lock-in”. [148]

### 8.3 Patient-held records

The SPR and the FDP aggregate data held by other systems. A third category puts the patient at the centre of the aggregation. Patients Know Best (PKB), a social enterprise “established … in 2008” by Dr Mohammad Al-Ubaydli, describes itself as “the world’s largest Personal Health Record (PHR) solution”. PKB reports 8 million registered patients, one in six adults across England and Wales, and “over 33 million test results every month”. In the 6B register’s patient-portal category (Section 1.8), PKB is the second most-used of 29 products, with 31 trust implementations. [135], [149]

PKB describes itself as aggregating “data from public and private sector organisations, medical devices and wearables, alongside patient entered data, all in a single patient record”, and as having “the unique ability to securely share their data with any individual or organisation anywhere in the world”. [135] Since May 2025 anyone aged 16 or over in England can copy their GP data in — PKB reports that “over 5 million patients have requested” it — via the IM1 Patient Facing Services API, integrated with both EMIS and SystmOne. A PKB record can therefore combine the GP view with the letters and results of every trust that has bought in. [135], [106], [150]

It is free to patients. PKB states: “It is paid for by organisations such as your hospital, health board or local practice”. The record is integrated “into the NHS App in England from 2020 and more recently the NHS Wales App”. [151], [135] Most registered patients do not log in. One in three registered patients logged in at least once a month in July 2026, up from a baseline of one in four. PKB also reports that it has “launched as the single digital patient record for all 20 million citizens of Lagos State, Nigeria”. [135]

The difference from the SPR is custody. The SPR will show patients a view of data that others hold; PKB makes the patient the point of aggregation and sharing, and has done since before either national programme existed. It cannot reach the records of organisations that have not bought in. Coverage remains trust by trust and practice by practice.

## 9 Outages and ransomware attacks

Three incidents took a hosted service offline:

- In August 2022, ransomware at Advanced — whose products include the CareNotes EPR in Section 1.6 — took hosted NHS software offline, including 111, and data was stolen. [152]
- In June 2024, ransomware at Synnovis, a pathology provider co-owned by Guy’s and St Thomas’ and King’s College Hospital trusts, disrupted blood testing across south-east London and postponed thousands of appointments and procedures across the affected trusts. [153]
- On 4 November 2024, an EMIS outage left practices on a system used at “more than half of practices across the country” unable to see records or book appointments; one GP described “a recurrent issue, with the EMIS system going down four or five times in 2024”. [154]

## 10 Summary

England keeps a patient’s records in several places. About 6,215 GP practices hold the longitudinal record on EMIS Web or SystmOne. [20] Each of about 200 trusts holds its own EPR, and two of the 209 rows record none. [3] The Spine services hold a summary of GP data in the SCR, which in June 2020 NHS England Digital put at over 96% of people in England, and indexes of demographics and of document locations. [52], [54], [56] The dispense record holds what was dispensed. [50] Controller status is decided for each holder separately, so a patient requests, views, and corrects each copy separately. [76]

The NHS App shows GP entries added since the practice switched on access, and the appointments, referrals, letters, and questionnaires that a trust publishes. It keeps the messages sent to it and shows no part of a trust’s EPR. [70], [69], [51]

Wales moved every practice to EMIS Web in June 2026. [129] Scotland is moving its practices to Vision 3, with about 67% on it by December 2026. [123] Northern Ireland runs hospital and community care on one record, encompass, for a population of 1.9 million; its GP practices keep their own systems. [136], [119] England kept two GP system suppliers and approved a third, Medicus Health, in June 2025. [24], [81]

The Single Patient Record will join data from existing systems, with patients viewing a core set in the App from 2028 and the full range by 2030. [13] Until then, Patients Know Best (PKB), with 8 million registered patients, aggregates records for the organisations that have bought in. [135]

## 11 Glossary

All terms in alphabetical order. The appendix groups them by type.

Type codes: Or organisation, Pr programme, Se service, Sy system, In interface, St standard, Te terminology, La law.

| Term | Expansion | Type | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|----|
| **111** | NHS 111 | Se | Urgent care telephone and online service. | An NHS service; one of the care settings approved to view the SCR. | England; used by patients and by clinicians. | [12] |
| **6B** | 6B | Or | Digital health consultancy that publishes a register of trust EPRs. | Compiled from FOI responses and news reports, February 2026. | England; lists 209 trusts of the 214 it says it covers. | [3], [155] |
| **AVT** | Ambient voice technology | Sy | Turns dictation into clinical notes. | One of the system categories in the 6B register. | English trusts. | [38] |
| **BaRS** | Booking and Referral Standard | In | FHIR API for referrals and bookings. | Programme named by the 111 Referral Standard entry in the standards directory. | England. | [42] |
| **BMA** | British Medical Association | Or | Professional body for doctors. | Commented on the Vision 3 rollout in Scotland. | UK. | [123] |
| **CareNotes** | CareNotes | Sy | EPR from Advanced, used by mental health trusts. | Three trusts in the 6B register. Advanced's hosted NHS software, including 111, went offline in the August 2022 ransomware attack. | English trusts. | [155], [152] |
| **Cegedim** | Cegedim | Or | Parent of INPS, the supplier of Vision. | INPS, its British subsidiary, went into administration in December 2024. | England and Scotland. | [27] |
| **Clinical decision support** | Clinical decision support | Sy | Prompts and checks at the point of care. | One of the system categories in the 6B register. | English trusts. | [38] |
| **DAPB** | Data Alliance Partnership Board | Or | Board that approves information standards. | Approves standards under section 250 of the Health and Social Care Act 2012. | England. | [107] |
| **DAPB4020** | DAPB4020 | St | Information standard that mandates the UK Core FHIR profile. | Amendment 33/2021, approved by the Data Alliance Partnership Board. | England. | [107], [110] |
| **Data (Use and Access) Act 2025** | Data (Use and Access) Act 2025 | La | Amends UK GDPR, including Article 15 on access. | Inserted Article 15(1A); section 76 commenced 5 February 2026. | UK. | [92], [74] |
| **Data analytics platform** | Data analytics platform | Sy | Reports on operational and clinical data. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Data Protection Act 2018** | Data Protection Act 2018 | La | Sets the UK data protection framework alongside UK GDPR. | Royal Assent 23 May 2018; Schedule 2 paragraph 19 excludes privileged material from the right of access. | UK. | [90] |
| **DHCW** | Digital Health and Care Wales | Or | National digital body for NHS Wales. | Runs the Welsh Clinical Portal, the Welsh Nursing Care Record, and the NHS Wales App. | Wales. | [131], [130] |
| **Diagnostic order communications** | Diagnostic order communications | Sy | Sends test requests to laboratories and imaging. | One of the system categories in the 6B register. | English trusts. | [38] |
| **dm+d** | Dictionary of medicines and devices | Te | NHS list of medicines and devices, each with a code. | A national standard; SNOMED CT codes identify the same products. | UK. | [42], [113] |
| **DSPT** | Data Security and Protection Toolkit | St | Self-assessment of security and information governance for NHS organisations. | Data Security Standard 10 requires organisations to hold contracts with their suppliers. | England; contractual and regulatory. | [104] |
| **E-rostering** | E-rostering and clinical workforce | Sy | Schedules staff rotas. | One of the system categories in the 6B register. | English trusts. | [38] |
| **e-RS** | NHS e-Referral Service | Se | Referral and booking service. | Queried by the Patient Care Aggregator on the patient's behalf. | England. | [55], [41] |
| **ECS** | Emergency Care Summary | Se | Scotland's summary of GP record information that community pharmacists can view. | Community pharmacists can access it. | Scotland; community pharmacists can view it. | [124] |
| **ED** | Emergency department system | Sy | Records attendance and treatment in an emergency department. | One of the system categories in the 6B register. | English trusts. | [38] |
| **EDMS** | Electronic document management system | Sy | Stores and indexes scanned and electronic documents. | One of the system categories in the 6B register. | English trusts. | [38] |
| **EMIS** | EMIS | Or | Supplier of EMIS Web, owned by Optum. | Branded Enlivio Health EMIS in the 6B register. | England. | [20], [155] |
| **EMIS Web** | EMIS Web | Sy | Optum's GP system, one of the two that hold most English GP records. | About 60% of practices. | England. | [20], [28] |
| **encompass** | encompass | Se | Northern Ireland's single care record, built with Epic. | Region-wide go-live in May 2025. | Northern Ireland; primary care is outside it. | [156], [136] |
| **Epic** | Epic | Or | US supplier of an EPR product. | Entered the NHS at Cambridge in 2014 and Great Ormond Street in 2017; built encompass for Northern Ireland. | England and Northern Ireland. | [33], [32], [156] |
| **ePMA** | Electronic prescribing and medicines administration | Sy | Records prescribing and medicine administration inside a trust. | One of the system categories in the 6B register. | English trusts. | [38] |
| **EPR** | Electronic patient record | Sy | A trust's own record of care, held in one system per trust. | Products date from the 1990s; the NPfIT-era ones remain in use. | England; one per trust, usually. | [155], [1] |
| **EPS** | Electronic Prescription Service | Se | Moves a prescription from prescriber to dispenser and keeps the dispense record. | Pays pharmacies through the NHSBSA. | England; Wales from 2026. Pharmacies claim payment through it. | [50], [19], [132] |
| **FDP** | Federated Data Platform | Se | Operational analytics platform across the NHS. | Palantir, awarded December 2023 at £182,242,760; contract to March 2029. | England; 142 trusts live in November 2026. | [7], [144], [147] |
| **FHIR** | Fast Healthcare Interoperability Resources | St | Standard for exchanging health care data. | Published by HL7; Release 4 is the current UK basis. | International; the UK profile is UK Core. | [40], [111] |
| **FOI** | Freedom of Information Act 2000 | La | Right of access to information held by public authorities. | Used to obtain trust EPR lists and NHS England counts. | UK. | [34], [3] |
| **GDPR** | UK General Data Protection Regulation | La | Data protection regime; Article 15 is the right of access. | Retained EU law as amended by the Data Protection Act 2018. | UK. | [90], [157] |
| **GP Connect** | GP Connect | In | National APIs and a mediation service in front of GP systems. | Access Record for clinicians; Patient Facing APIs for patients; Send Document pushes a document into a practice. | England. | [44], [46] |
| **GP2GP** | GP2GP | Se | Transfers a patient's GP record between practices. | Used for the transfer between practices; not used where both practices run SystmOne. | England. | [62] |
| **HIVE** | HIVE | Sy | Integrated EPR at Manchester University NHS Foundation Trust. | Replaced over 1,000 systems across 10 hospitals. | England. | [21] |
| **HL7** | Health Level Seven | Or | Standards body that publishes FHIR and HL7 v2. | FHIR is its current standard; v2 remains in use for legacy messaging. | International. | [111], [40] |
| **HSCA** | Health and Social Care Act 2012 | La | Act whose section 250 provides for information standards. | Standards made under it are mandatory for anyone processing NHS data. | England. | [107], [113] |
| **ICB** | Integrated Care Board | Or | NHS organisation that plans health services for its local population. | One in each integrated care system area, in place since 1 July 2022. | England. | [158] |
| **IAM** | Identity and access management | Sy | Controls who can reach which system. | One of the system categories in the 6B register. | English trusts. | [38] |
| **ICD-10** | International Classification of Diseases, 10th revision | Te | Diagnosis coding for secondary care. | Maintained by the World Health Organization; mandated nationally for use across the NHS. | UK. | [116] |
| **ICO** | Information Commissioner's Office | Or | UK regulator for data protection and freedom of information. | Publishes guidance on subject access and on the serious harm exemption. | UK. | [90], [157] |
| **IM1** | Interface Mechanism 1 | In | A supplier's own interface into its GP system, used by consumer applications. | Digital Care Services framework, 2020; replaced the GPSoC interface arrangements. | England; each supplier publishes its own, and each practice authorises the pairing. | [101], [58] |
| **INPS** | INPS | Or | Supplier of Vision. | Entered administration and was bought by OneAdvanced. | England and Scotland. | [27], [123] |
| **INTEROPen** | INTEROPen | Or | Collaboration of NHS organisations and suppliers promoting open standards. | Published a paper with the Ripple Foundation on FHIR and openEHR. | UK. | [115] |
| **ITK3** | Interoperability Toolkit 3 | In | Messaging specification for clinical documents. | Named in the standards directory. | England. | [42] |
| **KIS** | Key Information Summary | Se | Scotland's key information summary that community pharmacists can view. | Community pharmacists can access it. | Scotland; community pharmacists can view it. | [124] |
| **LIMS** | Laboratory information management system | Sy | Manages specimens and results in a laboratory. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Lorenzo** | Lorenzo | Sy | EPR product from Dedalus. | NPfIT-era; eight trusts; Dedalus announced it would cease offering it and switch to ORBIS. | English trusts. | [4], [29] |
| **Medicus** | Medicus | Sy | GP clinical system from the first new entrant under the TIF. | Approved June 2025; four sites and 42,000 patients. | England; served through the GP Connect Patient Facing APIs. | [20], [46] |
| **MEDITECH** | MEDITECH | Or | US supplier of the Expanse EPR. | Eleven trusts in the 6B register; a newer NHS entrant. | England. | [155] |
| **MESH** | Message Exchange for Social Care and Health | Se | NHS England's national file transfer service, run as a mailbox per organisation. | About 22,000 active mailboxes a month and 30 to 60 million messages a month. | England, Wales, and the Isle of Man. | [17], [18] |
| **MIS** | Maternity information system | Sy | Records antenatal, delivery, and postnatal care. | One of the system categories in the 6B register. | English trusts. | [38] |
| **My Care** | My Care | Se | Patient portal for Northern Ireland. | About 300,000 users, around 15% of the adult population. | Northern Ireland. | [136] |
| **MyCare.scot** | MyCare.scot | Se | Scotland's national patient app. | Dermatology cohort in December 2025; nationwide April 2026; app stores June 2026. | Scotland. | [125], [126] |
| **NCRS** | National Care Records Service | Se | NHS England's clinician-facing view of the national services. | A Spine service with no patient route. | England. | [66] |
| **NHS App** | NHS App | Se | Patient application that shows data held by other systems. | 16.7 million users in England in September 2026. | England; also used in the Isle of Man. | [49], [159] |
| **NHS login** | NHS login | Se | Patient identity and single sign-on for NHS services. | Used by the NHS App, the NHS Wales App, and patient-held records. | England, Wales, and the Isle of Man. | [71] |
| **NHS Standard Contract** | NHS Standard Contract | St | Contract terms for NHS-funded services, including data protection and discharge duties. | Service Conditions and General Conditions, 2026/27. | England. | [102], [103] |
| **NHS Wales App** | NHS Wales App | Se | Patient app for Wales. | More than 750,000 registered users; authenticates through NHS login. | Wales. | [133], [131] |
| **NHSBSA** | NHS Business Services Authority | Or | Pays pharmacies for dispensed prescriptions. | Receives dispense records from the Electronic Prescription Service. | England. | [19] |
| **NPfIT** | National Programme for IT | Pr | Centrally specified NHS information systems bought under large contracts. | Launched 2002; dismantled 2011 with a forecast cost of £9.8 billion. | England. | [1], [2] |
| **NRL** | National Record Locator | Se | Index of pointers to shared documents. | Consumers search by NHS number and fetch the document from the holder. | England. | [56] |
| **OneAdvanced** | OneAdvanced | Or | Supplier that bought the Vision EPR business in 2025. | Completed the purchase of certain INPS assets relating to Vision in August 2025. | England and Scotland. | [27] |
| **OPCS-4** | Office of Population Censuses and Surveys Classification of Surgical Operations and Procedures, 4th revision | Te | Procedure coding for secondary care. | Mandated nationally for use across the NHS. | UK. | [116] |
| **Ophthalmology EPR** | Ophthalmology electronic patient record | Sy | Record of eye care. | One of the system categories in the 6B register. | English trusts. | [38] |
| **ORBIS** | ORBIS | Sy | Dedalus EPR, successor to Lorenzo. | Dedalus announced in March 2022 that it would cease offering Lorenzo and switch to ORBIS; three trusts in the 6B register. | English trusts. | [29], [155] |
| **PACS** | Picture archiving and communication system | Sy | Stores and serves medical images. | One of the system categories in the 6B register. | English trusts. | [38] |
| **PAS** | Patient administration system | Sy | Records admissions, transfers, and discharges. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Patient portal** | Patient portal | Sy | Trust-run site that shows part of a patient's record. | One of the system categories in the 6B register. | English trusts. | [38] |
| **PCA** | Patient Care Aggregator | Se | NHS England's booking index, used only by the NHS App. | Part of Wayfinder; the API is used only by the NHS App. | England. | [55], [43] |
| **PDS** | Personal Demographics Service | Se | The national demographics index, and the source of the NHS Number. | Eighty million records, sixty million of them for people registered with a GP. | England, Wales, and the Isle of Man. | [54] |
| **PHR** | Personal health record | Sy | Record held by the patient and filled by organisations. | The commercial form is the patient-held record, such as PKB. | UK. | [135], [149] |
| **PKB** | Patients Know Best | Sy | Patient-held record that aggregates data from organisations. | Founded 2008; eight million registered patients; 31 trust implementations. | England and Wales; integrated with both NHS Apps. | [135], [151] |
| **PRSB** | Professional Record Standards Body | Or | Publishes record content standards. | Standards such as About Me define what a care record contains. | UK. | [42], [113] |
| **Records Management Code of Practice** | Records Management Code of Practice | St | Sets retention periods for health and care records. | Retention schedule in Appendix II. | England. | [48] |
| **reg 71ZA** | regulation 71ZA of the National Health Service (General Medical Services Contracts) Regulations 2015 | La | Requires practices to give patients online access to new record entries. | Inserted by S.I. 2020/226 on 1 April 2020 and substituted by S.I. 2023/449 on 15 May 2023; requires prospective access and an offer of the historic coded record on request. | England. | [96], [97], [98] |
| **RIS** | Radiology information system | Sy | Manages imaging requests, reporting, and appointments. | One of the system categories in the 6B register. | English trusts. | [38] |
| **SCR** | Summary Care Record | Se | National summary of the GP record for clinicians in direct care. | In use from 2010; in June 2020 NHS England Digital put coverage at over 96% of people in England. | England; a patient can decline the additional information by returning a form to the practice. | [12], [52] |
| **Shared care record** | Shared care record | Se | One person's records from the organisations in an area joined for staff in direct care. | Delivered by integrated care boards; platforms include Graphnet and Interweave. | England, region by region; no patient access. | [9], [8], [13] |
| **SNOMED CT** | Systematized Nomenclature of Medicine Clinical Terms | Te | Clinical coding terminology used across the NHS. | A national information standard for clinical coding. | UK. | [42], [113] |
| **Spine** | Spine | Se | National messaging service and host for national services. | Live since August 2014; joins 44,000 systems in 26,000 organisations. | England, Wales, and the Isle of Man. | [5], [14] |
| **SPR** | Single Patient Record | Pr | Record that will join data from existing source systems for clinicians and patients. | Health Bill introduced May 2026; patients view a core set from 2028. | England. | [13], [141] |
| **SystmOne** | SystmOne | Sy | TPP's GP system, one shared database for every practice on it. | 1997; 61 million records; about 40% of practices and 24 trusts. | England. | [25], [20] |
| **TIE** | Trust integration engine | Sy | Moves messages between a trust's systems. | One of the system categories in the 6B register. | English trusts. | [38] |
| **TIF** | Tech Innovation Framework | Pr | NHS England framework to widen the GP IT market. | Medicus Health was its first approval, in June 2025. | England. | [20] |
| **TMS** | Theatre management system | Sy | Schedules operating theatres and staff. | One of the system categories in the 6B register. | English trusts. | [38] |
| **TPP** | The Phoenix Partnership | Or | Leeds-based supplier of SystmOne. | Founded 1997; 7,800 NHS organisations and 61 million records. | England. | [25] |
| **UK Core FHIR R4** | UK Core Fast Healthcare Interoperability Resources Release 4 | St | UK profile of the FHIR standard. | Mandated by DAPB4020 under section 250 of the Health and Social Care Act 2012. | UK. | [110], [107] |
| **Virtual ward** | Virtual ward and remote patient monitoring | Sy | Monitors patients at home. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Vision** | Vision | Sy | GP clinical system from INPS. | Once the third major system; nine practices in England by 2024; Scotland's national system, migrating since August 2025. | England and Scotland. | [28], [123] |
| **Wayfinder** | NHS Wayfinder Services | Pr | Programme behind the Patient Care Aggregator. | Technical specification v6.0 approved 19 June 2025. | England. | [43] |
| **Welsh Clinical Portal** | Welsh Clinical Portal | Se | One view of Welsh patients' digital records for clinicians. | Run by DHCW. | Wales. | [130] |

## 12 Appendix

The glossary lists every term alphabetically. This part of the appendix lists the same terms by type, so a reader can see all the items of one kind without knowing which term to look up.

### 12.1 Organisations

Bodies that own, operate, or regulate a system, a service, or a standard.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **6B** | 6B | Digital health consultancy that publishes a register of trust EPRs. | Compiled from FOI responses and news reports, February 2026. | England; lists 209 trusts of the 214 it says it covers. | [3], [155] |
| **BMA** | British Medical Association | Professional body for doctors. | Commented on the Vision 3 rollout in Scotland. | UK. | [123] |
| **Cegedim** | Cegedim | Parent of INPS, the supplier of Vision. | INPS, its British subsidiary, went into administration in December 2024. | England and Scotland. | [27] |
| **DAPB** | Data Alliance Partnership Board | Board that approves information standards. | Approves standards under section 250 of the Health and Social Care Act 2012. | England. | [107] |
| **DHCW** | Digital Health and Care Wales | National digital body for NHS Wales. | Runs the Welsh Clinical Portal, the Welsh Nursing Care Record, and the NHS Wales App. | Wales. | [131], [130] |
| **EMIS** | EMIS | Supplier of EMIS Web, owned by Optum. | Branded Enlivio Health EMIS in the 6B register. | England. | [20], [155] |
| **Epic** | Epic | US supplier of an EPR product. | Entered the NHS at Cambridge in 2014 and Great Ormond Street in 2017; built encompass for Northern Ireland. | England and Northern Ireland. | [33], [32], [156] |
| **HL7** | Health Level Seven | Standards body that publishes FHIR and HL7 v2. | FHIR is its current standard; v2 remains in use for legacy messaging. | International. | [111], [40] |
| **ICB** | Integrated Care Board | NHS organisation that plans health services for its local population. | One in each integrated care system area, in place since 1 July 2022. | England. | [158] |
| **ICO** | Information Commissioner's Office | UK regulator for data protection and freedom of information. | Publishes guidance on subject access and on the serious harm exemption. | UK. | [90], [157] |
| **INPS** | INPS | Supplier of Vision. | Entered administration and was bought by OneAdvanced. | England and Scotland. | [27], [123] |
| **INTEROPen** | INTEROPen | Collaboration of NHS organisations and suppliers promoting open standards. | Published a paper with the Ripple Foundation on FHIR and openEHR. | UK. | [115] |
| **MEDITECH** | MEDITECH | US supplier of the Expanse EPR. | Eleven trusts in the 6B register; a newer NHS entrant. | England. | [155] |
| **NHSBSA** | NHS Business Services Authority | Pays pharmacies for dispensed prescriptions. | Receives dispense records from the Electronic Prescription Service. | England. | [19] |
| **OneAdvanced** | OneAdvanced | Supplier that bought the Vision EPR business in 2025. | Completed the purchase of certain INPS assets relating to Vision in August 2025. | England and Scotland. | [27] |
| **PRSB** | Professional Record Standards Body | Publishes record content standards. | Standards such as About Me define what a care record contains. | UK. | [42], [113] |
| **TPP** | The Phoenix Partnership | Leeds-based supplier of SystmOne. | Founded 1997; 7,800 NHS organisations and 61 million records. | England. | [25] |

### 12.2 Programmes

Work with a start and a finish, run by an organisation.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **NPfIT** | National Programme for IT | Centrally specified NHS information systems bought under large contracts. | Launched 2002; dismantled 2011 with a forecast cost of £9.8 billion. | England. | [1], [2] |
| **SPR** | Single Patient Record | Record that will join data from existing source systems for clinicians and patients. | Health Bill introduced May 2026; patients view a core set from 2028. | England. | [13], [141] |
| **TIF** | Tech Innovation Framework | NHS England framework to widen the GP IT market. | Medicus Health was its first approval, in June 2025. | England. | [20] |
| **Wayfinder** | NHS Wayfinder Services | Programme behind the Patient Care Aggregator. | Technical specification v6.0 approved 19 June 2025. | England. | [43] |

### 12.3 Services

National functions shared by many organisations and run by a public body; the function outlasts the software that provides it.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **111** | NHS 111 | Urgent care telephone and online service. | An NHS service; one of the care settings approved to view the SCR. | England; used by patients and by clinicians. | [12] |
| **e-RS** | NHS e-Referral Service | Referral and booking service. | Queried by the Patient Care Aggregator on the patient's behalf. | England. | [55], [41] |
| **ECS** | Emergency Care Summary | Scotland's summary of GP record information that community pharmacists can view. | Community pharmacists can access it. | Scotland; community pharmacists can view it. | [124] |
| **encompass** | encompass | Northern Ireland's single care record, built with Epic. | Region-wide go-live in May 2025. | Northern Ireland; primary care is outside it. | [156], [136] |
| **EPS** | Electronic Prescription Service | Moves a prescription from prescriber to dispenser and keeps the dispense record. | Pays pharmacies through the NHSBSA. | England; Wales from 2026. Pharmacies claim payment through it. | [50], [19], [132] |
| **FDP** | Federated Data Platform | Operational analytics platform across the NHS. | Palantir, awarded December 2023 at £182,242,760; contract to March 2029. | England; 142 trusts live in November 2026. | [7], [144], [147] |
| **GP2GP** | GP2GP | Transfers a patient's GP record between practices. | Used for the transfer between practices; not used where both practices run SystmOne. | England. | [62] |
| **KIS** | Key Information Summary | Scotland's key information summary that community pharmacists can view. | Community pharmacists can access it. | Scotland; community pharmacists can view it. | [124] |
| **MESH** | Message Exchange for Social Care and Health | NHS England's national file transfer service, run as a mailbox per organisation. | About 22,000 active mailboxes a month and 30 to 60 million messages a month. | England, Wales, and the Isle of Man. | [17], [18] |
| **My Care** | My Care | Patient portal for Northern Ireland. | About 300,000 users, around 15% of the adult population. | Northern Ireland. | [136] |
| **MyCare.scot** | MyCare.scot | Scotland's national patient app. | Dermatology cohort in December 2025; nationwide April 2026; app stores June 2026. | Scotland. | [125], [126] |
| **NCRS** | National Care Records Service | NHS England's clinician-facing view of the national services. | A Spine service with no patient route. | England. | [66] |
| **NHS App** | NHS App | Patient application that shows data held by other systems. | 16.7 million users in England in September 2026. | England; also used in the Isle of Man. | [49], [159] |
| **NHS login** | NHS login | Patient identity and single sign-on for NHS services. | Used by the NHS App, the NHS Wales App, and patient-held records. | England, Wales, and the Isle of Man. | [71] |
| **NHS Wales App** | NHS Wales App | Patient app for Wales. | More than 750,000 registered users; authenticates through NHS login. | Wales. | [133], [131] |
| **NRL** | National Record Locator | Index of pointers to shared documents. | Consumers search by NHS number and fetch the document from the holder. | England. | [56] |
| **PCA** | Patient Care Aggregator | NHS England's booking index, used only by the NHS App. | Part of Wayfinder; the API is used only by the NHS App. | England. | [55], [43] |
| **PDS** | Personal Demographics Service | The national demographics index, and the source of the NHS Number. | Eighty million records, sixty million of them for people registered with a GP. | England, Wales, and the Isle of Man. | [54] |
| **SCR** | Summary Care Record | National summary of the GP record for clinicians in direct care. | In use from 2010; in June 2020 NHS England Digital put coverage at over 96% of people in England. | England; a patient can decline the additional information by returning a form to the practice. | [12], [52] |
| **Shared care record** | Shared care record | One person's records from the organisations in an area joined for staff in direct care. | Delivered by integrated care boards; platforms include Graphnet and Interweave. | England, region by region; no patient access. | [9], [8], [13] |
| **Spine** | Spine | National messaging service and host for national services. | Live since August 2014; joins 44,000 systems in 26,000 organisations. | England, Wales, and the Isle of Man. | [5], [14] |
| **Welsh Clinical Portal** | Welsh Clinical Portal | One view of Welsh patients' digital records for clinicians. | Run by DHCW. | Wales. | [130] |

### 12.4 Systems

Software an organisation buys or builds to hold or show records on its behalf.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **AVT** | Ambient voice technology | Turns dictation into clinical notes. | One of the system categories in the 6B register. | English trusts. | [38] |
| **CareNotes** | CareNotes | EPR from Advanced, used by mental health trusts. | Three trusts in the 6B register. Advanced's hosted NHS software, including 111, went offline in the August 2022 ransomware attack. | English trusts. | [155], [152] |
| **Clinical decision support** | Clinical decision support | Prompts and checks at the point of care. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Data analytics platform** | Data analytics platform | Reports on operational and clinical data. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Diagnostic order communications** | Diagnostic order communications | Sends test requests to laboratories and imaging. | One of the system categories in the 6B register. | English trusts. | [38] |
| **E-rostering** | E-rostering and clinical workforce | Schedules staff rotas. | One of the system categories in the 6B register. | English trusts. | [38] |
| **ED** | Emergency department system | Records attendance and treatment in an emergency department. | One of the system categories in the 6B register. | English trusts. | [38] |
| **EDMS** | Electronic document management system | Stores and indexes scanned and electronic documents. | One of the system categories in the 6B register. | English trusts. | [38] |
| **EMIS Web** | EMIS Web | Optum's GP system, one of the two that hold most English GP records. | About 60% of practices. | England. | [20], [28] |
| **ePMA** | Electronic prescribing and medicines administration | Records prescribing and medicine administration inside a trust. | One of the system categories in the 6B register. | English trusts. | [38] |
| **EPR** | Electronic patient record | A trust's own record of care, held in one system per trust. | Products date from the 1990s; the NPfIT-era ones remain in use. | England; one per trust, usually. | [155], [1] |
| **HIVE** | HIVE | Integrated EPR at Manchester University NHS Foundation Trust. | Replaced over 1,000 systems across 10 hospitals. | England. | [21] |
| **IAM** | Identity and access management | Controls who can reach which system. | One of the system categories in the 6B register. | English trusts. | [38] |
| **LIMS** | Laboratory information management system | Manages specimens and results in a laboratory. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Lorenzo** | Lorenzo | EPR product from Dedalus. | NPfIT-era; eight trusts; Dedalus announced it would cease offering it and switch to ORBIS. | English trusts. | [4], [29] |
| **Medicus** | Medicus | GP clinical system from the first new entrant under the TIF. | Approved June 2025; four sites and 42,000 patients. | England; served through the GP Connect Patient Facing APIs. | [20], [46] |
| **MIS** | Maternity information system | Records antenatal, delivery, and postnatal care. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Ophthalmology EPR** | Ophthalmology electronic patient record | Record of eye care. | One of the system categories in the 6B register. | English trusts. | [38] |
| **ORBIS** | ORBIS | Dedalus EPR, successor to Lorenzo. | Dedalus announced in March 2022 that it would cease offering Lorenzo and switch to ORBIS; three trusts in the 6B register. | English trusts. | [29], [155] |
| **PACS** | Picture archiving and communication system | Stores and serves medical images. | One of the system categories in the 6B register. | English trusts. | [38] |
| **PAS** | Patient administration system | Records admissions, transfers, and discharges. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Patient portal** | Patient portal | Trust-run site that shows part of a patient's record. | One of the system categories in the 6B register. | English trusts. | [38] |
| **PHR** | Personal health record | Record held by the patient and filled by organisations. | The commercial form is the patient-held record, such as PKB. | UK. | [135], [149] |
| **PKB** | Patients Know Best | Patient-held record that aggregates data from organisations. | Founded 2008; eight million registered patients; 31 trust implementations. | England and Wales; integrated with both NHS Apps. | [135], [151] |
| **RIS** | Radiology information system | Manages imaging requests, reporting, and appointments. | One of the system categories in the 6B register. | English trusts. | [38] |
| **SystmOne** | SystmOne | TPP's GP system, one shared database for every practice on it. | 1997; 61 million records; about 40% of practices and 24 trusts. | England. | [25], [20] |
| **TIE** | Trust integration engine | Moves messages between a trust's systems. | One of the system categories in the 6B register. | English trusts. | [38] |
| **TMS** | Theatre management system | Schedules operating theatres and staff. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Virtual ward** | Virtual ward and remote patient monitoring | Monitors patients at home. | One of the system categories in the 6B register. | English trusts. | [38] |
| **Vision** | Vision | GP clinical system from INPS. | Once the third major system; nine practices in England by 2024; Scotland's national system, migrating since August 2025. | England and Scotland. | [28], [123] |

### 12.5 Interfaces

Specifications for how one system asks another for something.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **BaRS** | Booking and Referral Standard | FHIR API for referrals and bookings. | Programme named by the 111 Referral Standard entry in the standards directory. | England. | [42] |
| **GP Connect** | GP Connect | National APIs and a mediation service in front of GP systems. | Access Record for clinicians; Patient Facing APIs for patients; Send Document pushes a document into a practice. | England. | [44], [46] |
| **IM1** | Interface Mechanism 1 | A supplier's own interface into its GP system, used by consumer applications. | Digital Care Services framework, 2020; replaced the GPSoC interface arrangements. | England; each supplier publishes its own, and each practice authorises the pairing. | [101], [58] |
| **ITK3** | Interoperability Toolkit 3 | Messaging specification for clinical documents. | Named in the standards directory. | England. | [42] |

### 12.6 Standards

Instruments published by a body with authority over a record’s content, encoding, or security.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **DAPB4020** | DAPB4020 | Information standard that mandates the UK Core FHIR profile. | Amendment 33/2021, approved by the Data Alliance Partnership Board. | England. | [107], [110] |
| **DSPT** | Data Security and Protection Toolkit | Self-assessment of security and information governance for NHS organisations. | Data Security Standard 10 requires organisations to hold contracts with their suppliers. | England; contractual and regulatory. | [104] |
| **FHIR** | Fast Healthcare Interoperability Resources | Standard for exchanging health care data. | Published by HL7; Release 4 is the current UK basis. | International; the UK profile is UK Core. | [40], [111] |
| **NHS Standard Contract** | NHS Standard Contract | Contract terms for NHS-funded services, including data protection and discharge duties. | Service Conditions and General Conditions, 2026/27. | England. | [102], [103] |
| **Records Management Code of Practice** | Records Management Code of Practice | Sets retention periods for health and care records. | Retention schedule in Appendix II. | England. | [48] |
| **UK Core FHIR R4** | UK Core Fast Healthcare Interoperability Resources Release 4 | UK profile of the FHIR standard. | Mandated by DAPB4020 under section 250 of the Health and Social Care Act 2012. | UK. | [110], [107] |

### 12.7 Terminology

Controlled vocabularies for coding clinical content.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **dm+d** | Dictionary of medicines and devices | NHS list of medicines and devices, each with a code. | A national standard; SNOMED CT codes identify the same products. | UK. | [42], [113] |
| **ICD-10** | International Classification of Diseases, 10th revision | Diagnosis coding for secondary care. | Maintained by the World Health Organization; mandated nationally for use across the NHS. | UK. | [116] |
| **OPCS-4** | Office of Population Censuses and Surveys Classification of Surgical Operations and Procedures, 4th revision | Procedure coding for secondary care. | Mandated nationally for use across the NHS. | UK. | [116] |
| **SNOMED CT** | Systematized Nomenclature of Medicine Clinical Terms | Clinical coding terminology used across the NHS. | A national information standard for clinical coding. | UK. | [42], [113] |

### 12.8 Law

Statutes and regulations that create duties over records.

| Term | Expansion | What it is | Pedigree | Scope | Refs |
|----|----|----|----|----|----|
| **Data (Use and Access) Act 2025** | Data (Use and Access) Act 2025 | Amends UK GDPR, including Article 15 on access. | Inserted Article 15(1A); section 76 commenced 5 February 2026. | UK. | [92], [74] |
| **Data Protection Act 2018** | Data Protection Act 2018 | Sets the UK data protection framework alongside UK GDPR. | Royal Assent 23 May 2018; Schedule 2 paragraph 19 excludes privileged material from the right of access. | UK. | [90] |
| **FOI** | Freedom of Information Act 2000 | Right of access to information held by public authorities. | Used to obtain trust EPR lists and NHS England counts. | UK. | [34], [3] |
| **GDPR** | UK General Data Protection Regulation | Data protection regime; Article 15 is the right of access. | Retained EU law as amended by the Data Protection Act 2018. | UK. | [90], [157] |
| **HSCA** | Health and Social Care Act 2012 | Act whose section 250 provides for information standards. | Standards made under it are mandatory for anyone processing NHS data. | England. | [107], [113] |
| **reg 71ZA** | regulation 71ZA of the National Health Service (General Medical Services Contracts) Regulations 2015 | Requires practices to give patients online access to new record entries. | Inserted by S.I. 2020/226 on 1 April 2020 and substituted by S.I. 2023/449 on 15 May 2023; requires prospective access and an offer of the historic coded record on request. | England. | [96], [97], [98] |

## References

- [1] House of Commons Public Accounts Committee, “The dismantled National Programme for IT in the NHS (HC 294).” \[Online\]. Available: <https://publications.parliament.uk/pa/cm201314/cmselect/cmpubacc/294/29404.htm>
- [2] The Guardian, “Abandoned NHS IT system has cost £10bn so far.” \[Online\]. Available: <https://www.theguardian.com/society/2013/sep/18/nhs-records-system-10bn>
- [3] 6B, “List of EPRs in NHS Trusts in England, as of February 2026.” \[Online\]. Available: <https://6b.health/insight/list-of-eprs-in-nhs-trusts-in-england/>
- [4] The Guardian, “Leaked report for NHS reveals full extent of Lorenzo slippage.” \[Online\]. Available: <http://www.theguardian.com/technology/2008/jun/19/software.politics>
- [5] NHS England Digital, “Spine.” \[Online\]. Available: <https://digital.nhs.uk/services/spine>
- [6] Digital Health, “NHS data centres now fully decommissioned following Spine move to cloud.” \[Online\]. Available: <https://www.digitalhealth.net/2024/01/nhs-data-centres-now-fully-decommissioned-following-spine-move-to-cloud/>
- [7] NHS England, “Federated Data Platform and Associated Services: contract award notice.” \[Online\]. Available: <https://www.contractsfinder.service.gov.uk/Notice/0f8a65b5-23a2-4294-abb1-a7fd8efb3ad0>
- [8] NHS England, “Shared care records.” \[Online\]. Available: <https://www.england.nhs.uk/digitaltechnology/connecteddigitalsystems/shared-care-records/>
- [9] NHS England, “Shared care records — development and delivery.” \[Online\]. Available: <https://www.england.nhs.uk/digitaltechnology/connecteddigitalsystems/shared-care-records-development-and-delivery/>
- [10] NHS England Digital, “National Record Locator roadmap.” \[Online\]. Available: <https://digital.nhs.uk/services/national-record-locator/roadmap>
- [11] NHS England, “Summary care records.” \[Online\]. Available: <https://www.england.nhs.uk/long-read/summary-care-records/>
- [12] NHS England Digital, “Summary Care Record.” \[Online\]. Available: <https://digital.nhs.uk/services/summary-care-records-scr>
- [13] Department of Health and Social Care, “Health Bill: single patient record fact sheet.” \[Online\]. Available: <https://www.gov.uk/government/publications/health-bill-single-patient-record-fact-sheet/health-bill-single-patient-record-fact-sheet>
- [14] NHS England Digital, “NHS Spine Portal.” \[Online\]. Available: <https://digital.nhs.uk/services/care-identity-service/nhs-spine-portal>
- [15] UKAuthority, “Taking NHS Spine in-house and open source.” \[Online\]. Available: <https://www.ukauthority.com/articles/taking-nhs-spine-in-house-and-open-source>
- [16] UKAuthority, “NHS Spine hits 1 billion transactions per month.” \[Online\]. Available: <https://www.ukauthority.com/articles/nhs-spine-hits-1-billion-transactions-per-month/>
- [17] NHS England Digital, “Message Exchange for Social Care and Health (MESH).” \[Online\]. Available: <https://digital.nhs.uk/services/message-exchange-for-social-care-and-health-mesh>
- [18] NHS England Digital, “What does the future NHS Spine look like?.” \[Online\]. Available: <https://digital.nhs.uk/blog/transformation-blog/2023/what-does-the-future-nhs-spine-look-like>
- [19] NHS Business Services Authority, “General Pharmaceutical Services in England 2016/17 - 2025/26.” \[Online\]. Available: <https://www.nhsbsa.nhs.uk/statistical-collections/general-pharmaceutical-services-england/general-pharmaceutical-services-england-201617-202526>
- [20] GPonline, “'New generation' IT system approved for rollout to GP practices.” \[Online\]. Available: <https://www.gponline.com/new-generation-system-approved-rollout-gp-practices/article/1923366>
- [21] Burns M, “Challenges and successes in implementing an integrated electronic patient record (HIVE) at Manchester University NHS Foundation Trust,” *Health Information Management Journal*, Art. no. 10.1177/18333583231200417, 2023, \[Online\]. Available: <https://mft.nhs.uk/app/uploads/2023/12/burns-2023-challenges-and-successes-in-implementing-an-integrated-electronic-patient-record-hive-at-the-manchester-FINAL-PUBLISHED-PAPER.pdf>
- [22] BBC News, “NHS e-health systems 'risk patient safety'.” \[Online\]. Available: <https://www.bbc.co.uk/news/health-50675361>
- [23] BBC News, “'Outdated' IT leaves NHS staff with 15 different computer logins.” \[Online\]. Available: <https://www.bbc.co.uk/news/health-50972123>
- [24] GPonline, “EMIS and SystmOne dominance of GP IT a 'barrier to change'.” \[Online\]. Available: <https://www.gponline.com/emis-systmone-dominance-gp-barrier-change-says-government-advisor/article/1921528>
- [25] TPP (The Phoenix Partnership), “TPP: clinical software to revolutionise healthcare.” \[Online\]. Available: <https://tpp-uk.com/>
- [26] GPonline, “US health giant completes £1.2bn EMIS takeover.” \[Online\]. Available: <https://www.gponline.com/us-health-giant-completes-12bn-emis-takeover/article/1845483>
- [27] Digital Health, “OneAdvanced purchases In Practice Systems' Vision EPR.” \[Online\]. Available: <https://www.digitalhealth.net/2025/08/oneadvanced-purchases-inps-vision-epr/>
- [28] Stephen H Bradley, “We need to create a competitive market for electronic health record systems,” *British Journal of General Practice*, vol. 75, no. 760, Art. no. 10.3399/BJGP.2025.0604, 2025, \[Online\]. Available: <https://bjgp.org/content/75/760/497>
- [29] Digital Health, “Dedalus to replace Lorenzo EPR with Orbis software.” \[Online\]. Available: <https://www.digitalhealth.net/2022/03/dedalus-replace-lorenzo-epr-orbis/>
- [30] Hansard, “NHS: ICT.” \[Online\]. Available: <https://hansard.parliament.uk/commons/2008-03-12/debates/08031267000087/NHSICT>
- [31] Future Health Intelligence, “Dedalus: supplier profile.” \[Online\]. Available: <https://futurehealthintelligence.com/wp-content/uploads/2026/04/dedalus-Supplier-Profile.pdf>
- [32] Digital Health, “Great Ormond picks Epic electronic patient record.” \[Online\]. Available: <https://www.digitalhealth.net/2017/02/exclusive-great-ormond-picks-epic/>
- [33] Digital Health, “Nearly three years on from Cambridge's Epic go-live.” \[Online\]. Available: <https://www.digitalhealth.net/2017/08/three-years-on-cambridge-epic/>
- [34] Building Better Healthcare, “91% of NHS Trusts have an EPR system, but what does that really mean?.” \[Online\]. Available: <https://buildingbetterhealthcare.com/exclusive-91-of-nhs-trusts-have-an-epr>
- [35] Digital Health, “94% of NHS acute trusts have an EPR in place, finds report.” \[Online\]. Available: <https://www.digitalhealth.net/2025/05/94-of-nhs-acute-trusts-have-an-epr-in-place-finds-report/>
- [36] Digital Health, “TPP SystmOne database holds 20m records.” \[Online\]. Available: <https://www.digitalhealth.net/2011/04/tpp-systmone-database-holds-20m-records/>
- [37] Digital Health, “EHI interview: Frank Hester.” \[Online\]. Available: <https://www.digitalhealth.net/2015/01/ehi-interview-frank-hester/>
- [38] 6B, “NHS Tech Register: register.” \[Online\]. Available: <https://nhs-tech.6b.health/register/hsc-trusts>
- [39] 6B, “NHS Tech Register expansion.” \[Online\]. Available: <https://www.linkedin.com/posts/6b-health_nhstechregister-nhs-digitalhealth-activity-7525437194346336256-vRGB>
- [40] NHS Standards Directory, “Health Level 7 Fast Healthcare Interoperability Resources (HL7 FHIR).” \[Online\]. Available: <https://standards.nhs.uk/published-standards/health-level-7-fast-healthcare-interoperability-resources>
- [41] NHS England Digital, “API and integration catalogue.” \[Online\]. Available: <https://digital.nhs.uk/developer/api-catalogue/Taxonomies/active/Taxonomies/api-standard>
- [42] NHS England, “Published standards (NHS Standards Directory).” \[Online\]. Available: <https://standards.nhs.uk/published-standards>
- [43] NHS England Digital, “Technical Specification for NHS Wayfinder Services, v6.0.” \[Online\]. Available: <https://digital.nhs.uk/binaries/content/assets/website-assets/corporate-information/directions-and-data-provision-notices/secretary-of-state-directions/nhs-wayfinder-services-directions/nhs-wayfinder-services-technical-specification---v6.0-redacted.pdf>
- [44] NHS England Digital, “Compliance and governance requirements.” \[Online\]. Available: <https://digital.nhs.uk/services/gp-connect/compliance-and-governance>
- [45] NHS England Digital, “GP Connect: Send Document.” \[Online\]. Available: <https://digital.nhs.uk/services/gp-connect/implementation-and-integration/send-document>
- [46] NHS England Digital, “GP Connect: Patient Facing APIs.” \[Online\]. Available: <https://digital.nhs.uk/services/gp-connect/implementation-and-integration/patient-facing-apis>
- [47] NHS England Digital, “Electronic Prescription Service Tracker - REST API.” \[Online\]. Available: <https://digital.nhs.uk/developer/api-catalogue/spine-electronic-prescription-service-tracker-rest>
- [48] NHS England Digital, “Records Management Code of Practice: Appendix II — Retention schedule: Care records.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/information-governance/guidance/records-management-code-of-practice/appendix-ii/retention-schedule-care-records>
- [49] NHS England Digital, “NHS App technical specification.” \[Online\]. Available: <https://digital.nhs.uk/services/nhs-app/nhs-app-documents/nhs-app-technical-specification>
- [50] NHS England Digital, “Electronic Prescription Service.” \[Online\]. Available: <https://digital.nhs.uk/services/electronic-prescription-service>
- [51] NHS, “NHS App privacy notice: messaging services.” \[Online\]. Available: <https://www.nhs.uk/nhs-app/about/privacy-legal-information/privacy-notices/messaging-services/>
- [52] NHS England Digital, “Summary Care Record viewing guidance including Additional Information.” \[Online\]. Available: <https://digital.nhs.uk/services/summary-care-records-scr/viewing-guidance-including-additional-information>
- [53] NHS England, “Online access to new GP health record information.” \[Online\]. Available: <https://www.england.nhs.uk/long-read/online-access-to-new-gp-health-record-information/>
- [54] NHS England Digital, “Personal Demographics Service.” \[Online\]. Available: <https://digital.nhs.uk/services/personal-demographics-service>
- [55] NHS England Digital, “How the Patient Care Aggregator works.” \[Online\]. Available: <https://digital.nhs.uk/services/patient-care-aggregator/how-the-patient-care-aggregator-works>
- [56] NHS England Digital, “National Record Locator (NRL).” \[Online\]. Available: <https://digital.nhs.uk/services/national-record-locator>
- [57] NHS England Digital, “Personal Demographics Service MESH (API catalogue).” \[Online\]. Available: <https://digital.nhs.uk/developer/api-catalogue/personal-demographic-service-mesh>
- [58] NHS England Digital, “Interface Mechanism 1 API standards.” \[Online\]. Available: <https://digital.nhs.uk/developer/api-catalogue/interface-mechanism-1-standards>
- [59] NHS England Digital, “Interface mechanisms guidance.” \[Online\]. Available: <https://digital.nhs.uk/services/digital-services-for-integrated-care/im1-pairing-integration/interface-mechanisms-guidance>
- [60] NHS England Digital, “How GP Connect works.” \[Online\]. Available: <https://digital.nhs.uk/services/gp-connect/how-gp-connect-works>
- [61] NHS England Digital, “GP2GP - HL7 V3 (API catalogue).” \[Online\]. Available: <https://digital.nhs.uk/developer/api-catalogue/gp2gp>
- [62] NHS England Digital, “GP2GP.” \[Online\]. Available: <https://digital.nhs.uk/services/gp2gp>
- [63] NHS England, “GP2GP — transferred in records — processing.” \[Online\]. Available: <https://www.england.nhs.uk/long-read/gp2gp-transferred-in-records-processing/>
- [64] NHS England, “Transfer of Care: Acute Inpatient Discharge Standard.” \[Online\]. Available: <https://standards.nhs.uk/published-standards/transfer-of-care-acute-inpatient-discharge-standard>
- [65] NHS England Digital, “Prescriptions in the NHS App.” \[Online\]. Available: <https://digital.nhs.uk/services/nhs-app/nhs-app-features/prescriptions-in-the-nhs-app>
- [66] NHS England Digital, “National Care Records Service.” \[Online\]. Available: <https://digital.nhs.uk/services/national-care-records-service/>
- [67] NHS, “Register with a GP surgery.” \[Online\]. Available: <https://www.nhs.uk/nhs-services/gps/how-to-register-with-a-gp-surgery/>
- [68] NHS England Digital, “Hospital and specialist appointments in the NHS App.” \[Online\]. Available: <https://digital.nhs.uk/services/nhs-app/nhs-app-features/hospital-referrals-and-appointments-in-the-nhs-app>
- [69] NHS, “Viewing documents.” \[Online\]. Available: <https://www.nhs.uk/nhs-app/help/documents/>
- [70] NHS England Digital, “GP health records in the App.” \[Online\]. Available: <https://digital.nhs.uk/services/nhs-app/nhs-app-features/gp-health-records-in-the-app>
- [71] NHS England Digital, “NHS login.” \[Online\]. Available: <https://digital.nhs.uk/services/nhs-login>
- [72] NHS, “NHS App release notes.” \[Online\]. Available: <https://www.nhs.uk/nhs-app/about/nhs-app-release-notes/>
- [73] legislation.gov.uk, “UK GDPR, Article 15: right of access by the data subject.” \[Online\]. Available: <https://www.legislation.gov.uk/eur/2016/679/article/15>
- [74] legislation.gov.uk, “Data (Use and Access) Act 2025, section 78.” \[Online\]. Available: <https://www.legislation.gov.uk/ukpga/2025/18/section/78>
- [75] Information Commissioner's Office, “A guide to subject access.” \[Online\]. Available: <https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/subject-access-requests/a-guide-to-subject-access/>
- [76] NHS England Digital, “Identifying controllers and processors in health and care.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/information-governance/guidance/identifying-controllers-and-processors-in-health-and-care>
- [77] NHS England Digital, “Referrals and appointments newsletter, April 2026.” \[Online\]. Available: <https://digital.nhs.uk/services/referrals-and-appointments/newsletters/april-2026>
- [78] NHS England Digital, “NHS App Management Information — October 2026.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/publications/statistical/nhs-app-statistics/october-2026>
- [79] NHS, “Using family and carer access — NHS App help.” \[Online\]. Available: <https://www.nhs.uk/nhs-app/help/profile/family-and-carer-access/>
- [80] NHS, “What is family and carer access?.” \[Online\]. Available: <https://www.nhs.uk/nhs-app/help/proxy-access/what-is-family-carer-access/>
- [81] NHS England, “NHS approves new IT system for GPs to help transform care.” \[Online\]. Available: <https://www.england.nhs.uk/2025/06/nhs-approves-new-it-system-for-gps-to-help-transform-care/>
- [82] NHS West and North London ICB, “Accessing your NHS health record.” \[Online\]. Available: <https://www.westandnorthlondon.icb.nhs.uk/how-we-are-run/your-information-feedback-and-your-rights/accessing-your-nhs-health-record>
- [83] Gloucestershire Hospitals NHS Foundation Trust, “Patient portal.” \[Online\]. Available: <https://www.gloshospitals.nhs.uk/your-visit/patient-portal/what-does-the-patient-portal-do/>
- [84] Department of Health and Social Care, “New NHS app will make it quicker and easier to access health services.” \[Online\]. Available: <https://www.gov.uk/government/news/new-nhs-app-will-make-it-quicker-and-easier-to-access-health-services>
- [85] Kainos, “NHS App: a game-changing approach to digital health.” \[Online\]. Available: <https://www.kainos.com/insights/success-stories/nhs-app>
- [86] NHS England Digital, “NHS App API.” \[Online\]. Available: <https://digital.nhs.uk/developer/api-catalogue/nhs-app>
- [87] NHS England, “NHS App begins public rollout.” \[Online\]. Available: <https://www.england.nhs.uk/2019/01/nhs-app-begins-public-rollout/>
- [88] NHS England, “NHS App reaches record users on fifth anniversary.” \[Online\]. Available: <https://www.england.nhs.uk/2023/12/nhs-app-reaches-record-users-on-fifth-anniversary/>
- [89] NHS England Digital, “Subject access requests (SAR): guidance for patients and service users.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/information-governance/guidance/subject-access-requests/guidance-for-patients-and-service-users>
- [90] Information Commissioner's Office, “Health information.” \[Online\]. Available: <https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/right-of-access/health-information/>
- [91] NHS England, “Subject access requests (SAR).” \[Online\]. Available: <https://www.england.nhs.uk/long-read/subject-access-requests-sar/>
- [92] legislation.gov.uk, “Data (Use and Access) Act 2025, section 76.” \[Online\]. Available: <https://www.legislation.gov.uk/ukpga/2025/18/section/76>
- [93] legislation.gov.uk, “Data (Use and Access) Act 2025, section 79.” \[Online\]. Available: <https://www.legislation.gov.uk/ukpga/2025/18/section/79>
- [94] legislation.gov.uk, “Data Protection Act 2018, Schedule 2, paragraph 19.” \[Online\]. Available: <https://www.legislation.gov.uk/ukpga/2018/12/schedule/2/paragraph/19>
- [95] Information Commissioner's Office, “A guide to individual rights.” \[Online\]. Available: <https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/individual-rights/>
- [96] legislation.gov.uk, “The National Health Service (General Medical Services Contracts) Regulations 2015, reg. 71ZA.” \[Online\]. Available: <https://www.legislation.gov.uk/uksi/2015/1862/regulation/71ZA>
- [97] legislation.gov.uk, “The National Health Service (General Medical Services Contracts and Personal Medical Services Agreements) (Amendment) Regulations 2020 (S.I. 2020/226).” \[Online\]. Available: <https://www.legislation.gov.uk/uksi/2020/226/contents>
- [98] legislation.gov.uk, “The National Health Service (General Medical Services Contracts and Personal Medical Services Agreements) (Amendment) (No. 2) Regulations 2023 (S.I. 2023/449).” \[Online\]. Available: <https://www.legislation.gov.uk/uksi/2023/449>
- [99] House of Commons Library, “Patient health records: access, sharing and confidentiality.” \[Online\]. Available: <https://commonslibrary.parliament.uk/research-briefings/sn07103/>
- [100] University Hospitals of North Midlands NHS Trust, “Data Processing Agreement.” \[Online\]. Available: <https://www.uhnm.nhs.uk/media/j3xhwgkw/q3-20240816-data-processor-agreement-v3-08112022.pdf>
- [101] NHS England Digital, “IM1 Pairing integration.” \[Online\]. Available: <https://digital.nhs.uk/services/digital-services-for-integrated-care/im1-pairing-integration>
- [102] NHS England, “NHS Standard Contract 2026/27: General Conditions (full length).” \[Online\]. Available: <https://www.england.nhs.uk/wp-content/uploads/2025/11/04-nhssc-26-27-full-length-general-conditions.pdf>
- [103] NHS England, “NHS Standard Contract 2026/27: Service Conditions (full length).” \[Online\]. Available: <https://www.england.nhs.uk/wp-content/uploads/2025/11/03-nhssc-26-27-full-length-service-conditions.pdf>
- [104] NHS England Digital, “Your suppliers and contracts (10.1.1 - 10.3.1).” \[Online\]. Available: <https://digital.nhs.uk/cyber-and-data-security/guidance-and-resources/data-security-and-protection-toolkit-assessment-guides/guide-10---accountable-suppliers/your-suppliers-and-contracts/>
- [105] legislation.gov.uk, “Health and Social Care Act 2012, section 250.” \[Online\]. Available: <https://www.legislation.gov.uk/ukpga/2012/7/section/250>
- [106] Patients Know Best, “Add your GP data to your PKB record.” \[Online\]. Available: <https://patientsknowbest.com/gp/>
- [107] Data Alliance Partnership Board, “DAPB4020 Amd 33/2021: UK Core FHIR Release 4 governance specification and guidance.” \[Online\]. Available: <https://digital.nhs.uk/binaries/content/assets/website-assets/isce/4020/4020332021spec.pdf>
- [108] NHS England Digital, “SNOMED CT.” \[Online\]. Available: <https://digital.nhs.uk/services/terminology-and-classifications/snomed-ct>
- [109] NHS Business Services Authority, “Dictionary of medicines and devices (dm+d).” \[Online\]. Available: <https://www.nhsbsa.nhs.uk/pharmacies-gp-practices-and-appliance-contractors/dictionary-medicines-and-devices-dmd>
- [110] NHS Standards Directory, “UK Core FHIR Release 4: governance.” \[Online\]. Available: <https://standards.nhs.uk/published-standards/uk-core-fhir-release-4-governance>
- [111] HL7, “FHIR specification overview (R5).” \[Online\]. Available: <https://hl7.org/fhir/overview.html>
- [112] NHS digital service manual, “17. Make your service interoperable.” \[Online\]. Available: <https://service-manual.nhs.uk/standards-and-technology/service-standard-points/17-make-your-service-interoperable>
- [113] NHS England Digital, “Information standards for health and care.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/information-standards/>
- [114] NHS England Digital, “Standards, collections and NHS Standard Contract required collections.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/information-standards/governance/latest-activity/standards-and-collections>
- [115] INTEROPen / openEHR Foundation / Ripple Foundation, “FHIR and openEHR.” \[Online\]. Available: <https://www.ripple.foundation/wp-content/uploads/2019/03/INTEROPen-openEHR-and-FHIR.pdf>
- [116] NHS England Digital, “Clinical Classifications.” \[Online\]. Available: <https://digital.nhs.uk/services/terminology-and-classifications/clinical-classifications>
- [117] Professional Record Standards Body, “Standards.” \[Online\]. Available: <https://theprsb.org/standards/>
- [118] Matthew Hoghton et al., “Pathways to interoperable electronic patient records in health and social care, Part 2,” *Future Healthcare Journal*, vol. 10, no. 3, pp. 238–243, Nov. 2023, \[Online\]. Available: <https://pmc.ncbi.nlm.nih.gov/articles/PMC10753212/>
- [119] Office for National Statistics, “Mid-year population estimates: bulletin, mid-2025.” \[Online\]. Available: <https://www.ons.gov.uk/peoplepopulationandcommunity/populationandmigration/populationestimates/bulletins/annualmidyearpopulationestimates/mid2025>
- [120] Public Health Scotland, “General practice list sizes and demographics, 2 December 2025.” \[Online\]. Available: <https://www.publichealthscotland.scot/publications/general-practice-list-sizes-and-demographics/general-practice-list-sizes-and-demographics-2-december-2025/>
- [121] Deeside.com (BMA Cymru Wales Save Our Surgeries report), “106 fewer GP practices in Wales since 2012 as average list tops 9,000 patients.” \[Online\]. Available: <https://www.deeside.com/106-fewer-gp-practices-in-wales-since-2012-as-average-list-tops-9000-patients/>
- [122] HSC Business Services Organisation, “FPS Key Facts for NI 2024/25.” \[Online\]. Available: <https://assets.publishing.service.gov.uk/media/6864f9f16569be0acf74db0a/FPS_Key_Facts_for_NI_2024-25.pdf>
- [123] BBC News, “GPs forced to see fewer patients due to problems with new IT system.” \[Online\]. Available: <https://www.bbc.co.uk/news/articles/c5j9mwn9p713o>
- [124] Scottish Government, “Electronic patient record: correspondence to the Health, Social Care and Sport Committee.” \[Online\]. Available: <https://www.parliament.scot/-/media/files/committees/health-social-care-and-sport-committee/correspondence/2024/electronic-patient-record.pdf>
- [125] Scottish Government, “MyCare.scot available on app store.” \[Online\]. Available: <https://www.gov.scot/news/mycare-scot-available-on-app-store/>
- [126] Digital Healthcare Scotland, “MyCare.scot — Our Digital Front Door.” \[Online\]. Available: <https://www.digihealthcare.scot/our-work/digital-front-door/>
- [127] Nursing Times, “App launched for Scottish NHS but without booking function.” \[Online\]. Available: <https://www.nursingtimes.net/digital-and-technology/app-launched-for-scottish-nhs-but-without-booking-function-17-06-2026/>
- [128] British Medical Association, “Save our surgeries to save the NHS: general practice, the front door to a healthier Wales.” \[Online\]. Available: <https://www.bma.org.uk/media/deybphxr/20260635-save-our-surgeries-report-iii-bma-wales-english-final-web.pdf>
- [129] Digital Health and Care Wales, “Wales completes one of its largest primary care digital transformation programmes.” \[Online\]. Available: <https://dhcw.nhs.wales/news/latest-news/wales-completes-one-of-its-largest-primary-care-digital-transformation-programmes/>
- [130] Digital Health and Care Wales, “Welsh Clinical Portal.” \[Online\]. Available: <https://dhcw.nhs.wales/product-directory/our-digital-services/welsh-clinical-portal/>
- [131] Digital Health and Care Wales, “Mission 3: Expand the digital health and care record and use of digital.” \[Online\]. Available: <https://dhcw.nhs.wales/annual-report-2026/performance/mission-3/>
- [132] Digital Health and Care Wales, “Electronic Prescription Service now live in every community pharmacy in Wales.” \[Online\]. Available: <https://dhcw.nhs.wales/news/latest-news/electronic-prescription-service-now-live-in-every-community-pharmacy-in-wales/>
- [133] NHS Wales, “NHS Wales App: getting started.” \[Online\]. Available: <https://app.nhs.wales/>
- [134] NHS Wales App, “GP health record (help).” \[Online\]. Available: <https://apphelp.nhs.wales/help/my-health/gp-health-record/>
- [135] Patients Know Best, “1 in 6 adults in England and Wales now registered with Patients Know Best.” \[Online\]. Available: <https://patientsknowbest.com/2026/09/01/1-in-6-adults-in-england-and-wales-now-registered-with-patients-know-best/>
- [136] Department of Health (Northern Ireland), “Health Minister praises HSC staff commitment as encompass data shows scale of daily patient care.” \[Online\]. Available: <https://www.health-ni.gov.uk/news/health-minister-praises-hsc-staff-commitment-encompass-data-shows-scale-daily-patient-care>
- [137] Isle of Man Government, “Public information in relation to upgrading the GP patient IT system.” \[Online\]. Available: <https://www.gov.im/media/1218291/public_information_in_relation_to_upgrading_the_gp_patient_it_system.pdf>
- [138] NHS England Digital, “Isle of Man Department of Health and Social Care access to the NHS App.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/keeping-data-safe-and-benefitting-the-public/how-we-look-after-your-health-and-care-information/directions-and-data-provision-notices/isle-of-man/isle-of-man-department-of-health-and-social-care-access-to-the-nhs-app/>
- [139] The King's Fund, “The single patient record explained.” \[Online\]. Available: <https://www.kingsfund.org.uk/insight-and-analysis/long-reads/the-single-patient-record-explained-what-could-it-mean-for-patients-and-the-health-and-care-system>
- [140] NHS England, “Single patient record: your health at your fingertips.” \[Online\]. Available: <https://www.england.nhs.uk/digitaltechnology/the-single-patient-record/>
- [141] House of Commons Library, “Health Bill 2026-27: Progress of the bill.” \[Online\]. Available: <https://commonslibrary.parliament.uk/research-briefings/cbp-11078/>
- [142] UK Parliament, “Health Bill resumes Lords committee stage.” \[Online\]. Available: <https://www.parliament.uk/business/news/2026/october-2026/health-bill-house-of-lords-committee-stage/>
- [143] House of Lords Library, “Health Bill: HL Bill 52 of 2026-27.” \[Online\]. Available: <https://lordslibrary.parliament.uk/research-briefings/lln-2026-0052/>
- [144] NHS England, “Contract explainer.” \[Online\]. Available: <https://www.england.nhs.uk/digitaltechnology/nhs-federated-data-platform/security-privacy/contract-explainer/>
- [145] Digital Health, “NHSE publishes heavily redacted Palantir FDP contract.” \[Online\]. Available: <https://www.digitalhealth.net/2024/01/nhse-publishes-heavily-redacted-palantir-fdp-contract/>
- [146] Digital Health, “NHSE to republish Palantir patient data contract with fewer redactions.” \[Online\]. Available: <https://www.digitalhealth.net/2024/03/nhse-to-republish-palantir-patient-data-contract-with-fewer-redactions/>
- [147] Hansard, “Health and Care: Digital Capability.” \[Online\]. Available: <https://hansard.parliament.uk/Commons/2026-11-16/debates/FBAAF525-AB23-4118-9750-2BC93FF9B428/HealthAndCareDigitalCapability>
- [148] Computer Weekly, “UK government will end Palantir FDP contract in 2029.” \[Online\]. Available: <https://www.computerweekly.com/news/366654725/UK-government-will-end-Palantir-FDP-contract-in-2029>
- [149] 6B, “Patients Know Best (NHS Tech Register).” \[Online\]. Available: <https://nhs-tech.6b.health/technologies/205/patients-know-best>
- [150] Patients Know Best, “Why use PKB for GP data (manual): GP data for any adult in England.” \[Online\]. Available: <https://wiki.patientsknowbest.com/space/MAN/4143251489>
- [151] Patients Know Best, “World's Largest Personal Health Record.” \[Online\]. Available: <https://patientsknowbest.com/>
- [152] Computer Weekly, “Advanced: Healthcare data was stolen in LockBit 3.0 attack.” \[Online\]. Available: <https://www.computerweekly.com/news/252526099/Advanced-Healthcare-data-was-stolen-in-LockBit-30-attack>
- [153] NHS England, “Synnovis cyber incident.” \[Online\]. Available: <https://www.england.nhs.uk/synnovis-cyber-incident/>
- [154] GPonline, “'Absolute chaos' as GP practices across England hit by EMIS outage.” \[Online\]. Available: <https://www.gponline.com/absolute-chaos-gp-practices-across-england-hit-emis-outage/article/1894588>
- [155] 6B, “Most commonly used EPRs in NHS trusts in England.” \[Online\]. Available: <https://nhs-tech.6b.health/lists>
- [156] Digital Health and Care NI, “encompass.” \[Online\]. Available: <https://dhcni.hscni.net/digital-portfolio/encompass/>
- [157] Information Commissioner's Office, “Individual rights (UK GDPR guidance and resources).” \[Online\]. Available: <https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/>
- [158] NHS England, “What is integrated care?.” \[Online\]. Available: <https://www.england.nhs.uk/integratedcare/what-is-integrated-care/>
- [159] NHS England Digital, “NHS App Management Information — September 2026.” \[Online\]. Available: <https://digital.nhs.uk/data-and-information/publications/statistical/nhs-app-statistics/september-2026>

---

End of the note.
