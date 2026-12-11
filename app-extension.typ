// Working note: extending the NHS App to the trust record.
// Builds on main.typ and shares refs.yml with it; does not change main.typ,
// theme.typ or data/. Build with:
//   typst compile app-extension.typ app-extension.pdf --input date=YYYY-MM-DD

#import "theme.typ": *
#import "figs/fig-opt-a.typ": fig as fig-opt-a
#import "figs/fig-opt-b.typ": fig as fig-opt-b
#import "figs/fig-opt-c.typ": fig as fig-opt-c
#import "figs/fig-opt-c-direct.typ": fig as fig-opt-c-direct
#import "figs/fig-opt-d.typ": fig as fig-opt-d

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

#show: report.with(
  title: "Approaches to extend the NHS App",
  author: "Dr Timothy Corbett-Clark",
  date: stamp.display("[day padding:none] [month repr:long] [year]"),
  about: [
    #block(above: 0pt, below: 0.9em, width: 100%)[
      #align(center)[
        #set text(font: sans, size: 14pt, weight: "bold")
        About
      ]
    ]
    The document explores approaches to extend the NHS App. It covers:

    + Scope of an extension, with assumptions.
    + Overview of the App today.
    + Four possible approaches.
    + Challenges and benefits.
    + Open questions and issues.
    + TODO: complete once rest of doc updated
  ],
)

= The scope <sec-scope>
The NHS App provides patients with access to their GP records and some related hospital data, but it does not include records created by trusts during any hospital treatments.
What would it take to add those hospital records?

The working assumptions/requirements are:

- Read-only access to a copy of the patient's own hospital records, as permitted by the originating trust.
- The records do not need to be structured; just human readable.
- Ultimately include records from all trust types, but starting with acute care trusts.
- Show clear provenance and timestamp metadata.
- Optional notification to the patient when new data appears in their record.
- No integration or linkage with existing information displayed in the App.
- England only (the NHS App is England and the Isle of Man; Wales, Scotland and Northern Ireland have their own apps and records).
- Imaging, social care, and private care are out of scope.

The ideal approach will be practical and uncomplicated, and able to be implemented relatively quickly using existing systems and providers.
It should not increase the complexity of an already overly complicated landscape; nor should it hinder or conflict with any existing major initiatives.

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
The App does not show clinical records from hospitals, although it does show some information from hospitals: appointments, referrals, waiting-list position, letters, and questionnaires. The record created by a trust during patient treatment is absent. #cite(<nhsapp-documents>, <pca-how>)

The other gaps are the historic GP record (the App shows only entries added
after the practice switched access on), mental health and community
records, imaging, social care, private care, patient-generated data, and
dental, optometry, and pharmacy records. Each has a different holder and a
different legal regime. #cite(<gp-records-app>)

== Existing routes for data from a trust
A route from a trust to the App exists for documents, appointments,
referrals, and discharges. None reads the trust's EPR. The routes divide
into five kinds:

