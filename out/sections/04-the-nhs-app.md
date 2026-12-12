---
title: "4 The NHS App"
part: 4
of: 12
date: "2026-12-12"
parent: "out/nhs.md"
source: "https://github.com/tcorbettclark/nhs"
---
# 4 The NHS App

Part 4 of 12 of *Research on Patient Records in the NHS*. The complete note is `out/nhs.md`; its reference list is at the end, and the section, table and figure numbers in the text resolve there.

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
