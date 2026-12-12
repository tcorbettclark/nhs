// Working note: extending the NHS App to the trust record.
// Builds on nhs-patient-records.typ and shares refs.yml with it; does not change nhs-patient-records.typ,
// theme.typ or data/. Build with:
//   typst compile nhs-app-extension.typ nhs-app-extension_YYYY-MM-DD.pdf --input date=YYYY-MM-DD

#import "theme.typ": *
#import "figs/lib.typ": actor-info
#import "figs/fig-opt-a.typ": fig as fig-opt-a, rows as rows-opt-a
#import "figs/fig-opt-b.typ": fig as fig-opt-b, rows as rows-opt-b
#import "figs/fig-opt-c.typ": fig as fig-opt-c, rows as rows-opt-c
#import "figs/fig-opt-c-direct.typ": fig as fig-opt-c-direct, rows as rows-opt-c-direct
#import "figs/fig-opt-d.typ": fig as fig-opt-d, rows as rows-opt-d

#let build-date = sys.inputs.at("date", default: "2026-12-10")
#let stamp = datetime(
  year: int(build-date.slice(0, 4)),
  month: int(build-date.slice(5, 7)),
  day: int(build-date.slice(8, 10)),
)

// A table with the note's frame, a caption and no CSV behind it.
#let wtable(header, body, widths, caption: none, size: 8.5pt) = figure(
  kind: table,
  caption: caption,
  {
    set text(size: size, hyphenate: false)
    table-frame(header, body, widths)
  },
)

// A step table for an approach figure: the rows the ladder draws, so the
// picture and the detail cannot disagree. It sits inside the figure, so the
// two cannot be split across a page.
#let step-table(rows) = block({
  set text(size: 8.5pt, hyphenate: false)
  table-frame(
    ([Step], [From], [To], [What]),
    rows.map(r => (str(r.at(0)), actor-info(r.at(1)).label,
      actor-info(r.at(2)).label, r.at(3))),
    (8%, 27%, 27%, 38%),
  )
})

#show: report.with(
  title: "Extending the NHS App to Hospital Records",
  author: "Dr Timothy Corbett-Clark",
  date: stamp.display("[day padding:none] [month repr:long] [year]"),
  repo: "https://github.com/tcorbettclark/nhs",
  contents-on-cover: true,
  about: [
    #block(above: 0pt, below: 0.9em, width: 100%)[
      #align(center)[
        #set text(font: sans, size: 14pt, weight: "bold")
        About
        #v(1em)
      ]
    ]
    #outline(depth: 3, title: none)
  ],
  description: "Working note on extending the NHS App to hospital records: the approaches, the routes each depends on, and how far each meets the scope.",
  keywords: ("NHS", "patient records", "hospital records", "NHS App", "interoperability"),
)

= Scope <sec-scope>
The NHS App provides patients with access to their GP records and to some hospital data: appointments, referrals, waiting-list position, and the letters and questionnaires a trust publishes to its patient portal. It does not include the hospital record: the entries, results, and reports an acute trust creates during treatment.
What would it take to add these records, accepting that many/most were written for use by clinicians and not for patients?

== The patient record
The patient record, also called the medical record, is the formal, curated collection of documents and entries that clinicians rely on to make care decisions, and the organisation maintains it as evidence of the care it gave. #cite(<records-scope>, <records-obligations>) The Data Protection Act 2018 defines a health record as data concerning health made by or on behalf of a health professional in connection with the diagnosis, care, or treatment of the person. #cite(<dpa-s205>) The Records Management Code of Practice states that records of NHS organisations are public records; that staff are responsible for the records they create or use; and that providers must keep accurate, complete, and detailed records. #cite(<records-obligations>) Legislation also requires records to be held as proof of an activity if a claim is made. #cite(<records-obligations>) Each organisation keeps its own record and decides why and how it is used. Controller status is decided case by case, and in the usual arrangement the GP practice is the controller of the GP record and each trust is the controller of its own. #cite(<records-scope>, <nhsdigital-controllers>)

Each trust holds and maintains a care record: the clinical entries for each contact, test and imaging reports, mental health and maternity records, care plans, and the documents the trust produces. #cite(<records-scope>, <records-retention>) The documents include the discharge summary for an inpatient stay, the outpatient clinic letter, referral and appointment letters, outcome letters, and pre-appointment questionnaires. #cite(<toc-discharge-standard>, <outpatient-letter>, <nhsapp-documents>) The care plans include mental health crisis plans, ReSPECT forms, treatment escalation plans, and advance care plans. #cite(<nrl-service>, <nrl-roadmap>) The App would add the record a trust holds, of which the documents it lists today are a part, in the human-readable form the scope asks for: a letter, a report, a care plan, or an entry rendered as text. #cite(<nhsapp-documents>) The scope includes the imaging report, not the image.

