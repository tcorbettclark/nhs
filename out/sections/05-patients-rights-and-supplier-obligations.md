---
title: "5 Patients’ rights and supplier obligations"
part: 5
of: 12
date: "2026-12-12"
parent: "out/nhs.md"
source: "https://github.com/tcorbettclark/nhs"
---
# 5 Patients’ rights and supplier obligations

Part 5 of 12 of *Research on Patient Records in the NHS*. The complete note is `out/nhs.md`; its reference list is at the end, and the section, table and figure numbers in the text resolve there.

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
