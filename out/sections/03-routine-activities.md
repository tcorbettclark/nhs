---
title: "3 Routine activities"
part: 3
of: 12
date: "2026-12-11"
parent: "out/nhs.md"
source: "https://github.com/tcorbettclark/nhs"
---
# 3 Routine activities

Part 3 of 12 of *Research on Patient Records in the NHS*. The complete note is `out/nhs.md`; its reference list is at the end, and the section, table and figure numbers in the text resolve there.

**Table 12: System interactions [5], [46], [47], [51], [52], [53], [13], [63], [45]**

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

Each subsection below walks through a different routine activity, using the same ids as shown in the map at Table 12.

### 3.1 Registering at a practice

A patient joins a practice so that one practice holds the record of their care. The practice creates that record in its own system, so that it can treat them from it.

NHS England states that a patient needs no identity document, no proof of address, and no NHS number to register. An NHS number “can make it easier to find your medical records”. [64]

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient | Practice | Name, date of birth, and address, with no identity document required |  | [64] |
| 2 | Practice |  | A trace request, sent as a file; the reply carries the NHS number or reports no match | PDS MESH | [54] |
| 3 |  |  | The registered GP, recorded against the NHS number | PDS | [51] |
| 4 |  |  | Current medication, allergies, and adverse reactions, uploaded automatically | SCR | [46] |

PDS records the registered practice, and the SCR holds a copy of part of the record. The practice also decides what the patient sees in the App (Section 4).

### 3.2 Changing an address or a name

A patient changes their address or name at the practice so that the services that read PDS send to the right one. The practice amends the demographics in its own system, and PDS carries the change out. No clinical data moves.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Practice |  | The new address or name, entered in the practice’s system |  | [51] |
| 2 |  |  | An amendment to demographics | PDS | [51] |
| 3 |  |  | The new address | PDS | *inferred* |

Step 3 is inferred: PDS serves the App, and PDS is the only source of demographics on the map. [51], [45]

PDS holds the new demographics, and the SCR copy is unchanged, because the SCR holds medication and not an address.

### 3.3 Changing the nominated pharmacy

A patient chooses a pharmacy in order to have every prescription sent there. The practice’s record holds that choice, so that EPS can route each prescription to it.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | The pharmacy chosen |  | [62] |
| 2 |  |  | The nomination, written into the record through the write path | IM1 | *inferred* |
| 3 |  |  | The nominated dispenser on the next prescription | EPS | [47] |

Step 2 is inferred: IM1′s Patient API carries the App’s booking and repeat requests into the practice’s system, which holds the nomination. [55], [47]

EPS puts the nomination on each prescription, and keeps it there until the patient changes it.

### 3.4 A repeat prescription

A patient asks for a repeat item in order to have a prescriber issue it without an appointment. A prescriber issues it so that the dispenser can supply it, and EPS carries the prescription there and the outcome back.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | The request for an item |  | [62] |
| 2 |  |  | The request, with the NHS login credentials | IM1 Patient API | [55] |
| 3 |  |  | The request, written into the record | IM1 Transaction API | [55] |
| 4 |  |  | The prescription, once a prescriber has issued it | EPS | [47] |
| 5 |  |  | The prescription, to the nominated dispenser | EPS | [47] |
| 6 |  |  | The dispense record | EPS | [47] |
| 7 |  |  | Status and the barcode a patient shows at collection | EPS | [62] |
| 8 |  | NHSBSA | The dispense record, which payment to the pharmacy depends on |  | [15] |

EPS holds the prescription and its outcome. The NHSBSA pays the pharmacy from the dispense record, and over 95% of prescriptions in England are electronic. [47]

### 3.5 An appointment lookup and booking

A patient asks the App for their appointments and referrals, so that booking one does not need a telephone call. The App asks the Patient Care Aggregator, which asks the locator for the booking system for this patient.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | A request for this patient’s appointments and referrals |  | [52] |
| 2 |  |  | A request about referrals for this NHS number | Wayfinder | [39] |
| 3 |  |  | A request about slots | Wayfinder | [52], [39] |
| 4 |  |  | The referrals |  | [52] |
| 5 |  |  | The slots |  | [52] |
| 6 |  |  | The merged answer |  | [52] |
| 7 |  |  | The booking, where the patient books one | Wayfinder | *inferred* |

Step 7 is inferred: the aggregator answers the lookup, and the booking is the write the App makes where the trust offers one. [39], [55]

NHS England’s specification records appointments, referrals, documents, and questionnaires as transient, so the index keeps none of them. [39] The trust’s booking system holds the appointment.

### 3.6 A referral to a specialist

A practice refers a patient to a specialist so that the specialist can see them. The referral goes to e-RS, and the specialist answers through it so that the practice knows the outcome.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | The referral | e-RS | [65] |
| 2 |  |  | The referral, with the patient’s details |  | *inferred* |
| 3 |  |  | The outcome of the appointment |  | *inferred* |
| 4 |  |  | The outcome, in the practice’s view of the referral |  | *inferred* |

Steps 2 to 4 are inferred: no source describes the whole path. They follow from what e-RS keeps (Section 2), what the App shows of referrals, and the statement that a trust’s record stays in its own EPR. [65], [3], [52]

e-RS holds the referral. The consultation stays in the specialist’s record, and only the outcome comes back.

### 3.7 A discharge

A trust sends the practice a summary of a patient’s admission so that the practice knows what changed in their care. The record of the admission stays where it was made. The NHS Standard Contract requires an acute trust to send the summary. [61]

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | The discharge summary | Transfer of Care standard | [61], [13] |
| 2 |  |  | The discharge summary, collected by the practice | MESH | [13] |
| 3 |  |  | A pointer to the discharge document, where the trust publishes one | NRL | [53] |
| 4 |  |  | The pointer, to a reader searching by NHS number | NRL | [53], [66] |