Much of the record is not written for a patient to read. An outpatient letter may be addressed to the patient, and the Professional Record Standards Body calls that best practice. #cite(<prsb-outpatient-letter>) The record uses Systematized Nomenclature of Medicine Clinical Terms (SNOMED CT) for clinical coding, and the discharge summary is addressed to the practice. #cite(<snomed-ct>, <toc-discharge-spec>) The patient receives a printed copy of the summary from the clinician. #cite(<toc-discharge-spec>) Some entries name third parties, and some may cause serious harm if disclosed. #cite(<ico-health-info>) The practice or trust decides which parts a patient may see in the App. #cite(<gp-records-app>, <nhsapp-documents>) The App already warns that a document may contain sensitive information, and some documents show as unavailable. #cite(<nhsapp-documents>)

== Assumptions
The approaches explored below are based on the following assumptions:

- Read-only access to a copy of the patient's own hospital records, as permitted by the originating trust.
- The App shows human-readable text, whatever the payload: a document in A and B, a record rendered as text in C and D.
- Ultimately include records from all trust types, but starting with acute care trusts.
- Show clear provenance and timestamp metadata.
- Optional notification to the patient when new data appears in their record.
- No merging of GP and hospital records, and no matching of entries across them.
- England only.
- The NRL, the PCA, and MESH continue to run under whichever body inherits NHS England's functions.
- Images, social care, and private care are out of scope.

== Criteria for an approach
The ideal approach will be practical and uncomplicated, and able to be implemented relatively quickly using existing systems and providers.
It should not increase the complexity of an already overly complicated landscape; nor should it hinder or conflict with any existing major initiatives.

The summary compares the approaches on what each puts in the App, what it keeps, and who decides what the patient sees.

// Sections 2 and 3 are long enough to be read on their own, so each opens a
// page. Weak, so a section that already starts a page takes no extra leaf.
#pagebreak(weak: true)
= The App today <sec-app-today>
The App is mostly a reader. It holds a small set of patient-supplied data
but no clinical record of its own.
#cite(<nhsapp-tech-spec>, <nhsapp-messaging-privacy>)

== Patient-supplied data
The patient supplies a small set of data: identity and demographics, the
pharmacy nomination, access and proxy choices, questionnaire answers, the
organ-donation decision, messages, and any patient-entered data in a
personal health record (PHR).
#cite(<nhsapp-tech-spec>, <nhsapp-messaging-privacy>)

A patient needs no identity document to register with a practice; an NHS
number only makes the record easier to find. The practice enters the facts
in its own system, and the Personal Demographics Service (PDS) carries the
demographics and the registered practice as the national index. PDS holds
80 million records, 60 million for people currently registered with a GP,
and no clinical data. #cite(<nhsuk-register-gp>, <pds-service>)

The App keeps little. It holds the messages sent to it for as long as the
NHS login exists. NHS login holds the identity account. #cite(<nhsapp-messaging-privacy>, <nhsapp-tech-spec>)

== Data sources used by the App
The App reads the GP record through Interface Mechanism 1 (IM1) and GP
Connect. It reads demographics through PDS. And it reads from the Patient Care
Aggregator (PCA) and the e-Referral Service (e-RS), and obtains prescription status from the Electronic
Prescription Service (EPS). The Spine hosts PDS and EPS.
#cite(<nhsapp-tech-spec>, <im1-standards>, <pds-service>, <pca-how>,
<nhsapp-appointments>, <eps-service>)

It does not read the trust electronic patient record (EPR), the Summary
Care Record (SCR), the National Care Records Service (NCRS), the pharmacy
system or 111. The SCR and NCRS are clinician-facing and have no patient
route. #cite(<scr-service>, <ncrs-service>)

== Data missing from the App
The App does not show the hospital record, although it does show some information from hospitals: appointments, referrals, waiting-list position, letters, and questionnaires. The record those letters and questionnaires come from is absent. #cite(<nhsapp-documents>, <pca-how>)

The other gaps are the historic GP record (the App shows only entries added
after the practice switched access on), mental health and community
records, images, social care, private care, patient-generated data, and
dental, optometry, and pharmacy records. Each has a different holder and a
different legal regime. #cite(<gp-records-app>)

== Existing routes for data from a trust
A route from a trust to the App exists for documents, appointments,
referrals, and discharges. None reads the trust's EPR. The routes divide
into five kinds:

