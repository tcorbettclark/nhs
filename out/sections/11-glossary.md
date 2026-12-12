---
title: "11 Glossary"
part: 11
of: 12
date: "2026-12-12"
parent: "out/nhs.md"
source: "https://github.com/tcorbettclark/nhs"
---
# 11 Glossary

Part 11 of 12 of *Research on Patient Records in the NHS*. The complete note is `out/nhs.md`; its reference list is at the end, and the section, table and figure numbers in the text resolve there.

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