The practice now holds the summary, and the trust still holds the admission. A patient sees the summary in the App only if the practice has switched access on and the entry was added afterwards. [67]

### 3.8 Moving practice

A patient registers with a new practice so that the new practice holds the whole record when it treats them. GP2GP moves the record over the Spine.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient | Practice | The registration at the new practice |  | [64] |
| 2 |  |  | The whole record, as GP2GP messages | GP2GP, HL7 V3 on the Spine | [59], [58] |
| 3 |  |  | The record, filed into the new system | GP2GP | [60] |
| 4 |  |  | The change of registered practice | PDS | [51] |

The new practice’s system holds the record, and the old practice stops holding it. The GP contract requires practices to use GP2GP. Where both practices run SystmOne, the record does not move at all, because the two share one database. [59], [60]

### 3.9 Unscheduled care

A patient calls 111 or attends an out-of-hours service so that a clinician can treat them while the practice is closed. The clinician reads a national summary or queries the practice’s system directly.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | A request for the summary: medication, allergies, adverse reactions | SCR | [46] |
| 2 |  |  | A query against the practice’s system | GP Connect | *inferred* |
| 3 |  |  | The query | GP Connect | [57] |
| 4 |  |  | The entries the practice holds | GP Connect | [57] |
| 5 |  |  | The entries, back to the clinician | GP Connect | [57] |

Steps 2 to 4 are inferred: the SCR serves 111 and out-of-hours services, and GP Connect’s Access Record is the route to the record. [46], [57]

Neither route writes to the practice’s record. 111 holds the call and its assessment.

### 3.10 Reading the GP record

A patient opens the record in the App to read it without asking the practice for a copy. The practice decides what appears, and the App reads it from the practice’s system through IM1 and keeps nothing.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | An identity, proved through NHS login | NHS login | [68] |
| 2 |  |  | The request for the record, with the NHS login credentials | IM1 Patient API | [55] |
| 3 |  |  | The query against the practice’s record | IM1 | [56] |
| 4 |  |  | The entries added since the practice switched access on | IM1 | [67] |
| 5 |  |  | The record on screen | IM1 | [56] |

The practice’s system holds the record, and chooses what appears and how far back. IM1′s licence condition forbids the consuming system to retain what it displays. [55], [67]

### 3.11 Reading a test result

A laboratory reports a test result to the practice’s system, which holds it. At a later time, with no connection to the report, the patient signs in to the App and reads the result there. NHS England states that patients can see “some GP and hospital ordered test results” in the App, and only entries added since the practice switched access on. [13], [67]

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 |  |  | The result, sent when the trust’s laboratory reports it | MESH | [13] |
| 2 | Patient |  | A request to see the record, at a later time | NHS login | [68] |
| 3 |  |  | The request for the record, with the NHS login credentials | IM1 Patient API | [55] |
| 4 |  |  | The query against the practice’s record | IM1 | [56] |
| 5 |  |  | The result, as an entry in the practice’s record | IM1 | [67] |
| 6 |  |  | The result on screen | IM1 | [56] |
| 7 |  | Patient | An explanation of what the result means |  | [69] |

Steps 1 and 2 are separate events. The practice holds the result whether or not the patient signs in.

The result is a finding the practice now holds, so the App shows it through the practice’s record. The trust’s EPR is never read (Section 4.7).

### 3.12 Finding a document

A clinician searches by NHS number for a letter held somewhere else, in order to find it without knowing which organisation holds it. The holder publishes a pointer so that the search finds the document, and returns the content when asked.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Clinician |  | A search by NHS number | NRL | [53] |
| 2 |  |  | The pointer: what the document is, who holds it, how to fetch it | NRL | [53] |
| 3 |  |  | A request for the document |  | [66] |
| 4 |  |  | The document | FHIR document reference | [53], [36] |

The index holds pointers and no content. The App shows the documents a trust publishes and opens the trust’s portal for the rest. [66]

### 3.13 Charging an overseas visitor

An overseas visitor manager records that a patient is chargeable, so that the trust can bill for their care. The manager looks the patient up in the national view and records the status there.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Overseas visitor manager |  | A search for the patient, by NHS number | NCRS | [63] |
| 2 |  |  | The patient’s name, address, and NHS number | PDS | [63], [51] |
| 3 |  | Overseas visitor manager | The demographics, with any status already recorded | NCRS | [63] |
| 4 | Overseas visitor manager |  | The chargeable status, recorded in the portal | NCRS | [63] |

NCRS holds the chargeable status and nothing else of its own; the demographics it shows come from PDS. [63], [51]

### 3.14 Asking for a copy

A patient asks each holder for a copy of the record, to see what each one holds. The right is owed by each controller separately.

| Step | From | To | What passes | Standard | Source |
|----|----|----|----|----|----|
| 1 | Patient |  | A subject access request to the practice | UK GDPR Article 15 | [70] |
| 2 | Patient |  | A second request, to the trust | UK GDPR Article 15 | [70] |
| 3 |  | Patient | A “reasonable and proportionate search” of what the practice holds | Data (Use and Access) Act 2025, s.78 | [71], [72] |
| 4 |  | Patient | A “reasonable and proportionate search” of what the trust holds | Data (Use and Access) Act 2025, s.78 | [71], [72] |

The patient asks twice and receives two copies, which can differ in what they include. The App cannot be used for either of these type of request. [73]