#wtable(
  ([Kind], [Example], [Carries], [Patient-facing today]),
  (
    ([Pointer], [The National Record Locator (NRL)], [A document pointer; the content stays at the trust], [Clinician today; the roadmap plans the App as a consumer]),
    ([Aggregator], [The PCA and e-RS], [Appointments, referrals, and document flags], [Yes]),
    ([Push], [Transfer of Care over the Message Exchange for Social Care and Health (MESH)], [The discharge summary to the practice], [Indirect]),
    ([Portal], [A trust patient portal], [The letters and questionnaires the trust publishes], [Yes: in the App, or by link-out]),
    ([Copy], [The national waiting-list store], [Waiting-list position and estimated wait], [Yes]),
  ),
  (12%, 26%, 38%, 24%),
  caption: [Routes from a trust to the App.],
)

The closest route to the trust's record is the NRL. It is a national index
of document pointers, searched by NHS number, and the content stays with
the holder. It carries no structured record. It is intended to be used by clinicians.
A patient-facing query needs a policy and information-governance change.
#cite(<nrl-service>, <nhsapp-documents>)

#pagebreak(weak: true)
= Possible approaches <sec-approaches>

To explore the edges and consequences, four different approaches are described below.

#wtable(
  ([Approach], [What the App calls], [What the trust implements], [Extra copies], [Main risk]),
  (
    ([A. The NRL and the trust's document], [The NRL, then the document at the trust], [A `DocumentReference` for each patient-visible document, and the document at a URL], [None], [The trust must publish and redact each document]),
    ([B. A copy in the GP record, over MESH], [The GP record], [A document sent to the practice over MESH], [The GP record], [The practice must collect and file; new document types need a standard]),
    ([C. The PCA and a shared care record], [The PCA, as it does for appointments], [A record returned by the shared care record or the EPR], [A regional shared care record, where present], [Coverage follows the platforms; a patient-facing rule at each trust]),
    ([D. A national copy], [The Single Patient Record (SPR) or a national store], [A feed or a shared record], [A national copy], [Retention, controller status, staleness, cost, duplication]),
  ),
  (18%, 21%, 26%, 17%, 18%),
  caption: [Possible approaches to extending the App.],
)

== Approach A: The NRL pointer and the document at the trust <sec-approach-a>
The National Record Locator (NRL) is an index that holds a
pointer for each shared document: what the document is, who holds it, and how
to fetch it. The pointer is searched by NHS number, and the content stays
with the trust. #cite(<nrl-service>)

The NRL has been live since 2018. #cite(<nrl-service>) In version 2.8 the
pointer is a FHIR STU3 `DocumentReference` under the `NRL-DocumentReference-1`
profile, and the search API is FHIR as well. The API catalogue lists version 3 as beta and
version 2.8 in production; the roadmap records version 3.0 uplifted to a gold
service, and the legacy 2.8 APIs due for decommission between July and
September 2026. #cite(<nrl-pointer-resource>, <nrl-api-catalogue>,
<nrl-roadmap>) The pointer holds an absolute URL for the document on the
provider's system, and the consumer fetches the content from that URL through
the Spine Secure Proxy (SSP). #cite(<nrl-retrieval>, <nrl-service>) The live
retrieval format is an unstructured document, a PDF or text with its MIME
type; the structured formats, an allergy list, an observation list and a
vaccination list, are listed as upcoming. #cite(<nrl-retrieval>)

The records in active use are care and emergency plans: mental health crisis
plans, ReSPECT forms, Treatment Escalation Plans, advance care plans,
end-of-life plans, and International Patient Summary PDFs.
#cite(<nrl-service>, <nrl-roadmap>)

The publisher is not always the trust. Mental health trusts publish from
their own record system. #cite(<nrl-service>)
Regional shared care record platforms --- Graphnet, Interweave, Orion,
InterSystems, Plexus, and Bettercare --- publish on behalf of trusts, and
Interweave publishes International Patient Summary PDFs for University
Hospitals Leicester and Humber Teaching Hospital. #cite(<nrl-roadmap>)

Today the NRL is clinician-facing. #cite(<nrl-service>) Most consumers read
it through the National Care Records Service and some through a regional
shared care record application. #cite(<nrl-service>) No patient queries it,
and no trust was found that publishes a directly queryable FHIR document
endpoint.

A variant of this approach uses Patients Know Best. It accepts documents
from trusts and publishes its own FHIR R4 API. #cite(<pkb-document-reference>,
<pkb-fhir-api>) However, only 31 of about 200 trusts use it, and organisations
pay for it. #cite(<techregister-pkb>, <pkb-1in6>, <epr-list-6b>) The platform
holds the copy, so the patient's rights, retention, and correction attach to
that copy as well as to the trust's record. #cite(<nhsdigital-controllers>)

NHS England Digital's NRL roadmap lists "Support healthcare worker and patient
access authentication modes" and "Onboard the NHS App as a consumer" as future
work. It plans to embed retrieval in the NRL "so that separate onboarding and
endpoint configuration is not required". #cite(<nrl-roadmap>)

