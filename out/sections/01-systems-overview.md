---
title: "1 Systems overview"
part: 1
of: 12
date: "2026-12-12"
parent: "out/nhs.md"
source: "https://github.com/tcorbettclark/nhs"
---
# 1 Systems overview

Part 1 of 12 of *Research on Patient Records in the NHS*. The complete note is `out/nhs.md`; its reference list is at the end, and the section, table and figure numbers in the text resolve there.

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
