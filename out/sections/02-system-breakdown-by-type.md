---
title: "2 System breakdown by type"
part: 2
of: 12
date: "2026-12-12"
parent: "out/nhs.md"
source: "https://github.com/tcorbettclark/nhs"
---
# 2 System breakdown by type

Part 2 of 12 of *Research on Patient Records in the NHS*. The complete note is `out/nhs.md`; its reference list is at the end, and the section, table and figure numbers in the text resolve there.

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