Under this approach, the trust would publish a patient-visible document on
its own system and register a `DocumentReference` in the NRL: the document's
metadata, and the URL to fetch it. #cite(<nrl-retrieval>) The App would query
the NRL with the patient's NHS number, receive the pointer, and fetch the
document from the trust. The trust would remain the holder and the controller.
The App would keep no copy; a short-lived cache, if used, would need an
explicit retention rule. The pointer and the fetch are in @fig-opt-a.
#figure(
  stack(spacing: 0.65em,
    fig-opt-a,
    step-table(rows-opt-a),
  ),
  kind: image,
  placement: none,
  caption: [The NRL pointer and the document fetch.]) <fig-opt-a>

A trust that publishes today exposes a URL behind the SSP, and each endpoint
needs onboarding and configuration. #cite(<nrl-retrieval>, <nrl-roadmap>) The
App would authenticate the patient through NHS login. The trust would
authorise the request under its own rule, and its endpoint would return the
document only where the NHS number belongs to its record.
#cite(<nhsapp-tech-spec>)

The document could be a PDF, text, or an image a person can read: a scanned
letter or a photograph of a letter. Radiology images are out of scope. The App
would render the content; no structured data is required.

Each trust must publish the document where the App can fetch it, and redact
it. The NRL only points; it does not supply the content.
A trust that does not publish would not be reached by this route. The live
examples are plans a clinician writes for other clinicians, not the letters,
reports, and entries a patient asks for; a discharge summary reaches a
practice over MESH today (@sec-approach-b).
#cite(<nrl-service>, <toc-discharge-standard>)

To implement this approach:

- The NRL must accept a patient as a consumer: an authentication mode for a
  patient, an onboarding for the App, and a policy that lets a patient query
  the index. #cite(<nrl-roadmap>)
- Each trust must serve the document from a URL behind the SSP, and register
  a `DocumentReference` in the NRL that points to it. #cite(<nrl-retrieval>)
- Each trust must decide what the patient may see, and redact the rest. The
  live NRL documents are care plans, so the letters, reports, and entries the
  scope asks for would be new NRL publications for most trusts.
  #cite(<nrl-service>, <nrl-roadmap>)
- The App must read the NRL by NHS number, take the pointer, and fetch the
  document through the SSP. It keeps no copy, and a cache needs a retention rule.
  #cite(<nrl-retrieval>)

== Approach B: A copy filed in the GP record, sent over MESH <sec-approach-b>
The Message Exchange for Social Care and Health (MESH) is a national
store-and-forward transport with a mailbox (unrelated to email!) for each connected organisation.
The sender uploads a message, and MESH holds it until the recipient retrieves
it. The recipient acknowledges the download, and NHS England Digital
recommends that it polls every five minutes. If nothing retrieves the message
within five days, MESH sends the sender a non-delivery report, and the sender
can track the delivery status before that. #cite(<mesh-service>) In a month
MESH moves 30 to 60 million messages across about 22,000 active mailboxes.
#cite(<mesh-service>)

A message carries a workflow ID, which tells the recipient what kind of
message it is, and MESH applies routing rules which have been configured by the service team: a carbon-copy rule sends the message to another mailbox as well
as the intended recipient, and a redirect rule sends it somewhere else
instead. #cite(<mesh-service>) MESH serves organisations and has no
patient-facing endpoint. #cite(<mesh-service>)

The existing route is for the Transfer of Care acute inpatient discharge.
#cite(<toc-discharge-standard>) The trust sends the discharge
summary to the patient's registered practice, and the practice files it in
the record. #cite(<toc-discharge-spec>) The message follows the
Interoperability Toolkit 3 (ITK3) message distribution specification: a FHIR
STU3 document sent over MESH with the workflow ID `TOC_FHIR_IP_DISCH`,
answered with `TOC_FHIR_IP_DISCH_ACK`. #cite(<toc-discharge-fhir>)

At the practice end, the specification requires the
receiving system build a human-readable object from the narrative in the
document's `Composition` resource and adds it "to first level workflow". A
member of staff reads it, carries out any action it asks for, and files it
in the patient record. #cite(<toc-discharge-spec>) The reply carries an ITK3
response code, so the trust learns whether the practice's system accepted
the message at business level. #cite(<toc-discharge-spec>) The patient is not
in that loop. The standard expects the printed discharge letter to remain
the patient's copy: an end user prints it and hands it to the patient or
their carer. #cite(<toc-discharge-spec>) NHS England expected both major
suppliers of GP foundation systems to have enabled a FHIR receive capability
in about 99% of practices in England by the end of 2021/22.
#cite(<toc-discharge-implementation-guidance>) No later figure was found.

