---
title: "6 Patient data standards"
part: 6
of: 12
date: "2026-12-11"
parent: "out/nhs.md"
source: "https://github.com/tcorbettclark/nhs"
---
# 6 Patient data standards

Part 6 of 12 of *Research on Patient Records in the NHS*. The complete note is `out/nhs.md`; its reference list is at the end, and the section, table and figure numbers in the text resolve there.

NHS England publishes standards in a national directory. [38] Some carry legal force as information standards published under section 250 of the Health and Social Care Act 2012; the Data Security and Protection Toolkit (DSPT) binds through the NHS Standard Contract instead. [102], [104] The binding core for records is SNOMED CT (Systematized Nomenclature of Medicine Clinical Terms) for clinical coding, UK Core FHIR R4 for exchange, PDS and the NHS Number for identity, dm+d for medicines, and the DSPT for security. [105], [106] Section 1.9 covers how those standards travel between systems.

NHS England publishes the **NHS Standards Directory**, which lists standards that “help data work together for users in health and adult social care within England”. Its roughly 90 topics run from access to records and continuity of care through coding, demographics, messaging, and referrals to security, vaccination, and women’s health. [38]

**Table 31: Main standards relating to patient records. [36], [107], [104], [108], [109], [110], [111], [37], [112], [105], [106], [113], [114]**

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

Three authors from INTEROPen, the openEHR Foundation, and the Ripple Foundation wrote in March 2019: “Poor interoperability between health and social care applications remains a critical barrier to the effective digitisation of health and social care. Whilst HL7 FHIR is rapidly becoming established as the preferred data exchange standard in the UK, a number of NHS organisations and vendors are deploying applications built on the openEHR standard.” A 2023 review in Future Healthcare Journal records openEHR deployments in London and Wales alongside FHIR. [112], [115]