#wtable(
  ([Kind], [Example], [Carries], [Patient-facing today]),
  (
    ([Pointer], [The National Record Locator (NRL)], [A document pointer; the content stays at the trust], [Clinician today; the App's route is not stated]),
    ([Aggregator], [The PCA and e-RS], [Appointments, referrals, and document flags], [Yes]),
    ([Push], [Transfer of Care over the Message Exchange for Social Care and Health (MESH)], [The discharge summary to the practice], [Indirect]),
    ([Portal], [A trust portal], [The trust's view of part of the record], [Link-out]),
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

= Possible approaches <sec-options>

To explore the edges and consequences, four different approaches are described below.

#wtable(
  ([Approach], [What the App calls], [What the trust implements], [Central copy], [Coverage], [Main risk]),
  (
    ([A. NRL document access], [The NRL, then the trust's FHIR document endpoint], [A `DocumentReference` and a `Binary` endpoint for each patient-visible document], [None], [Documents only], [The trust must publish and redact; no structured data]),
    ([B. MESH to the practice], [The GP record], [A document sent to the practice over MESH], [At the practice (GP record)], [Documents the practice files], [The practice must collect and file; new document types need a standard]),
    ([C. Broker from existing services], [The PCA, as it does for appointments], [A record returned by the shared care record or the EPR], [None added; regional copies], [Trusts that join a shared care record; the rest direct], [Coverage follows the platforms; a patient-facing rule at each trust]),
    ([D. National copy], [The SPR or a national store], [A feed or a shared record], [Yes], [Structured data and documents], [Retention, controller status, staleness, cost, duplication]),
  ),
  (17%, 20%, 25%, 12%, 12%, 14%),
  caption: [Possible approaches to extending the App.],
)

== Approach A: NRL document access <sec-approach-a>
The National Record Locator (NRL) is an index that holds a
pointer for each shared document: what the document is, who holds it, and how
to fetch it. The pointer is searched by NHS number, and the content stays
with the trust. #cite(<nrl-service>)

The NRL has been live since 2018. #cite(<nrl-service>) The pointer is a FHIR
STU3 `DocumentReference` under the `NRL-DocumentReference-1` profile, and the
search API is FHIR as well. Version 2.8 of the API is in production and
version 3 is in beta. #cite(<nrl-pointer-resource>, <nrl-api-catalogue>) The
pointer holds an absolute URL for the document on the provider's system, and
the consumer fetches the content from that URL through the Spine Secure
Proxy (SSP). #cite(<nrl-retrieval>, <nrl-service>) The live retrieval format
is an unstructured document, a PDF or text with its MIME type; the
structured formats, an allergy list, an observation list and a vaccination
list, are listed as upcoming. #cite(<nrl-retrieval>) None of them is a FHIR
`Binary` read.

The records in active use are care and emergency plans: mental health crisis
plans, ReSPECT forms, Treatment Escalation Plans, advance care plans,
end-of-life plans, and International Patient Summary PDFs.
#cite(<nrl-service>, <nrl-roadmap>)

The publisher is not always the trust. Mental health trusts publish from
their own record system; NHS England reported a live defect in November 2026
in documents uploaded with The Access Group software. #cite(<nrl-service>)
Regional shared care record platforms --- Graphnet, Interweave, Orion,
InterSystems, Plexus, and Bettercare --- publish on behalf of trusts, and
Interweave publishes International Patient Summary PDFs for University
Hospitals Leicester and Humber Teaching Hospital. #cite(<nrl-roadmap>)

Today the NRL is clinician-facing. #cite(<nrl-service>) Most consumers read
it through the National Care Records Service and some through a regional
shared care record application. #cite(<nrl-service>) No patient queries it,
and no trust running a patient-facing FHIR document endpoint could be found. The patient-facing route that exists is a third-party platform:
Patients Know Best accepts documents from trusts and publishes its own FHIR
R4 API. #cite(<pkb-document-reference>, <pkb-fhir-api>)

The NRL roadmap refers to the change needed by this approach. It lists "Support
healthcare worker and patient access authentication modes" and "Onboard the
NHS App as a consumer" as future work, and it plans to embed retrieval in
the NRL "so that separate onboarding and endpoint configuration is not
required". #cite(<nrl-roadmap>)

Under this approach, the trust publishes a patient-visible document to an
endpoint of its own: a `DocumentReference` for the pointer and a `Binary`
for the content. The trust registers the pointer in the NRL. The App queries
the NRL with the patient's NHS number, receives the pointer, and fetches the
content from the trust's endpoint. The trust remains the holder and the
controller. The App keeps no copy; a short-lived cache, if used, needs an
explicit rule. The pointer and the fetch are in @fig-opt-a.
#figure(fig-opt-a, caption: [The NRL pointer and the document fetch.]) <fig-opt-a>

The `Binary` endpoint is part of the design, not an existing pattern: no
live NRL retrieval format returns a FHIR resource. A trust that publishes
today exposes a URL behind the SSP, and each endpoint needs onboarding and
configuration. #cite(<nrl-retrieval>, <nrl-roadmap>) The App authenticates
the patient through NHS login, and the trust authorises the request and
confirms that the NHS number belongs to its record.
#cite(<nhsapp-tech-spec>) A new endpoint would use FHIR R4, which UK Core
FHIR R4 mandates for exchange. #cite(<standards-ukcore>, <dapb4020>) The NRL
query stays on the NRL's FHIR STU3 pointer model.
#cite(<nrl-pointer-resource>)

The `Binary` can carry a PDF, text, or an image a person can read: a scanned
letter or a photograph of a letter. Radiology images are out of scope. The
App renders the content; no structured data is required.

Each trust must expose a patient-facing document endpoint, publish the
document, and redact it. The NRL only points; it does not supply the content.
A trust that does not publish cannot be reached by this route. The live
examples are plans a clinician writes for other clinicians, not the clinic
letters and discharge summaries a patient asks for; a discharge summary
reaches a practice over MESH today (@sec-approach-b).
#cite(<nrl-service>, <toc-discharge-standard>)

To implement this approach, five things must change:

- The NRL must accept a patient as a consumer: an authentication mode for a
  patient, an onboarding for the App, and a policy that lets a patient query
  the index. #cite(<nrl-roadmap>)
- The App must query the NRL by NHS number, take the pointer, and fetch the
  document from the trust's URL through the SSP. It keeps no copy, and a
  cache needs a rule. #cite(<nrl-retrieval>)
- Each trust must expose a `Binary` endpoint on FHIR R4 with UK Core, beside
  the `DocumentReference` it registers in the NRL. #cite(<standards-ukcore>,
  <dapb4020>)
- Each trust must publish the documents a patient asks for and redact the
  rest. The live NRL documents are care plans, so a clinic letter is a new
  publication for most trusts. #cite(<nrl-service>, <nrl-roadmap>)
- Each trust's endpoint must be onboarded and configured in the NRL and
  the SSP before the App can reach it. #cite(<nrl-retrieval>, <nrl-roadmap>)

== Approach B: MESH to the practice and the GP record <sec-approach-b>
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
message it is, and MESH applies routing rules which have been configured the service team: a carbon-copy rule sends the message to another mailbox as well
as the intended recipient, and a redirect rule sends it somewhere else
instead. #cite(<mesh-service>) MESH serves organisations and has no
patient-facing endpoint. #cite(<mesh-service>)

The route that exists is the Transfer of Care acute inpatient discharge
standard. #cite(<toc-discharge-standard>) The trust sends the discharge
summary to the patient's registered practice, and the practice files it in
the record. #cite(<toc-discharge-spec>) The message follows the
Interoperability Toolkit 3 (ITK3) message distribution specification: a FHIR
STU3 document sent over MESH with the workflow ID `TOC_FHIR_IP_DISCH`,
answered with `TOC_FHIR_IP_DISCH_ACK`. #cite(<toc-discharge-fhir>) The
integration is in production, and MESH, on which it runs, is a silver
service supported from 8am to 6pm on weekdays. #cite(<toc-discharge-fhir>)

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
#cite(<toc-discharge-implementation-guidance>)

Today the App reads the GP record, and it shows the document only after the
practice has filed it. The App lists it under Your documents, the GP list,
and not under Hospital and specialist documents. #cite(<nhsapp-documents>)
IM1, the interface mechanism behind the App's GP record, can return
documents and attachments from a patient record. #cite(<im1-standards>,
<nhsapp-tech-spec>) The App does not query MESH and cannot fetch from it.
#cite(<nhsapp-tech-spec>)

Under this approach, the trust uses the same route for other patient record
documents: a clinic letter, an appointment outcome, a result letter, or a
scanned document. The trust sends the document to the practice over MESH, and
the practice files it in the GP record. The App then shows it through the GP
record. #cite(<toc-discharge-standard>, <mesh-service>)

The clinic letter has a message of its own. The Transfer of Care outpatient
clinic letter is an ITK3 document over MESH, in production, with the workflow
IDs `TOC_FHIR_OP_ATTEN` and `TOC_FHIR_OP_ATTEN_ACK`.
#cite(<toc-outpatient-letter-fhir>) The outpatient letter standard behind it
is active, and the Transfer of Care initiative is mandated by the NHS
Standard Contract across inpatient, emergency care, mental health, and
outpatient settings. #cite(<outpatient-letter>)

The 2022 specification left emergency care discharge, mental health
discharge, and maternity outside its message, and put outpatient letters in
later standards work. #cite(<toc-discharge-spec>) A document type with no
message of its own has no standardised payload and no workflow ID that the
practice's system recognises, so the trust and the practice need a local
agreement and a member of practice staff places the file in the record by
hand. #cite(<nhsapp-document-uploads>)

The practice also decides what the patient sees. It uploads documents to
the record, chooses the date from which patients can view them, and can hide
a document or block access for a patient at risk of harm.
#cite(<nhsapp-document-uploads>, <gp-records-app>) The file must be one the
App renders: a PDF, a Word document, a text file, or an image. SystmOne takes
files under 2MB and EMIS Web under 4MB, and a file outside the list returns
an error in the App. #cite(<nhsapp-document-uploads>)

The patient reads what the practice filed: the rendered document, a PDF, or
an image of a letter. Radiology images are out of scope. No structured data
is required. The route is in @fig-opt-b.
#figure(fig-opt-b, caption: [The MESH route to the practice and the App.]) <fig-opt-b>

This is an indirect route. The end result is patient record data in the App,
but it arrives through the GP system. The trust remains the holder of the
source and the controller; the practice holds a filed copy; the App reads
the GP record.

The route reuses a mechanism already in place for discharge. It does not need
a new patient-facing trust API or a national store, and it asks nothing new
of the App. The cost is at the practice: staff time to read, action, and file
each document. The practice's controls then decide what the patient sees.

The filed copy is part of the GP record. The record moves with the patient
when they change practice, so the copy travels with it, except where both
practices use SystmOne. #cite(<gp2gp>, <nhsengland-gp2gp-contract>) MESH can
also deliver a second copy of each message to another mailbox under a
carbon-copy rule, so a national store can be fed from the same send. A
restricted workflow needs approval first. #cite(<mesh-service>)

This approach meets the objective for displayable documents where the
practice already receives and files them. It is not a direct route to the
trust's record, and it does not cover documents the practice does not file.

To implement this approach, five things must change:

- Each trust must send the clinic letters, appointment outcomes, and result
  letters it does not send today. Only the discharge summary and the
  outpatient clinic letter have an ITK3 message of their own.
  #cite(<toc-discharge-standard>, <toc-outpatient-letter-fhir>)
- A document type with no ITK3 message needs a standard payload and a
  workflow ID that the practice's system recognises, or a local agreement
  with each practice and a member of staff who files the file by hand.
  #cite(<nhsapp-document-uploads>)
- Practice staff must read, action, and file each document. SystmOne takes
  files under 2MB and EMIS Web under 4MB, and the file must be one the App
  renders. #cite(<nhsapp-document-uploads>, <toc-discharge-spec>)
- The practice must set the date from which the patient sees the record, and
  decide whether any document is hidden. #cite(<nhsapp-document-uploads>)
- The App needs no change: it already reads the GP record through IM1 and
  renders a PDF or an image. #cite(<im1-standards>, <nhsapp-tech-spec>)

== Approach C: A broker from existing services <sec-approach-c>
The App already reads hospital appointments, referrals, and documents from a
national aggregator. The Patient Care Aggregator (PCA) holds record locators,
which identify the booking system that holds a patient's data, so that the
PCA reads only from that system. It passes appointments, referrals, documents,
and questionnaires through without keeping them. NHS England Digital restricts
the API to the App: "the patient-facing Patient Care Aggregator API can only
be used by our own NHS App". #cite(<pca-how>, <wayfinder-spec>)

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
interface mechanism (@sec-contracts).

Under this approach the App reads a record from the PCA, in the same way it
reads appointments. The PCA holds a locator for the trust, or for the regional
shared care record that holds the trust's data, similar to how it holds a
locator for each booking system. Where the trust takes part in a shared care
record, the PCA reads the copy that record holds, when the request is made.
The route is in @fig-opt-c.
#figure(fig-opt-c, caption: [The route through a regional shared care record.]) <fig-opt-c>

No service is added. The broker is the PCA and the regional shared care
records. The data is assembled for the request and not kept, which is the rule
the PCA already follows: the Wayfinder specification records each flow as
stored, cached, or transient, and the PCA's patient-facing flows as
transient. #cite(<wayfinder-spec>)

The PCA reads from more than one system already: for an appointment it reads
from the e-Referral Service and the trust's booking system, and returns one
merged result. #cite(<pca-how>, <wayfinder-spec>) This approach assumes the
same merge for a record. The specification records merging for appointments
and slots, not for a clinical record.

The record from a trust would carry FHIR R4 with UK Core profiles, which
DAPB4020 mandates for exchange. #cite(<standards-ukcore>, <dapb4020>) The
trust confirms that the NHS number belongs to its record before it returns
anything. #cite(<nhsapp-tech-spec>)

Coverage depends on the region. A trust that takes part in a regional shared
care record has a copy of its data in that record, and the PCA reads it there.
A trust that does not take part returns the record
from its EPR, or waits for a shared care record to include it. A shared care
record serves clinicians today, so the trust's rules determine what the App
may show.

The two routes fail differently. Where the record comes from a shared care
record, the route fails when that record is down, and the note does not know
how current its copy is. Where the trust returns the record from its EPR, the
data comes from the source at the time of the request, and the route fails
when the trust is down. The direct route is in @fig-opt-c-direct.
#figure(fig-opt-c-direct, caption: [The direct route to a trust in no shared care record.]) <fig-opt-c-direct>

The SPR will be built on existing EPRs and shared care records, delivered
through contracts with multiple suppliers. #cite(<spr-factsheet>) This
approach adds no service that the SPR would replace, and the shared care
record that returns data today is one the SPR will join.

The approach needs no new national service, no store, and no interface at any
trust that takes part in a regional shared care record.

To implement this approach, five things must change:

- The PCA must hold a locator for the trust, or for the regional shared care
  record that holds its data, as it holds one for each booking system.
  #cite(<pca-how>, <wayfinder-spec>)
- Each regional shared care record must return a patient's record to the PCA,
  in FHIR R4 with UK Core. #cite(<nhsengland-sharedcare>, <standards-ukcore>,
  <dapb4020>)
- A trust in no shared care record must return the record from its EPR, or
  wait for a shared care record to include it.
  #cite(<epr-list-6b>, <nhsengland-sharedcare>)
- Each trust must set a patient-facing rule for what it returns, and confirm
  that the NHS number belongs to its record before it returns the record or
  feeds the copy. #cite(<nhsapp-tech-spec>)
- The App must show the record with the source organisation and the date on
  each item.

== Approach D: National copy <sec-approach-d>
A national copy of part of the GP record already runs. The SCR is uploaded
automatically from the GP clinical systems and holds the current medication,
allergies, and adverse reactions, plus additional information where the
patient has agreed to it. #cite(<scr-service>, <scr-viewing>) NHS England
Digital put the coverage at over 96% of people in England in June 2020.
#cite(<scr-viewing>) Clinicians read it through NCRS, trust portals, 111,
and out-of-hours services. #cite(<scr-service>)

The SCR shows what an automatic upload covers. Each GP system pushes the
fields it holds, and the rest of the GP record stays at the practice.
#cite(<scr-service>) No national copy holds the trust record. Regional
shared care records are copies for clinicians within a region, and they give
patients no direct access. #cite(<nhsengland-sharedcare>, <spr-factsheet>)

The SPR is the planned one. It will join patient data from existing source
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

Under this approach a national store joins data from EPRs and shared care
records, and the App reads the copy. A copy is in scope. A first copy is
thin: documents and a core set (demographics, encounters, conditions,
medications, allergies, and selected results). The SPR is the long-term
vehicle; the copy must have a migration path to it. The write and read
paths are in @fig-opt-d.
#figure(fig-opt-d, caption: [A national copy fed by trusts and read by the App.]) <fig-opt-d>

A copy gives availability, a consistent experience, aggregation,
and graphs. It also creates the problems the research note describes: a second
holder, a retention rule, controller status determined case by case, a
correction route, staleness, and a security concentration.
#cite(<nhsdigital-controllers>)

The design constraint is provenance, retention, and a migration path.
Every item carries the source organisation, the source record identifier,
the version, the date, and the last refresh. The source remains
authoritative. A correction goes to the source, and the copy refreshes. The
copy excludes imaging and holds only the structured fields and documents in
the core set.

The retention rule is new work. The source record has one already: a GP
record of a living patient is under continual retention and is kept for ten
years after death, and an adult record the schedule does not cover elsewhere
is kept for at least eight years. #cite(<records-retention>) The copy needs
a rule for each item, and a legal hold has to override it.

The feed is per trust or per EPR product: about 200 trusts drawing on 31 EPR
products, against one automatic upload from the two GP systems.
#cite(<epr-list-6b>, <scr-service>) The copy is available when the trust is down,
and it can be stale, so the App shows the last refresh with each item.

To implement this approach, five things must change:

- Each trust, or its EPR supplier, must feed the copy, and every item must
  carry provenance: source organisation, source record identifier, version,
  date, and last refresh. #cite(<epr-list-6b>)
- The copy operator must be named, with a controller or processor status, a
  lawful basis, and a DPIA that maps each flow. #cite(<nhsdigital-controllers>)
- Each item needs a retention rule; the source record has one in the Records
  Management Code of Practice. #cite(<records-retention>)
- A correction and a deletion must reach the source and the copy, and the
  copy operator owes the patient's rights as a separate holding.
  #cite(<ico-individual-rights>)
- The copy needs a migration path to the SPR, whose design and statutory
  basis are not settled. #cite(<spr-factsheet>, <commons-cbp11078>)

= Challenges <sec-challenges>
The approaches differ in the record they hold, the work they ask of a trust,
and the store they add. The table gives the differences.

#wtable(
  ([Challenge], [A. NRL], [B. MESH], [C. Broker], [D. National copy]),
  (
    ([Record type], [Documents only], [Documents only], [Documents and structured data], [Documents and structured data]),
    ([Coverage], [Trusts that publish], [Trusts that send and practices that file], [Trusts that join a shared care record], [Trusts that feed the copy]),
    ([Trust-side work], [Publish and redact, and expose an endpoint], [Send the document to the practice], [Return a record, match the patient, and set what may be shown], [A feed or adapter to the copy]),
    ([Integration count], [Reuses the NRL; one endpoint per trust], [Reuses MESH; one route per trust and practice], [Reuses the PCA; a locator per trust, or per shared care record], [One store for the App; a feed per trust]),
    ([The store], [None], [A filed copy in the GP record], [None added; the record's copy is used], [A national copy with retention, controller and staleness]),
    ([Identity linkage], [The NRL query by NHS number], [The practice's GP record identity], [PDS match and a trust-side check], [PDS match and a trust-side check]),
    ([Permissions], [The trust chooses what to publish], [The trust chooses what to send; the practice files it], [The trust's patient-facing rule], [A policy engine and a permission receipt]),
    ([Clinical safety], [The document is already produced], [The document is already produced], [Structured data can alarm or mislead], [Structured data can alarm or mislead]),
    ([Freshness], [At the source], [After the practice files], [The record's copy, or the source], [The copy can be stale; show the last refresh]),
    ([Funding], [The smallest cost], [Practice capacity], [Platform work at the shared care records], [New infrastructure and a run cost]),
  ),
  (12%, 20%, 22%, 22%, 24%),
  caption: [Challenges for the four approaches.],
)

Three challenges separate the approaches.

#strong[The record type.] Approaches A and B give the patient documents:
the discharge summary and the clinic letter the trust already produces.
Approaches C and D give documents and structured data, which needs a record
query at the source and, for D, a core set. The record type decides whether
the work is a document publication or a clinical data feed.

#strong[The store.] Approach A adds no store. Approach B relies on the GP
record: the practice files the document, and the App reads it. Approach C
adds no national store: the PCA passes the data through, as it does for
appointments and referrals.
Approach D adds a national copy, with a retention rule, a controller
analysis, a correction route, and a freshness measure. The copy is available
when a trust is down, and it can be stale. The source stays authoritative,
and a correction goes to the source.

#strong[The commercial model.] Approaches A and B are the smallest cost:
the trust publishes or sends documents it already produces. Approach C
extends services that already run: the App's route through the PCA, and the
shared care records that hold their region's data. Approach D adds new
infrastructure and a run cost. Without a funded baseline, the trusts with the
oldest EPRs are likely to be the last to join.

= Benefits <sec-benefits>
The benefits and costs differ by approach.

#wtable(
  ([Benefit], [A. NRL], [B. MESH], [C. Broker], [D. National copy]),
  (
    ([Documents], [Yes], [Yes], [Yes], [Yes]),
    ([Structured record], [No], [No], [Yes], [Yes]),
    ([Aggregation for one patient], [No], [No], [Yes, through the PCA merge], [Yes]),
    ([Search across trusts], [No], [No], [No], [Yes]),
    ([Freshness], [At the source], [After the practice files], [The record's copy, or the source], [The copy shows the last refresh]),
    ([Correction], [At the source], [At the source, through the practice], [To the source], [To the source; the copy refreshes]),
    ([Time to value], [The shortest], [Short where the practice already files], [A platform change, not a build], [New infrastructure]),
    ([Cost], [The lowest], [Practice capacity], [Platform work; no new service], [A store and a run cost]),
    ([Store risk], [None], [A filed copy in the GP record], [None added; the copy is the record's], [A second store]),
  ),
  (20%, 20%, 22%, 19%, 19%),
  caption: [Benefits and costs by approach.],
)

Approach A gives the patient the documents the trust already produces. It
does not give a structured record, a medication list, a graph, or search
across trusts. It is the smallest increment and it adds no store.

Approach B gives the same documents through the GP record. It reuses the
discharge route and depends on the practice filing the document. It adds a
filed copy in the GP record.

Approach C gives documents and structured data through the PCA, which the
App already reads from, and through the shared care records that already hold
their region's data. It repeats the broker pattern that GP Connect uses in front of
GP systems, and it adds no service.

Approach D gives the whole view from one national copy. It is the obvious
complete solution and it adds new infrastructure and a second store.

The research note records no outcome data for any of these. The benefits
are mechanisms. The App's size is the reason to care: in October 2026 it had
39.6 million registered users, 101.8 million login sessions and 8.0 million
repeat prescription orders. #cite(<nhsapp-stats-oct26>) A small per-patient
benefit is large across 39.6 million users. The equity benefit is the least
certain: the patients who most need a hospital record may be the least able
to use a smartphone App. The Article 15 route and assisted access are the
fallback for everyone the App does not reach. #cite(<uk-gdpr-art15>,
<ico-guide-subject-access>)

= Contractual obstacles <sec-contracts>
The instruments bind different actors. Most create a duty to answer a
request; none creates a duty to expose a record.

#wtable(
  ([Instrument], [What it does today], [What is missing], [Who must act], [Difficulty]),
  (
    ([UK GDPR Article 15 and the Data (Use and Access) Act 2025], [A right to a copy on request, with a reasonable and proportionate search], [It does not require continuous digital access or an API], [The trust; the Information Commissioner's Office (ICO) guidance], [Low right; high route]),
    ([Regulation 71ZA of the GP contracts], [Requires practices to give online access to prospective coded record information], [There is no trust equivalent], [The Department of Health and Social Care (DHSC); NHS England], [High]),
    ([NHS Standard Contract], [Data protection, information provision and service standards; Service Condition 11 covers the discharge summary], [No direct patient-access clause is identified in the research note's obligations table, and no clause requiring a trust to feed a national copy is identified], [NHS England; DHSC], [Medium]),
    ([GP IT Futures and Digital Care Services], [Requires foundation suppliers to provide an interface mechanism; IM1 and the GP Connect Patient Facing Services (PFS)], [No equivalent obligation for EPR suppliers], [NHS England; the framework], [Medium]),
    ([Section 250 of the Health and Social Care Act 2012], [Information standards carry legal force for the bodies and providers they name], [No patient-access API or copy standard is identified], [DHSC; the Data Alliance Partnership Board], [High]),
    ([The Data Security and Protection Toolkit (DSPT)], [Self-assessment and supplier contracts], [It does not create a patient-access duty], [NHS organisations], [Low]),
    ([Controller and processor arrangements], [The trust is usually the controller; the supplier is usually the processor; the copy operator and the App's status are determined case by case], [The trust-to-NHS England basis for the copy and the broker is not described], [The trust; NHS England; legal advice], [High]),
    ([Liability and indemnity], [The trust is responsible for the record; the supplier for the software], [Who answers for a wrong, missing or stale display in the App], [The trust; NHS England; the supplier], [High]),
    ([Records management and retention], [The source record has a retention schedule; the copy has none], [How long the copy keeps each item, how a patient revokes it and how a legal hold overrides deletion], [NHS England; the trust; the copy operator], [High]),
    ([Patient rights over the copy], [Article 15 and Article 16 are owed by the source controller], [How a request reaches the copy, and how a correction reaches the source and the copy], [The trust; NHS England; legal advice], [High]),
    ([Funding], [The App is run nationally; the trust pays for its EPR], [Who pays for the interface, the ingestion, the copy and the staff time], [NHS England; the Treasury; the trust], [High]),
    ([The devolved nations], [Wales, Scotland and Northern Ireland run their own records and apps], [A UK-wide route], [The devolved governments], [High]),
    ([The SPR and the Health Bill], [The SPR will join data from existing systems; the Bill would abolish NHS England], [The technical design and the final statutory basis], [DHSC; Parliament], [High]),
  ),
  (20%, 25%, 25%, 16%, 14%),
  caption: [Instruments for trust patient access, and their limits.],
)

The binding constraint is contractual: no instrument requires a trust to
expose its record to the patient through the App. Article 15 requires an
answer to a request; it does not require an interface. The research note's
obligations table records "No direct patient-access clause identified" for
the NHS Standard Contract. #cite(<nhs-standard-contract-general>,
<nhs-standard-contract-service>) The GP route works because regulation
71ZA creates the practice obligation and the GP IT framework creates the
supplier interface. #cite(<reg71za-legislation>, <nhsdigital-im1>)

The right to correct an error is Article 16, owed by the same controller.
#cite(<ico-individual-rights>) The App can route a correction request to
the holder; it cannot decide the correction, because the clinician or the
trust is the author. A correction goes to the source; the copy refreshes.
The copy must not become the place where corrections are decided.

A copy changes the legal analysis. The trust remains the controller of the
source. The copy operator is a controller or a processor depending on the
flow. The copy needs its own lawful basis, retention schedule, correction
route and deletion route. An Article 15 request to the trust does not
automatically reach the copy; the copy is a separate holding. A Data
Protection Impact Assessment (DPIA) must map each flow.

The NHS instruments in this table are England-only; UK GDPR is UK-wide.
Wales, Scotland and Northern Ireland have their own contracts, standards
and apps; the note assumes England only (@sec-scope).

= Open questions and issues <sec-questions>
Three questions remain.

+ #strong[Is a new mandate needed, and on which instrument?] No instrument
  requires a trust to expose its record. The note does not know whether the
  answer is a new Service Condition in the NHS Standard Contract, a section
  250 information standard, or a national EPR framework clause, nor which
  requirements such a mandate would carry. #cite(<hsca-s250>, <dapb4020>)
+ #strong[Who owns and operates the copy?] NHS England, a trust, a supplier
  or a joint arrangement. The answer decides the controller map, the DPIA
  and the liability if Approach D is chosen.
+ #strong[How does this fit existing plans such as the SPR?] The SPR will
  join patient data from existing systems, with patients viewing a core set
  in the App from 2028. #cite(<spr-factsheet>, <spr-nhsengland>) Approach C
  uses the shared care records the SPR will join; a copy must follow the
  SPR's design or wait for it. The note does not know whether either can
  align in time.

= Questions and answers <sec-qa>
These are the routes and standards a reader is likely to propose. Two were
considered and dropped: a portal link-out and an API at each trust. Each
answer says what it does and why it is not the route.

#wtable(
  ([Question], [Answer]),
  (
    ([Is openEHR relevant?], [openEHR is a clinical data model and repository. Some NHS organisations and vendors use it in London and Wales. FHIR is the exchange standard, UK Core FHIR R4 is mandated by DAPB4020, and openEHR is not a mandated national standard. #cite(<interopen-fhir-openehr>, <fhi-interop-pathways>, <standards-ukcore>, <dapb4020>)]),
    ([Why not an API on NCRS?], [NCRS stores chargeable status. Everything else it shows comes from another service. It is clinician-facing, has no patient route and holds no copy of the trust EPR. #cite(<ncrs-service>)]),
    ([Can we use PKB?], [PKB reports 8 million registered patients, one in six adults, 31 trust implementations, integration into the NHS App and NHS Wales App, GP data copied through IM1 and patient-entered data. Organisations pay for it. Coverage is trust by trust, and most registered patients do not log in. #cite(<pkb-1in6>, <pkb-gp>, <pkb-home>, <techregister-pkb>)]),
    ([Why not read the SCR?], [The SCR is a GP summary for direct care, held as a national copy. It has no patient route and holds no trust record. #cite(<scr-service>)]),
    ([Why not use the NRL alone?], [The NRL indexes document pointers by NHS number. It carries no structured record, and the research note describes its asker as a clinician. A patient-facing query needs a policy change as well as an App screen. #cite(<nrl-service>, <nhsapp-documents>)]),
    ([Why not use a portal link-out?], [A link-out is a weblink. It leaves the patient with a list of portals, each with its own design and access rules, and the App cannot aggregate, search or measure across them. The data never passes through the App. It is not a route to the trust record. #cite(<nhsapp-tech-spec>, <nhsapp-documents>)]),
    ([Why not use a shared care record?], [A shared care record joins providers within a region for clinicians. It is regional, its coverage is incomplete, and it has no national patient route. Approach C reads it through the PCA, not as the App's route, so the limit stays: a trust that joins no shared care record needs another route. #cite(<nhsengland-sharedcare>, <spr-factsheet>)]),
    ([Should the App hold the record?], [The App holds messages and session state. A clinical record in the App would make it a controller and a record holder, with retention, correction, and liability duties it does not have today. The copy is a separate store with its own controller analysis.]),
    ([Is the Federated Data Platform the answer?], [The FDP is an operational analytics platform. It does not hold the patient record and does not give the App a patient view. #cite(<fdp-award>, <fdp-explainer>, <kingsfund-spr>)]),
    ([Why not wait for the SPR?], [The SPR will join patient data from existing systems into one record, with patients viewing a core set in the App from 2028. #cite(<spr-factsheet>, <spr-nhsengland>) A trust that exposes its record today creates the source the SPR needs, and a copy with the SPR's provenance fields can migrate.]),
    ([Does Article 15 already give the patient this?], [Article 15 gives a right to a copy on request, with a reasonable and proportionate search. It does not require continuous digital access or an API, and it does not put the record in the App. #cite(<uk-gdpr-art15>, <ico-guide-subject-access>)]),
    ([Why not use GP Connect?], [GP Connect is the national mediation service in front of GP systems. It does not read a trust EPR, so it is not a route to the trust record. #cite(<nhsdigital-gpconnect>, <im1-standards>)]),
    ([Why not put an API at each trust?], [The App would need an integration with each trust. About 200 trusts across 31 EPR products make that too many. Approach C reuses the PCA, which the App already reads from, and the shared care records already in place (@sec-approach-c). #cite(<epr-list-6b>)]),
    ([Do we need a new standard?], [FHIR R4 with UK Core profiles is already mandated for the exchange, and the core set can be profiled on it. A new standard would add a conformance burden without adding a route. #cite(<standards-ukcore>, <dapb4020>, <standards-fhir>)]),
    ([Can patients upload their own documents?], [A patient-held record such as PKB already accepts patient-entered data and GP data through IM1. It is a separate holder, its coverage is voluntary, and it does not read the trust EPR. #cite(<pkb-1in6>, <pkb-gp>)]),
  ),
  (24%, 76%),
  caption: [Candidate routes and standards, and their limits.],
)

The routes stop at documents or at a region; the standards describe a
model or an exchange. None gives the App a national patient route to the
trust record. A broker leaves the App's one API in place and adds no store; a
copy adds one store behind it.

= Gaps in this note <sec-gaps-note>
This note is an architecture proposal. It has not been verified as a
programme design. It does not know the following, and says so rather than
guessing. The largest gaps are the ingestion capability and its
price, the legal basis and controller status of a copy, and the cost and
success evidence. Each needs discovery before a design choice.

#wtable(
  ([Gap], [Why it matters], [How to close it]),
  (
    ([Ingestion capability], [The coverage and the cost per trust depend on what each shared care record and EPR can return], [Ask the platforms, the suppliers, and the trusts; run a technical discovery]),
    ([EPR contract terms and interface pricing], [The commercial model and the mandate depend on them], [Read the contracts; ask the framework team]),
    ([NHS login account retention], [The App's identity copy and the deletion route depend on it], [Ask NHS login; read the privacy notice]),
    ([A trust-side identity linkage], [Fraud and coercion risk depend on it], [Design the linkage; test with patients and trusts]),
    ([Source data quality and NHS number coverage], [A trust that cannot verify the NHS number cannot feed the copy], [Measure the exception rate in discovery]),
    ([The legal basis and controller status of the copy], [The DPIA, the patient's rights and the liability depend on it], [Obtain legal advice; map each flow]),
    ([Copy retention and deletion], [The copy's retention, revocation, and legal hold decide the DPIA and patient trust], [Write the retention test; obtain legal advice]),
    ([Patient consent and revocation], [Patient control depends on a consent flow and a deletion route], [Design with patients; obtain legal advice]),
    ([The section 250 route and timeline], [A mandate by standard is the most durable route], [Ask DHSC and the Data Alliance Partnership Board]),
    ([Costs, benefits, and patient demand], [The business case and the priority depend on them], [A benefits case and a cost model]),
    ([The SPR migration design], [The copy schema and migration must align with it], [Follow the programme; join the design authority]),
    ([The Health Bill's final status], [The sponsoring body may change], [Track Parliament; plan for a transfer]),
    ([The App's documents mechanism], [It decides whether the NRL is already in use], [Ask the App team; read the technical specification]),
    ([The NRL's patient-facing policy], [A patient-facing query is a policy change], [Ask NHS England Digital; a DPIA]),
  ),
  (26%, 38%, 36%),
  caption: [What this note does not know.],
)

= Source map <sec-source-map>
#wtable(
  ([Topic], [Where in the research note], [Sources]),
  (
    ([The App's limits], [The NHS App; Hospital data; Limits of the App], [#cite(<nhsapp-tech-spec>, <nhsapp-documents>, <gp-records-app>)]),
    ([Routes and retention], [Stores, copies, indexes, transfers, portals, and transactions; Routine activities], [#cite(<nrl-service>, <pca-how>, <mesh-service>, <toc-discharge-standard>)]),
    ([Rights and contracts], [Patients' rights and supplier obligations], [#cite(<uk-gdpr-art15>, <reg71za-legislation>, <nhs-standard-contract-general>, <nhs-standard-contract-service>)]),
    ([Standards], [Patient data standards; Relevant specifications], [#cite(<standards-directory>, <standards-ukcore>, <dapb4020>, <standards-fhir>)]),
    ([The nations], [The devolved nations], [#cite(<nhs-wales-app>, <govscot-mycare>, <doh-ni-encompass>)]),
    ([National programmes], [National programmes and patient-held records], [#cite(<spr-factsheet>, <pkb-1in6>, <fdp-award>)]),
    ([Outages], [Outages and ransomware attacks], [#cite(<cw-advanced>, <nhsengland-synnovis>, <gponline-emis-outage>)]),
  ),
  (18%, 38%, 44%),
  caption: [Where the factual claims in this note come from.],
)

#heading(numbering: none)[References]
#bibliography("refs.yml", style: "ieee", title: none)