Today the App reads the GP record, and it shows the document only after the
practice has filed it. The App lists it under Your documents, the GP list,
and not under Hospital and specialist documents. #cite(<nhsapp-documents>)
IM1, the interface mechanism behind the App's GP record, can return
documents and attachments from a patient record. #cite(<im1-standards>,
<nhsapp-tech-spec>)

Under this approach, the trust would use the same route for other patient
record documents: a clinic letter, an appointment outcome, a result letter,
or a scanned document. The trust would send the document to the practice over
MESH, and the practice would file it in the GP record. The App would then
show it through the GP record. #cite(<toc-discharge-standard>, <mesh-service>)

The clinic letter has a message of its own. The Transfer of Care outpatient
clinic letter is an ITK3 document over MESH, in production, with the workflow
IDs `TOC_FHIR_OP_ATTEN` and `TOC_FHIR_OP_ATTEN_ACK`.
#cite(<toc-outpatient-letter-fhir>) The outpatient letter standard behind it
is active, and the Transfer of Care initiative is mandated by the NHS
Standard Contract across inpatient, emergency care, mental health, and
outpatient settings. #cite(<outpatient-letter>)

The 2022 specification left emergency care discharge, mental health
discharge, and maternity outside its message, and put outpatient letters in
later standards work. #cite(<toc-discharge-spec>) The mental health discharge
has since gained a message of its own: an ITK3 FHIR document over MESH with
the workflow IDs `TOC_FHIR_MH_DISCH` and `TOC_FHIR_MH_DISCH_ACK`, in
production. #cite(<toc-mental-health-discharge-fhir>) A document type with no
message of its own has no standardised payload and no workflow ID that the
practice's system recognises, so the trust and the practice need a local
agreement and a member of practice staff places the file in the record by
hand. #cite(<nhsapp-document-uploads>)

The practice also decides what the patient sees. It uploads documents to
the record, chooses the date from which patients can view them, and can hide
a document or block access for a patient at risk of harm. Since November 2023
it must give access to new entries as they are added; the discretion is over
the historic record and over a document that would put the patient at risk.
#cite(<nhsapp-document-uploads>, <gp-records-app>) The file must be one the
App renders: a PDF, a Word document, a text file, or an image. SystmOne takes
files under 2MB and EMIS Web under 4MB, and a file outside the list returns
an error in the App. #cite(<nhsapp-document-uploads>)

The patient would read what the practice filed: the rendered document, a
PDF, or an image of a letter. Radiology images are out of scope. No structured
data is required. The route is shown in @fig-opt-b.
#figure(
  stack(spacing: 0.65em,
    fig-opt-b,
    step-table(rows-opt-b),
  ),
  kind: image,
  placement: none,
  caption: [The MESH route to the practice and the App.]) <fig-opt-b>

This would be an indirect route. The end result would be patient record data
in the App, but it would arrive through the GP system. The trust remains the
controller of its record; the practice becomes the controller of the copy
filed in the GP record, and the trust's release rule no longer applies to that
copy. The App would read the GP record.

The route would reuse a mechanism already in place for discharge. It would
not need a new patient-facing trust API or a national store, and it would ask
nothing new of the App. The cost would be at the practice: staff time to read,
action, and file each document. The practice's controls would then determine
what the patient sees.

The filed copy is part of the GP record. The record moves with the patient
when they change practice, so the copy travels with it, except where both
practices use SystmOne. #cite(<gp2gp>, <nhsengland-gp2gp-contract>) MESH can
also deliver a second copy of each message to another mailbox under a
carbon-copy rule, so a national document store can be fed from the same send.

This approach would meet the objective for displayable documents where the
practice already receives and files them. It would not be a direct route to
the trust's record, and it would not cover documents the practice does not
file.

To implement this approach:

- Each trust must send the clinic letters, appointment outcomes, and result
  letters it does not send today. Only the discharge summary, the mental
  health discharge summary, and the outpatient clinic letter have an ITK3
  message of their own. #cite(<toc-discharge-standard>,
  <toc-mental-health-discharge-fhir>, <toc-outpatient-letter-fhir>)
- A document type with no ITK3 message needs a standard payload and a
  workflow ID that the practice's system recognises, or a local agreement
  with each practice and a member of staff who files the file by hand.
  #cite(<nhsapp-document-uploads>)
- Practice staff must read, action, and file each document. SystmOne takes
  files under 2MB and EMIS Web under 4MB, and the file must be one the App
  renders. #cite(<nhsapp-document-uploads>, <toc-discharge-spec>)
- The practice must decide what the patient may see: the date from which the
  record is shown, and whether a document is hidden.
  #cite(<nhsapp-document-uploads>)
- The App needs no change: it already reads the GP record through IM1 and
  renders a PDF or an image. #cite(<im1-standards>, <nhsapp-tech-spec>)

== Approach C: The PCA, then a shared care record or the EPR <sec-approach-c>
The App already reads hospital appointments, referrals, and document flags
from a national aggregator. The Patient Care Aggregator (PCA) holds record
locators, which identify the booking system that holds a patient's data. It
returns a summary of referrals and bookings and a flag where a document or
questionnaire needs action; the detail stays in the booking system. NHS
England Digital restricts the API to the App: "the patient-facing Patient Care
Aggregator API can only be used by our own NHS App".
#cite(<pca-how>, <wayfinder-spec>)

A regional shared care record joins providers within a region for clinicians,
and holds a copy of data from several of them #cite(<nhsengland-sharedcare>). Six
platforms --- Graphnet, Interweave, Orion, InterSystems, Plexus, and
Bettercare --- publish on behalf of trusts to the NRL. #cite(<nrl-roadmap>)
Each trust also runs its own EPR: about 200 trusts, drawing on 31 products.
#cite(<epr-list-6b>)

GP Connect is the same pattern in front of the GP systems: a set of APIs and
a mediation service, so that a consumer integrates once rather than once per
supplier, with no copy and compliance and governance requirements on each
consumer. #cite(<gpconnect-how>, <gpconnect-pfs>, <nhsdigital-gpconnect>) It
is not the App's route to most GP records. IM1 is, supplier by supplier, with
each practice authorising the pairing, and the Patient Facing APIs serve
practices on Medicus only. #cite(<nhsdigital-im1>, <im1-standards>,
<nhsapp-tech-spec>, <gpconnect-pfs>, <nhse-medicus>)

None of them reads the trust record for a patient. The PCA carries
appointments, referrals, documents, and questionnaires, and no record. The
shared care records are regional and give patients no direct access.
#cite(<nhsengland-sharedcare>, <spr-factsheet>) NCRS reads across services for
clinicians, but it stores the chargeable status and is a portal.
#cite(<ncrs-service>) No instrument requires an EPR supplier to provide an
interface mechanism.

Under this approach the App would read a record from the PCA, in the same way
it reads appointments. The PCA would hold a locator for the trust, or for the
regional shared care record that holds the trust's data, similar to how it
holds a locator for each booking system. If the trust takes part in a
shared care record then the PCA would read that copy. This route is shown in @fig-opt-c.
#figure(
  stack(spacing: 0.65em,
    fig-opt-c,
    step-table(rows-opt-c),
  ),
  kind: image,
  placement: none,
  caption: [The route through a regional shared care record.]) <fig-opt-c>

No service would be added. The data would be assembled for the request and
not kept: the Wayfinder specification records each flow as stored, cached, or
transient, and the PCA's patient-facing flows as transient.
#cite(<wayfinder-spec>)

The record from a trust would carry FHIR R4 with UK Core profiles, which
DAPB4020 mandates for exchange. #cite(<standards-ukcore>, <dapb4020>)

Coverage would depend on the region. A trust that takes part in a regional
shared care record would have a copy of its data in that record, and the PCA
would read it there. A shared care record serves clinicians today, so the
trust's rules would determine what the App may show. If a trust does not take
part then the PCA could fetch directly from the EPR. This direct route is
shown in @fig-opt-c-direct.
#figure(
  stack(spacing: 0.65em,
    fig-opt-c-direct,
    step-table(rows-opt-c-direct),
  ),
  kind: image,
  placement: none,
  caption: [The direct route to a trust in no shared care record.]) <fig-opt-c-direct>

The SPR initiative will be built on existing EPRs and shared care records,
delivered through contracts with multiple suppliers. #cite(<spr-factsheet>)
This approach is consistent with SPR plans.

The approach would need no new national service, no store, and no interface
at any trust that takes part in a regional shared care record.

To implement this approach:

- The PCA must hold a locator for the trust, or for the regional shared care
  record that holds its data, in the same way as it holds one for each booking
  system, and it must return the record rather than a booking summary.
  #cite(<pca-how>, <wayfinder-spec>)
- Each regional shared care record must return a patient's record to the PCA,
  in FHIR R4 with UK Core. #cite(<nhsengland-sharedcare>, <standards-ukcore>,
  <dapb4020>)
- A trust in no shared care record must return the record from its EPR, or
  wait for a shared care record to include it.
  #cite(<epr-list-6b>, <nhsengland-sharedcare>)
- Each trust must decide what the patient may see, and the shared care record
  must apply that rule. A shared care record serves clinicians today, so a
  patient-facing rule would be new. #cite(<nhsengland-sharedcare>)
- The App must show the record items the PCA returns, with the source
  organisation and the date on each item. #cite(<pca-how>, <nhsapp-documents>)

== Approach D: A national copy <sec-approach-d>
A national copy of part of the GP record already runs. The SCR is uploaded
automatically from the GP clinical systems and holds the current medication,
allergies, and adverse reactions, plus additional information where the
patient has agreed to it. #cite(<scr-service>, <scr-viewing>) NHS England
Digital put the coverage at over 96% of people in England in June 2020.
#cite(<scr-viewing>) Clinicians read it through NCRS, trust portals, 111,
and out-of-hours services. #cite(<scr-service>)

Each GP system pushes the
fields it holds, and the rest of the GP record stays at the practice.
#cite(<scr-service>) No national copy holds the trust record. Regional
shared care records are copies for clinicians within a region, and they give
patients no direct access. #cite(<nhsengland-sharedcare>, <spr-factsheet>)

The SPR plan is to join patient data from existing source
systems into one record, for clinicians and for patients, with patients
viewing a core set in the App from 2028 and the whole population by 2030. It
is to be built on existing EPRs and shared care records, delivered through
contracts with multiple suppliers, and rolled out first along the maternity
and frailty pathways. #cite(<spr-factsheet>, <spr-nhsengland>,
<kingsfund-spr>) The Health Bill would supply the statutory framework, and
the same bill abolishes NHS England and transfers its functions to the
Department of Health and Social Care and to integrated care boards.
#cite(<spr-factsheet>, <lords-bill-brief>, <commons-cbp11078>) The
Federated Data Platform (FDP) is an operational analytics platform; it does
not hold the patient record and it does not give the App a patient view.
#cite(<fdp-award>, <fdp-explainer>, <kingsfund-spr>)

Under this approach a national store would join data from EPRs and shared care
records, and the App would read the copy. A national copy is one way to build
the SPR. The write and read paths are in @fig-opt-d.
#figure(
  stack(spacing: 0.65em,
    fig-opt-d,
    step-table(rows-opt-d),
  ),
  kind: image,
  placement: none,
  caption: [A national copy fed by trusts and read by the App.]) <fig-opt-d>

The copy would need a retention rule, a controller analysis, a correction
route, and a freshness measure, and it would concentrate the record in one
place. #cite(<nhsdigital-controllers>)

Each record would carry the source organisation, the source record
identifier, the version, the date, and the last refresh. The source would
remain authoritative. A correction would go to the source, and the copy would
refresh.

The copy would need a retention rule. The source record has one already: a GP
record of a living patient is under continual retention and is kept for ten
years after death, and an adult record the schedule does not cover elsewhere
is kept for at least eight years. #cite(<records-retention>) The copy would
need a rule for each record.

The feed would be per trust or per EPR product: about 200 trusts drawing on 31
EPR products, against one automatic upload from the two GP systems.
#cite(<epr-list-6b>, <scr-service>) The copy would be available when the trust
is down, and it could be stale, so the App would show the last refresh with
each record.

To implement this approach:

- Each trust, or its EPR supplier, must feed the national copy, and every record must
  carry provenance: source organisation, source record identifier, version,
  date, and last refresh. #cite(<epr-list-6b>)
- Each trust must decide what the patient may see, and the copy must apply
  that rule.
- The copy operator must be named, with a controller or processor status, a
  lawful basis, and a DPIA that maps each flow. #cite(<nhsdigital-controllers>)
- The copy needs a retention rule for each record, and a correction and
  deletion route that reaches the source; the source record has a rule already
  in the Records Management Code of Practice.
  #cite(<records-retention>, <ico-individual-rights>)
- The App must read the national copy over a patient-authenticated API, and
  show each item with its source organisation and the date.

= Summary <sec-summary>

#wtable(
  ([Criterion], [A. NRL], [B. MESH], [C. PCA], [D. Copy]),
  (
    ([The care records are in the App], [The documents a trust publishes], [The documents a practice files], [The record, from the platform or the EPR], [The record, from the copy]),
    ([Provenance and timestamp], [In the NRL pointer], [The practice's filing, not the trust's], [Shown with each item], [Per item, with the last refresh]),
    ([Controlled access and release], [The trust publishes what it chooses], [The practice decides what the patient sees], [The trust's patient-facing rule], [The trust's rule, applied by the copy]),
    ([A copy, or the source], [The source; no copy], [A copy in the GP record], [A copy in the shared care record, or the source], [A national copy]),
    ([Notification of new material], [Not explored], [Not explored], [Partly], [Not explored]),
    ([Every trust type, acute first], [Trusts that publish], [Documents that reach a practice], [Trusts behind a platform, or direct], [Trusts that feed the copy]),
    ([New services], [None], [None], [None], [A national store]),
  ),
  (22%, 20%, 20%, 19%, 19%),
  caption: [How far each approach meets the scope.],
)

= Q&A <sec-qa>

#wtable(
  ([Question], [Answer]),
  (
    ([Is openEHR relevant?], [openEHR is a clinical data model and repository. Some NHS organisations and vendors use it in London and Wales. FHIR is the exchange standard, UK Core FHIR R4 is mandated by DAPB4020, and openEHR is not a mandated national standard. #cite(<interopen-fhir-openehr>, <fhi-interop-pathways>, <standards-ukcore>, <dapb4020>)]),
    ([Why not an API on NCRS?], [NCRS holds the chargeable status and nothing else of its own; everything else it shows comes from another service. It is clinician-facing, has no patient route and holds no copy of the trust EPR. #cite(<ncrs-service>)]),
    ([Why not read the SCR?], [The SCR is a GP summary for direct care, held as a national copy. It has no patient route and holds no trust record. #cite(<scr-service>)]),
    ([Why not use the NRL alone?], [The NRL indexes document pointers by NHS number. It carries no structured record, and it is built for clinicians. A patient-facing query needs a policy change as well as an App screen. #cite(<nrl-service>, <nhsapp-documents>)]),
    ([Why not use a trust portal?], [A portal route is a weblink, or a page the App frames and signs the patient in to. It leaves the patient with a list of portals, each with its own design and access rules, and the App cannot aggregate, search or measure across them. The record stays in the portal. #cite(<nhsapp-tech-spec>, <nhsapp-documents>)]),
    ([Why not use a shared care record?], [A shared care record joins providers within a region for clinicians. It is regional, its coverage is incomplete, and it has no national patient route. Approach C reads it through the PCA, not as the App's route, so the limit stays: a trust that joins no shared care record needs another route. #cite(<nhsengland-sharedcare>, <spr-factsheet>)]),
    ([Should the App hold the record?], [The App holds messages and session state. A clinical record in the App would make its operator the controller of that record, with retention, correction, and liability duties that attach to a record it does not hold today. The copy is a separate store with its own controller analysis.]),
    ([Is the Federated Data Platform the answer?], [The FDP is an operational analytics platform. It does not hold the patient record and does not give the App a patient view. #cite(<fdp-award>, <fdp-explainer>, <kingsfund-spr>)]),
    ([Why not wait for the SPR?], [The SPR will join patient data from existing systems into one record, with patients viewing a core set in the App from 2028. #cite(<spr-factsheet>, <spr-nhsengland>)]),
    ([Does Article 15 already give the patient this?], [Article 15 gives a right to a copy on request, with a reasonable and proportionate search. It does not require continuous digital access or an API, and it does not put the record in the App. #cite(<uk-gdpr-art15>, <ico-guide-subject-access>)]),
    ([Why not use GP Connect?], [GP Connect is the national mediation service in front of GP systems. It does not read a trust EPR, so it is not a route to the trust record. #cite(<nhsdigital-gpconnect>, <im1-standards>)]),
    ([Why not put an API at each trust?], [The App would need an integration with each trust. About 200 trusts across 31 EPR products make that too many. Approach C reuses the PCA, which the App already reads from, and the shared care records already in place (@sec-approach-c). #cite(<epr-list-6b>)]),
    ([Do we need a new standard?], [FHIR R4 with UK Core profiles is already mandated for the exchange, and a record query can be profiled on it. A new standard would add a conformance burden without adding a route. #cite(<standards-ukcore>, <dapb4020>, <standards-fhir>)]),
  ),
  (24%, 76%),
  caption: [Answers to likely questions.],
)

= Glossary <sec-glossary>

// Typst cannot read its own prose, so the terms the glossary prints are
// written out here and `make check` fails if this list and the words in this
// file disagree. A term counts as used if it or one of its aliases in
// data/glossary.csv appears in the file.
#let app-terms = (
  "111", "DAPB4020", "Data Protection Act 2018", "EMIS", "EMIS Web", "EPR",
  "EPS", "e-RS", "FDP",
  "FHIR", "GP Connect", "IM1", "ITK3", "Medicus", "MESH", "NCRS",
  "NHS App", "NHS login", "NRL", "PCA", "PDS", "PHR", "Patient portal",
  "Records Management Code of Practice", "SCR", "Shared care record",
  "SNOMED CT", "Spine", "SPR", "SystmOne",
  "UK Core FHIR R4", "Wayfinder",
)
#gloss-table(
  gloss-rows.filter(r => r.term in app-terms),
  cols: ("term", "expansion", "what", "pedigree", "cite"),
  widths: (19%, 19%, 28%, 28%, 6%),
)

#heading(numbering: none)[References]
#bibliography("refs.yml", style: "ieee", title: none)
