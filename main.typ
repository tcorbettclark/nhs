// Research note on patient record data in the NHS.
// Formatting: theme.typ. Bibliography: refs.yml. Large tables: data/*.csv.

#import "theme.typ": *
#import "figs/fig-app.typ": fig as fig-app
#import "figs/fig-plumbing.typ": fig as fig-plumbing
#import "figs/fig-counts.typ": fig as fig-counts
#import "figs/fig-epr-kinds.typ": fig as fig-epr-kinds

// The build date is supplied by the Makefile (--input date=YYYY-MM-DD) and
// drives both the title page and the output filename.
#let build-date = sys.inputs.at("date", default: "2026-12-05")
#let stamp = datetime(
  year: int(build-date.slice(0, 4)),
  month: int(build-date.slice(5, 7)),
  day: int(build-date.slice(8, 10)),
)

#show: report.with(
  title: "Research on Patient Records in the NHS",
  author: "Dr Timothy Corbett-Clark",
  date: stamp.display("[day padding:none] [month repr:long] [year]"),
  repo: "https://github.com/tcorbettclark/nhs",
  about: [
    #block(above: 0pt, below: 0.9em, width: 100%)[
      #align(center)[
        #set text(font: sans, size: 14pt, weight: "bold")
        About
        #v(1em)
      ]
    ]

    This document synthesises information from public sources to try to address the following questions:

    + What are the major systems holding patient records today, and how many
      are there?
    + How does data move between them, and where are the copies kept?
    + Which systems take part in a routine activity, such as a repeat
      prescription, and in what order?
    + What is in the NHS App, and where does the data come from?
    + What rights do patients have, and what are the obligations of the suppliers?
    + What are the relevant standards?
    + What are the differences among the devolved nations?
    + What are the recent and current initiatives?

    Health and social care is devolved, as is the management of the systems, but access law is UK-wide.

    England is covered in the most detail.
  ],
  notice: [
    LLM agent edition:
    #link("https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/nhs.md")[https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/nhs.md]
  ],
  description: "Research note on how NHS patient records are held and moved. LLM agent edition (Markdown): https://raw.githubusercontent.com/tcorbettclark/nhs/main/out/nhs.md",
  keywords: ("NHS", "patient records", "health records", "interoperability", "NHS App"),
)

= Systems overview <sec-systems>
== NPfIT-era systems in use
The Public Accounts Committee records that the National Programme for IT
(NPfIT), launched in 2002, was "designed to reform the way that the NHS in
England uses information" through centrally
specified systems bought under a small number of large contracts.
#cite(<pac-npfit>) It was dismantled in 2011, with a forecast cost of £9.8 billion.
#cite(<pac-npfit>) The Guardian described it as "the biggest IT failure
ever seen". #cite(<guardian-npfit>) The programme's electronic patient
record (EPR) products are still in use. #cite(<epr-list-6b>) Lorenzo, an NPfIT-era product
described as "much-delayed" by the Guardian in 2008, remains in eight
trusts (@sec-epr-table). #cite(<guardian-lorenzo>, <epr-list-6b>)

== National platforms
#datatable("data/platforms.csv", (17%, 37%, 16%, 30%),
  caption: [National platforms that hold, index, or show patient data in
  England, Wales, and the Isle of Man. #cite(<nhs-spine>, <dhn-datacentres>, <fdp-award>)])

NHS England Digital states that the Spine "provides a hosting platform for
critical national services". #cite(<nhs-spine>) Those are the Electronic
Prescription Service (EPS), the Personal Demographics Service (PDS), GP
Connect, the National Care Records Service (NCRS), and the Summary Care
Record (SCR). Each is described in @sec-plumbing, with the direction its data travels and whether it
holds a copy.

== Shared care records
A shared care record joins the records that the organisations in one area hold
about a person and shows them together. NHS England calls it "a safe and
secure way of bringing all your separate records from different health and
care organisations together digitally in one place".
#cite(<nhse-shared-care-records>) Only authorised users reach it, "for direct
care purposes only". #cite(<nhse-shared-care-records>)

Responsibility for delivery sits with local Integrated Care Boards (ICB),
and each one is built "in response to the health and care needs of the local
area, existing systems and future planning". #cite(<nhsengland-sharedcare>) The
reach therefore varies: "some of their shared care records are available to
neighbouring ICBs, while others are only supported within their own ICB".
#cite(<nhsengland-sharedcare>) The platforms include Graphnet, Interweave,
Orion, InterSystems, Plexus, and Bettercare. #cite(<nrl-roadmap>)

NHS England lists what a shared care record may hold: address and contact
numbers, prescribed medications, allergies, test results, care plans,
outpatient appointments, inpatient stays, discharge letters, personal
preferences, and clinical contacts. #cite(<nhse-shared-care-records>) A summary
care record holds less. It is "created from GP medical records only"
#cite(<nhsengland-sharedcare>, <nhse-scr-long-read>)

#datatable("data/records-compared.csv", (20%, 26%, 26%, 28%),
  caption: [Source, breadth, and access of the summary care record and the
  shared care record.
  #cite(<scr-service>, <nhse-scr-long-read>, <nhse-shared-care-records>, <spr-factsheet>)])

The Department of Health and Social Care's fact sheet says that shared
care records "only work at a regional level and do not connect nationally, and
they do not give patients direct access to their own information".
#cite(<spr-factsheet>)

== Instances
NHS England reports that the Spine joins "over 44,000 healthcare IT
systems in 26,000 organisations" across England, Wales, and the Isle of
Man; the Spine Portal page gives the same two numbers for England alone.
#cite(<nhs-spine>, <spine-portal>) Nothing published defines what counts
as a "system" or lists the organisations.

NHS England Digital describes the Spine, taken in-house in 2016, as "the
infrastructure that connects more than 28,000 healthcare IT systems"
across 21,000 organisations, carrying 6 billion messages a year.
#cite(<ukauthority-spine-2016>) It passed 1 billion messages in a month
for the first time in October 2018. #cite(<ukauthority-spine-2018>) By
2023 NHS England Digital was reporting "handling more than 1.3 billion
electronic messages a month", with 26,000 organisations connected. NHS England Digital's Message Exchange for Social Care and Health (MESH)
page reports about 22,000 active mailboxes a month, each a queue that holds
files for one organisation until it collects them, and 30 to 60 million
messages a month. #cite(<mesh-service>) The system count has grown by 57%, from 28,000 systems in 2016 to over
44,000, and message volume more than doubled.
#cite(<spine-futures>, <ukauthority-spine-2016>, <nhs-spine>)

Those systems comprise roughly 6,215 practice-level instances, 209--214
trust-level EPR instances, and further hospice, dentistry, optometry, and
social care systems. The 209 trusts include the community, mental health,
and ambulance trusts counted below. Systems without a Spine connection,
including local departmental tools, spreadsheets, imaging archives, and
rota systems, are not counted in these figures.

England had 10,388 community pharmacies open at 31 March 2026. Each is a
Spine-connected organisation, since 97% of the 1.19 billion items
pharmacies dispensed arrived through the Electronic Prescription
Service. #cite(<nhsbsa-gphs>) This note estimates that practices (6,215),
pharmacies (about 10,400), and trusts (209--214) account for about 17,000 of
the 26,000 organisations. The trusts' 19 further categories add at
most 19 × 209, or 3,971, instances on top of the EPRs, so those three
groups reach about 21,000 of the 44,000 systems. The rest belongs to
hospice, dentistry, optometry, and social care organisations, for which no
equivalent published counts exist. #cite(<gponline-medicus>, <nhsbsa-gphs>,
<epr-list-6b>)

Individual organisations are similarly fragmented. Manchester
University NHS Foundation Trust had "over 1000 individual information
systems" across 10 hospitals before its HIVE EPR, and none of them "had
the full functionality of an integrated electronic patient record".
#cite(<burns-hive>)

Hospitals used "21 separate electronic systems to record patient health
care", according to Imperial College research, and those systems "cannot
'talk' to each other". #cite(<bbc-21-systems>)

Staff needed "up to 15 different systems" to do their job, covering
everything from ordering x-rays and reading lab results to A&E records
and rotas. #cite(<bbc-15-logins>)

== Primary care
#datatable("data/primary.csv", (15%, 31%, 15%, 39%),
  caption: [Clinical systems used by GP practices in England.
  #cite(<gponline-medicus>, <gponline-duopoly>, <tpp-uk-figures>,
  <gponline-optum-emis>, <dhn-vision-scotland>)])

The EMIS Web instances, branded Enlivio Health EMIS in the 6B register, and
SystmOne hold the longitudinal GP record. England has about 6,215 GP
practices. GPonline reports that "Around three in
five … currently use EMIS IT systems, while around two in five use TPP
(SystmOne)", so about 60% of practices use EMIS Web and about 40%
SystmOne. The two products cover about 99% of the market, up from 73%
in 2011 as competitors left. Vision, from INPS, was down to nine
practices by 2024, 0.1% of the total. INPS, a Cegedim subsidiary, went
into administration in December 2024, and OneAdvanced bought the Vision
business from it in 2025.
#cite(<gponline-medicus>, <bjgp-ehr-market>, <dhn-vision-scotland>)

A strategic adviser at the Department of Health and Social Care called
"the duopoly of SystmOne and EMIS … unfit for purpose … a barrier to
change".
#cite(<gponline-duopoly>, <bjgp-ehr-market>)

NHS England approved Medicus Health in June 2025, the first new entrant
in what it called "the first shake-up of the GP IT market in quarter of a
century". It then ran at four sites covering 42,000 patients.
#cite(<gponline-medicus>)

== Secondary care <sec-epr-table>
#datatable("data/epr.csv", (13%, 12%, 6%, 16%, 53%), aligns: (col, _) => if col == 2 { right } else { left },
  caption: [EPR products in use across about 200 English trusts (209 rows in
  the 6B table), by count, type, and
  vintage. #cite(<epr-list-6b>, <dhn-dedalus-orbis>, <guardian-lorenzo>, <hansard-nhs-ict>, <fhi-dedalus>, <dhn-gosh-epic>, <dhn-cambridge-epic>)])
#tablenote[Counts and type bands are derived from 6B's published table,
which lists 209 trusts --- its text gives "all 214" --- and includes two
trusts recorded with no EPR.]

The 6B table gives three counts. The first is about 207--214 EPR instances,
typically one per trust, drawn from 31 named systems: 24 commercial
products and seven bespoke in-house builds. The second is the largest
deployments, as counts of trusts. The third is the trusts by organisation
type. @fig-epr-kinds gives the products by kind and the trusts by type;
@fig-counts gives the nine largest deployments.

#figure(fig-epr-kinds, caption: [EPR products by kind and trusts by
  organisation type. #cite(<epr-list-6b>)]) <fig-epr-kinds>

#figure(fig-counts, caption: [EPR products by number of English trusts.
  #cite(<epr-list-6b>, <dhn-dedalus-orbis>)]) <fig-counts>

6B's Freedom of Information (FOI) and news-derived list covers "all 214
NHS Trusts in England and the Electronic Patient Record (EPR) they have
implemented (as of February 2026)". #cite(<epr-list-6b>)

The figures have limits. 6B calls the list "our best attempt at gathering
data from a mix of Freedom Of Information logs and news articles". It says
the list "might not be completely accurate". It lists one
EPR per trust, though "Sometimes a NHS Trust will be running multiple
EPRs". Where a trust has signed a new contract it records the incoming
system, so the list reflects intention as well as current use.

An FOI to NHS England found 189 of 208 trusts (91%) with an active EPR,
and Future Health Intelligence puts the acute figure at 94%.
#cite(<bbh-foi-epr>, <dhn-94pc>)

The total varies with the source. 6B's table has 209 rows and its own
text says "all 214" NHS trusts; an FOI to NHS England counted 208 trusts
with an active EPR. #cite(<epr-list-6b>, <bbh-foi-epr>)

== Community and mental health
TPP supplies SystmOne well beyond general practice. #cite(<tpp-uk-figures>)
TPP claims its systems assist "more than 300,000 users and 7,800 NHS
organisations" and that SystmOne "makes the 61 million electronic health
records stored on our database securely available across the NHS".

SystmOne held 20 million records in 2011 and about 36 million by 2015. #cite(<dhn-systmone-20m>, <dhn-hester>)

== Other categories of system <sec-categories>
The 6B register tracks 19 further categories of system for each
trust, from patient administration systems and diagnostic order
communications to electronic document management and e-rostering. One of
them is patient portals (@sec-phr). GP practices separately run document
management, digital triage and patient communication tools.
#cite(<techregister>, <techregister-expansion>)

The 6B register's first category, the EPR, holds 31 products used across
English trusts --- 24 commercial and seven bespoke in-house builds, listed
in @sec-epr-table. The other 19 categories are in the table below.

#termtable("data/categories.csv", (17%, 27%, 56%), what: true,
  caption: [Categories of system tracked per trust in the 6B register.
  #cite(<techregister>, <techregister-expansion>)])

The register as a whole tracks 416 technology products across 36,166
recorded implementations. #cite(<techregister>)


== Relevant specifications <sec-interfaces>
Most of these specifications are Fast Healthcare Interoperability
Resources (FHIR) APIs. #cite(<standards-fhir>) They are published in three
places: the API catalogue for interfaces, the Standards Directory for
mandated standards, and programme papers for architecture.
#cite(<nhsdigital-api-catalogue>, <standards-directory>)

#datatable("data/interfaces.csv", (34%, 44%, 22%), bold-first: false,
  caption: [Specifications behind the systems.
  #cite(<nhsdigital-api-catalogue>, <standards-directory>)])

The Technical Specification for NHS Wayfinder Services, v6.0, approved
on 19 June 2025, sets out the logical architecture, the data exchanged,
and the security of the Patient Care Aggregator, its reporting service and
the National Waiting List Service. It is marked OFFICIAL and partly redacted. It names its reviewers
by role (cyber security, information governance, legal), and it states,
flow by flow, whether data is stored in a database, held in a cache or
transient. The specification expects the Directions to allow caching, and
the transient flags for the Patient Care Aggregator flows rest on it. #cite(<wayfinder-spec>)

All of these specifications are national. One is mandatory: NHS England
states that "Providing access to patient records via GP Connect is
mandated for all GP practices in England". #cite(<nhsdigital-gpconnect>)
The rest are optional. NHS England Digital states that Send Document is
"no longer onboarding suppliers". The Patient Facing APIs are open to new
market entrants only, which is why they serve Medicus and not the 99% of
practices on EMIS Web or SystmOne. The REST prescription tracker is
deprecated in favour of a FHIR replacement.
#cite(<gpconnect-send-document>, <gpconnect-pfs>, <eps-tracker-api>)

= System breakdown by type <sec-plumbing>
A system is one of six classes:

- #emph[Store]: holds the record.
- #emph[Copy]: holds some of it nationally.
- #emph[Index]: knows where it is.
- #emph[Transfer mechanism]: moves the record between holders.
- #emph[Portal]: shows it to a person.
- #emph[Transaction]: keeps one kind of record for itself, such as a
  referral in the e-Referral Service (e-RS), or a call and its assessment in 111.

The following five aspects are described for each system:

- #emph[Stores]: what the system keeps.
- #emph[Accepts]: what it takes in, and from whom.
- #emph[Serves]: what it gives out, and to whom.
- #emph[Direction]: which way the data travels.
- #emph[Copy]: whether it holds a copy or a pointer.

The GP systems, the national copies, the indexes, and the portal are described
below; the transfer mechanisms in @sec-pipes; the App's message store in
@sec-app.

== Stores and copies
Two GP systems hold the GP record.
#datatable("data/stores.csv", (14%, 40%, 14%, 18%, 14%),
  caption: [Location and retention of GP records.
  #cite(<records-retention>, <gponline-medicus>, <tpp-uk-figures>)])

#strong[EMIS Web:]
- #emph[Stores]: the longitudinal GP record for about 60% of practices,
  covering consultations, coded entries, test results, documents, and
  appointments.
- #emph[Accepts]: entries from practice staff; transfers by GP2GP when a
  patient changes practice; letters and discharge summaries arriving over
  MESH; pathology results; repeat-prescription requests sent from the App.
- #emph[Serves]: the App through IM1, the SCR by upload, GP Connect, e-RS,
  and MESH.
- #emph[Direction]: both.
- #emph[Copy]: none beyond itself. It is the system of record, and
  everything else here derives from it or points at it. #cite(<gponline-medicus>, <nhsapp-tech-spec>)

#strong[SystmOne:]
- #emph[Stores]: the longitudinal GP record in one shared database rather
  than a server per practice. TPP puts it at "61 million electronic health
  records", "more than 300,000 users and 7,800 NHS organisations"; it covers
  about 40% of practices and the records of 24 trusts, in community and
  mental health care as well as general practice.
- #emph[Accepts]: entries from practice staff; transfers by GP2GP when a
  patient changes practice; letters and discharge summaries arriving over
  MESH; pathology results; repeat-prescription requests sent from the App.
- #emph[Serves]: the App through IM1, the SCR by upload, GP Connect, e-RS,
  and MESH.
- #emph[Direction]: both.
- #emph[Copy]: none beyond itself. It is the system of record. #cite(<gponline-medicus>, <epr-list-6b>, <nhsapp-tech-spec>)

NHS England sets retention in the Records Management Code of Practice.
#cite(<records-retention>) GP records of living patients are under
"continual retention", and kept for ten years after death. Adult health
records not covered by any other section of the schedule are kept for
least eight years. Children's records are kept until the patient's 25th
or 26th birthday.

Three national services hold copies of parts of it.
#datatable("data/copies.csv", (16%, 34%, 20%, 18%, 12%),
  caption: [National services that hold part of the GP record.
  #cite(<scr-service>, <eps-service>, <nhsapp-messaging-privacy>)])

#strong[SCR:]
- #emph[Stores]: a national copy of the parts of the GP record a clinician
  may need in a hurry (current medication, allergies, and adverse reactions,
  plus additional information where the patient has agreed). In June 2020
  NHS England Digital put the coverage at over 96% of people in England. A
  patient may decline additional information by returning a form to the
  practice.
- #emph[Accepts]: from GP clinical systems, by automatic upload.
- #emph[Serves]: clinicians in direct care, through NCRS, trust portals, 111,
  and out-of-hours services.
- #emph[Direction]: push in, pull out.
- #emph[Copy]: yes: a summary of GP data held nationally by NHS England,
  which decides its controller status case by case (@sec-controllers). #cite(<scr-service>, <scr-viewing>, <nhsengland-online-access>)

NHS England names two tiers of summary care record. The core SCR holds name,
address, date of birth, NHS number, current repeat medication, and allergies
and adverse reactions, with discontinued repeat medication from the last six
months and acute medication from the last twelve. The additional information
adds significant medical history, immunisations, care plans, anticipatory and
end-of-life care, reasonable adjustments, test results, and specialist care
such as maternity or mental health; some of it originates outside the practice
and reaches the SCR the same way as any other entry, by the practice recording
it. #cite(<nhse-scr-long-read>)

The dispense record appears with the transfer mechanisms in @sec-pipes.

== Indexes
#datatable("data/indexes.csv", (12%, 40%, 24%, 24%),
  caption: [Index pointers and exclusions.
  #cite(<pds-service>, <pca-how>, <wayfinder-spec>, <nrl-service>)])

#strong[PDS:]
- #emph[Stores]: demographics and nothing clinical: NHS number, name,
  address, date of birth, contact details, registered GP, and nominated
  pharmacy, across 80 million records, 60 million of them for people
  currently registered with a GP.
- #emph[Accepts]: registrations and amendments from practices and trusts,
  and trace requests over PDS MESH. A trace request arrives as a file, and
  PDS returns a reply.
- #emph[Serves]: more than 150 applications, including every system here and
  the App.
- #emph[Direction]: in by push, out by pull.
- #emph[Copy]: yes, of demographics only. It is the national index and a
  national identifier, with no user interface and no record of care. #cite(<pds-service>, <pds-mesh-api>)

#strong[PCA:]
- #emph[Stores]: record locators, which say which booking system knows which
  NHS number so that it can ask only the relevant ones. NHS England's
  specification records appointments, referrals, documents, and
  questionnaires as #emph[transient], so they pass through and are not kept.
- #emph[Accepts]: from the e-Referral Service, and from trust booking systems
  and patient portals.
- #emph[Serves]: the NHS App and nothing else. NHS England Digital restricts
  the API, at present, to its own service: "the patient-facing Patient Care
  Aggregator API can only be used by our own NHS App".
- #emph[Direction]: pull on request, push for locators and notifications.
- #emph[Copy]: no: an index of locators. #cite(<pca-how>, <wayfinder-spec>)

#strong[NRL:]
- #emph[Stores]: a pointer for each shared document --- what it is, who
  holds it and how to fetch it.
- #emph[Accepts]: pointers that provider organisations publish. The Booking
  and Referral Standard programme is looking at using the NRL to locate
  booking and referral records, in place of a copy of the document.
- #emph[Serves]: consumers that search by NHS number, so that a clinician can
  ask what exists without the content moving.
- #emph[Direction]: push in from the provider, pull for the consumer.
- #emph[Copy]: none: a pointer. #cite(<nrl-service>)

== Transfer mechanisms <sec-pipes>
#datatable("data/pipes.csv", (14%, 30%, 18%, 22%, 16%),
  caption: [Transfer mechanisms, their contents and retention.
  #cite(<im1-standards>, <mesh-service>, <gpconnect-pfs>, <eps-service>)])

#strong[IM1:]
- #emph[Stores]: nothing. It is the supplier's own interface into the system
  that does.
- #emph[Accepts]: requests from a consumer application that has paired with
  that supplier and been assured --- the Pairing Integration Pack is
  supplier-specific, and each practice consents to the link for its patients.
- #emph[Serves]: patient-facing applications through its Patient API, and
  practice-side products through Transaction and Bulk; EMIS adds a Partner
  API.
- #emph[Direction]: pull, with write paths in the Patient and Transaction
  suites --- booking, repeat requests, filing a document.
- #emph[Copy]: none. The Patient API "cannot be used by the consuming system
  to view, retain, cache, analyse, process, or store any of the data
  displayed to the user". #cite(<im1-standards>, <im1-mechanisms>)

#strong[GP Connect:]
- #emph[Stores]: nothing.
- #emph[Accepts]: requests from approved consumers.
- #emph[Serves]: clinicians, through Access Record, and patients, through the
  Patient Facing APIs used by the App.
- #emph[Direction]: pull, except for Send Document, which pushes a PDF the
  other way into the practice.
- #emph[Copy]: none. The response is assembled from the practice's own system
  at the time of the call. It is the national counterpart to IM1: a set of
  APIs and a mediation service in front of the same practice system, so that
  a consumer integrates once rather than once per supplier. #cite(<nhsdigital-gpconnect>, <gpconnect-how>, <gpconnect-pfs>, <gpconnect-send-document>)

#strong[MESH:]
- #emph[Stores]: message files in per-organisation mailboxes until the
  recipient collects them
  (up to 50GB per file through the API and Client, a non-delivery report to
  the sender if nothing collects them within five days, and delivery status
  the sender can track).
- #emph[Accepts]: any file from any connected organisation, about 22,000
  active mailboxes in a month, moving 30 to 60 million messages a month.
- #emph[Serves]: any connected organisation, sending or receiving a file.
- #emph[Direction]: push, store, and forward.
- #emph[Copy]: none. It carries the discharge summary to the practice, the
  pathology result back to the GP, and the PDS trace. #cite(<mesh-service>, <pds-mesh-api>, <gp2gp-hl7v3>)

GP records move with the patient. NHS England Digital records that GP2GP,
"part of the Spine secure messaging platform", "allows healthcare workers
to transfer patients' electronic health records securely and quickly
between their old and new practices". #cite(<gp2gp>) The GP
contract "requires practices to use the GP2GP facility for the transfer
of patient records between practices". #cite(<nhsengland-gp2gp-contract>)
GP2GP is not used where both practices use SystmOne. #cite(<gp2gp>)

No national service to transfer hospital records between trusts could be
found. A trust's record stays in its own EPR, one per trust
(@sec-epr-table), and a second trust treating the same patient builds its
own. Exchange between trusts is limited to the discharge summary. The NHS
Standard Contract requires the trust to send the discharge summary to the
GP (@sec-pipes). #cite(<toc-discharge-standard>)

The Transfer of Care standard for acute inpatient discharge governs "the
creation and issue of ... discharge documents from acute trusts to GP
Practice systems". Conformance with it "is a requirement of the NHS
Standard Contract, Service Condition 11" for every acute trust and
independent provider of ordinary and day-case admissions. #cite(<toc-discharge-standard>)

#strong[EPS:]
- #emph[Stores]: the prescription and its outcome: items, prescriber,
  nominated dispenser, dispensing status, and the barcode a patient without
  a nominated pharmacy shows to collect. NHS England states that it "is not
  a clinical prescribing system", only "responsible for managing the
  workflow of prescriptions from prescribers to dispensers".
- #emph[Accepts]: from prescribers in general practice and, increasingly, in
  hospitals and community services.
- #emph[Serves]: pharmacy systems, the NHSBSA for payment, and the App for
  status and the barcode. #cite(<nhsapp-prescriptions>)
- #emph[Direction]: push out to the dispenser, pull for status.
- #emph[Copy]: the dispense record, which the NHSBSA uses to pay pharmacies;
  over 95% of prescriptions in England are electronic. #cite(<eps-service>, <nhsbsa-gphs>)

== Portals <sec-portals>
#strong[NCRS:]
- #emph[Stores]: the chargeable status of a patient, and nothing else;
  everything else it shows comes from another service.
- #emph[Accepts]: birth notifications, which it registers on PDS, and
  chargeable-status updates from overseas visitor managers.
- #emph[Serves]: clinicians in direct care. NHS England Digital says it gives
  a clinician "a quick, secure and free to use way ... to access national
  patient information" in a single view.
- #emph[Direction]: pull.
- #emph[Copy]: none: a portal. #cite(<ncrs-service>)

// The map gets a page of its own, landscape, because every activity below
// refers back to it and a reader cannot trace a route on a drawing set to
// text width. The heading goes with the plate, or the page before it ends
// with a heading and nothing under it.
#page(flipped: true, margin: (x: 1.6cm, y: 1.3cm))[
  = Routine activities <sec-activities>
  #figure(block(width: 92%)[#fig-plumbing], caption: [System interactions
    #cite(<nhs-spine>, <scr-service>, <eps-service>, <pds-service>,
    <pca-how>, <nrl-service>, <mesh-service>, <ncrs-service>,
    <nhsapp-tech-spec>)]) <fig-plumbing>
]

Each subsection below walks through a different routine activity, using the same ids as shown in the map at @fig-plumbing.

== Registering at a practice
A patient joins a practice so that one practice holds the record of their
care. The practice creates that record in its own system, so that it can
treat them from it.

NHS England states that a patient needs no identity document, no proof of
address, and no NHS number to register. An NHS number "can make it easier
to find your medical records". #cite(<nhsuk-register-gp>)

#{
  let rows = (
  ("1", "Patient", "Practice", [join], [Name, date of birth, and address, with no identity document required], [], [#cite(<nhsuk-register-gp>)]),
  ("2", "Practice", "I1", [trace], [A trace request, sent as a file; the reply carries the NHS number or reports no match], [PDS MESH], [#cite(<pds-mesh-api>)]),
  ("3", "S1", "I1", [registration], [The registered GP, recorded against the NHS number], [PDS], [#cite(<pds-service>)]),
  ("4", "S1", "C1", [summary], [Current medication, allergies, and adverse reactions, uploaded automatically], [SCR], [#cite(<scr-service>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

PDS records the registered practice, and the SCR holds a copy of part of
the record. The practice also decides what the patient sees in the App
(@sec-app).

== Changing an address or a name
A patient changes their address or name at the practice so that the
services that read PDS send to the right one. The practice amends the
demographics in its own system, and PDS carries the change out. No
clinical data moves.

#{
  let rows = (
  ("1", "Practice", "S1", [the change], [The new address or name, entered in the practice's system], [], [#cite(<pds-service>)]),
  ("2", "S1", "I1", [amendment], [An amendment to demographics], [PDS], [#cite(<pds-service>)]),
  ("3", "I1", "P2", [new address], [The new address], [PDS], [#emph[inferred]]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

#tablenote[Step 3 is inferred: PDS serves the App, and PDS is the only
  source of demographics on the map. #cite(<pds-service>, <nhsapp-tech-spec>)]

PDS holds the new demographics, and the SCR copy is unchanged, because the
SCR holds medication and not an address.

== Changing the nominated pharmacy
A patient chooses a pharmacy in order to have every prescription sent
there. The practice's record holds that choice, so that EPS can route each
prescription to it.

#{
  let rows = (
  ("1", "Patient", "P2", [choice], [The pharmacy chosen], [], [#cite(<nhsapp-prescriptions>)]),
  ("2", "P2", "S1", [nomination], [The nomination, written into the record through the write path], [IM1], [#emph[inferred]]),
  ("3", "S1", "C2", [the nominee], [The nominated dispenser on the next prescription], [EPS], [#cite(<eps-service>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

#tablenote[Step 2 is inferred: IM1's Patient API carries the App's booking
  and repeat requests into the practice's system, which holds the nomination. #cite(<im1-standards>, <eps-service>)]

EPS puts the nomination on each prescription, and keeps it there until the
patient changes it.

== A repeat prescription
A patient asks for a repeat item in order to have a prescriber issue it
without an appointment. A prescriber issues it so that the dispenser can
supply it, and EPS carries the prescription there and the outcome back.

#{
  let rows = (
  ("1", "Patient", "P2", [request], [The request for an item], [], [#cite(<nhsapp-prescriptions>)]),
  ("2", "P2", "T2", [request], [The request, with the NHS login credentials], [IM1 Patient API], [#cite(<im1-standards>)]),
  ("3", "T2", "S1", [written in], [The request, written into the record], [IM1 Transaction API], [#cite(<im1-standards>)]),
  ("4", "S1", "C2", [prescription], [The prescription, once a prescriber has issued it], [EPS], [#cite(<eps-service>)]),
  ("5", "C2", "X1", [prescription], [The prescription, to the nominated dispenser], [EPS], [#cite(<eps-service>)]),
  ("6", "X1", "C2", [dispensed], [The dispense record], [EPS], [#cite(<eps-service>)]),
  ("7", "C2", "P2", [status], [Status and the barcode a patient shows at collection], [EPS], [#cite(<nhsapp-prescriptions>)]),
  ("8", "C2", "NHSBSA", [dispense record], [The dispense record, which payment to the pharmacy depends on], [], [#cite(<nhsbsa-gphs>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

EPS holds the prescription and its outcome. The NHSBSA pays the pharmacy
from the dispense record, and over 95% of prescriptions in England are
electronic. #cite(<eps-service>)

== An appointment lookup and booking
A patient asks the App for their appointments and referrals, so that
booking one does not need a telephone call. The App asks the Patient Care
Aggregator, which asks the locator for the booking system for this patient.

#{
  let rows = (
  ("1", "P2", "I2", [appointments], [A request for this patient's appointments and referrals], [], [#cite(<pca-how>)]),
  ("2", "I2", "X2", [referrals?], [A request about referrals for this NHS number], [Wayfinder], [#cite(<wayfinder-spec>)]),
  ("3", "I2", "S2", [slots?], [A request about slots], [Wayfinder], [#cite(<pca-how>, <wayfinder-spec>)]),
  ("4", "X2", "I2", [referrals], [The referrals], [], [#cite(<pca-how>)]),
  ("5", "S2", "I2", [slots], [The slots], [], [#cite(<pca-how>)]),
  ("6", "I2", "P2", [merged], [The merged answer], [], [#cite(<pca-how>)]),
  ("7", "P2", "S2", [booking], [The booking, where the patient books one], [Wayfinder], [#emph[inferred]]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

#tablenote[Step 7 is inferred: the aggregator answers the lookup, and the
  booking is the write the App makes where the trust offers one.
  #cite(<wayfinder-spec>, <im1-standards>)]

NHS England's specification records appointments, referrals, documents, and
questionnaires as transient, so the index keeps none of them.
#cite(<wayfinder-spec>) The trust's booking system holds the appointment.

== A referral to a specialist
A practice refers a patient to a specialist so that the specialist can
see them. The referral goes to e-RS, and the specialist answers through it
so that the practice knows the outcome.

#{
  let rows = (
  ("1", "S1", "X2", [referral], [The referral], [e-RS], [#cite(<nhsapp-appointments>)]),
  ("2", "X2", "S2", [referral], [The referral, with the patient's details], [], [#emph[inferred]]),
  ("3", "S2", "X2", [outcome], [The outcome of the appointment], [], [#emph[inferred]]),
  ("4", "X2", "S1", [outcome], [The outcome, in the practice's view of the referral], [], [#emph[inferred]]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

#tablenote[Steps 2 to 4 are inferred: no source describes the whole path.
  They follow from what e-RS keeps (@sec-plumbing), what the App shows of
  referrals, and the statement that a trust's record stays in its own EPR.
  #cite(<nhsapp-appointments>, <epr-list-6b>, <pca-how>)]

e-RS holds the referral. The consultation stays in the specialist's
record, and only the outcome comes back.

== A discharge
A trust sends the practice a summary of a patient's admission so that the
practice knows what changed in their care. The record of the admission stays where it
was made. The NHS Standard Contract requires an acute trust to send the
summary.
#cite(<toc-discharge-standard>)

#{
  let rows = (
  ("1", "S2", "T1", [discharge summary], [The discharge summary], [Transfer of Care standard], [#cite(<toc-discharge-standard>, <mesh-service>)]),
  ("2", "T1", "S1", [discharge summary], [The discharge summary, collected by the practice], [MESH], [#cite(<mesh-service>)]),
  ("3", "S2", "I3", [pointer], [A pointer to the discharge document, where the trust publishes one], [NRL], [#cite(<nrl-service>)]),
  ("4", "I3", "P3", [pointer], [The pointer, to a reader searching by NHS number], [NRL], [#cite(<nrl-service>, <nhsapp-documents>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

The practice now holds the summary, and the trust still holds the
admission. A patient sees the summary in the App only if the practice has
switched access on and the entry was added afterwards.
#cite(<gp-records-app>)

== Moving practice
A patient registers with a new practice so that the new practice holds
the whole record when it treats them. GP2GP moves the record over the
Spine.

#{
  let rows = (
  ("1", "Patient", "Practice", [registration], [The registration at the new practice], [], [#cite(<nhsuk-register-gp>)]),
  ("2", "S1", "T1", [the record], [The whole record, as GP2GP messages], [GP2GP, HL7 V3 on the Spine], [#cite(<gp2gp>, <gp2gp-hl7v3>)]),
  ("3", "T1", "S1", [the record], [The record, filed into the new system], [GP2GP], [#cite(<nhsengland-gp2gp-contract>)]),
  ("4", "S1", "I1", [registered practice], [The change of registered practice], [PDS], [#cite(<pds-service>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

The new practice's system holds the record, and the old practice stops
holding it. The GP contract requires practices to use GP2GP. Where
both practices run SystmOne, the record does not move at all, because the
two share one database. #cite(<gp2gp>, <nhsengland-gp2gp-contract>)

== Unscheduled care
A patient calls 111 or attends an out-of-hours service so that a clinician
can treat them while the practice is closed. The clinician reads a national
summary or queries the practice's system directly.

#{
  let rows = (
  ("1", "X3", "C1", [summary], [A request for the summary: medication, allergies, adverse reactions], [SCR], [#cite(<scr-service>)]),
  ("2", "X3", "T2", [query], [A query against the practice's system], [GP Connect], [#emph[inferred]]),
  ("3", "T2", "S1", [query], [The query], [GP Connect], [#cite(<gpconnect-how>)]),
  ("4", "S1", "T2", [entries], [The entries the practice holds], [GP Connect], [#cite(<gpconnect-how>)]),
  ("5", "T2", "X3", [entries], [The entries, back to the clinician], [GP Connect], [#cite(<gpconnect-how>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

#tablenote[Steps 2 to 4 are inferred: the SCR serves 111 and out-of-hours
  services, and GP Connect's Access Record is the route to the record. #cite(<scr-service>, <gpconnect-how>)]

Neither route writes to the practice's record. 111 holds the call and its
assessment.

== Reading the GP record <sec-read-record>
A patient opens the record in the App to read it without asking the
practice for a copy. The practice decides what appears, and the App reads
it from the practice's system through IM1 and keeps nothing.

#{
  let rows = (
  ("1", "Patient", "P2", [sign in], [An identity, proved through NHS login], [NHS login], [#cite(<nhs-login>)]),
  ("2", "P2", "T2", [request], [The request for the record, with the NHS login credentials], [IM1 Patient API], [#cite(<im1-standards>)]),
  ("3", "T2", "S1", [query], [The query against the practice's record], [IM1], [#cite(<im1-mechanisms>)]),
  ("4", "S1", "T2", [entries], [The entries added since the practice switched access on], [IM1], [#cite(<gp-records-app>)]),
  ("5", "T2", "P2", [record on screen], [The record on screen], [IM1], [#cite(<im1-mechanisms>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

The practice's system holds the record, and chooses what appears and how
far back. IM1's licence condition forbids the consuming system to
retain what it displays. #cite(<im1-standards>, <gp-records-app>)

== Reading a test result <sec-test-result>
A laboratory reports a test result to the practice's system, which holds it.
At a later time, with no connection to the report, the patient signs in to
the App and reads the result there. NHS England states that patients can see
"some GP and hospital ordered test results" in the App, and only entries
added since the practice switched access on.
#cite(<mesh-service>, <gp-records-app>)

#{
  let rows = (
  ("1", "S2", "S1", [result], [The result, sent when the trust's laboratory reports it], [MESH], [#cite(<mesh-service>)]),
  ("2", "Patient", "P2", [sign in], [A request to see the record, at a later time], [NHS login], [#cite(<nhs-login>)]),
  ("3", "P2", "T2", [request], [The request for the record, with the NHS login credentials], [IM1 Patient API], [#cite(<im1-standards>)]),
  ("4", "T2", "S1", [query], [The query against the practice's record], [IM1], [#cite(<im1-mechanisms>)]),
  ("5", "S1", "T2", [entry], [The result, as an entry in the practice's record], [IM1], [#cite(<gp-records-app>)]),
  ("6", "T2", "P2", [on screen], [The result on screen], [IM1], [#cite(<im1-mechanisms>)]),
  ("7", "P2", "Patient", [explanation], [An explanation of what the result means], [], [#cite(<nhsapp-release-notes>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

#tablenote[Steps 1 and 2 are separate events. The practice holds the result
  whether or not the patient signs in.]

The result is a finding the practice now holds, so the App shows it through
the practice's record. The trust's EPR is never read (@sec-app-limits).

== Finding a document
A clinician searches by NHS number for a letter held somewhere else, in
order to find it without knowing which organisation holds it. The holder
publishes a pointer so that the search finds the document, and returns the
content when asked.

#{
  let rows = (
  ("1", "Clinician", "I3", [search], [A search by NHS number], [NRL], [#cite(<nrl-service>)]),
  ("2", "I3", "P3", [pointer], [The pointer: what the document is, who holds it, how to fetch it], [NRL], [#cite(<nrl-service>)]),
  ("3", "P3", "S2", [request], [A request for the document], [], [#cite(<nhsapp-documents>)]),
  ("4", "S2", "P3", [document], [The document], [FHIR document reference], [#cite(<nrl-service>, <standards-fhir>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

The index holds pointers and no content. The App shows the documents a
trust publishes and opens the trust's portal for the rest.
#cite(<nhsapp-documents>)

== Charging an overseas visitor
An overseas visitor manager records that a patient is chargeable, so that
the trust can bill for their care. The manager looks the patient up in the
national view and records the status there.

#{
  let rows = (
  ("1", "Overseas visitor manager", "P1", [look up], [A search for the patient, by NHS number], [NCRS], [#cite(<ncrs-service>)]),
  ("2", "I1", "P1", [demographics], [The patient's name, address, and NHS number], [PDS], [#cite(<ncrs-service>, <pds-service>)]),
  ("3", "P1", "Overseas visitor manager", [the view], [The demographics, with any status already recorded], [NCRS], [#cite(<ncrs-service>)]),
  ("4", "Overseas visitor manager", "P1", [status], [The chargeable status, recorded in the portal], [NCRS], [#cite(<ncrs-service>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

NCRS holds the chargeable status and nothing else of its own; the
demographics it shows come from PDS. #cite(<ncrs-service>, <pds-service>)

== Asking for a copy
A patient asks each holder for a copy of the record, to see what each one
holds. The right is owed by each controller separately.

#{
  let rows = (
  ("1", "Patient", "S1", [request], [A subject access request to the practice], [UK GDPR Article 15], [#cite(<uk-gdpr-art15>)]),
  ("2", "Patient", "S2", [request], [A second request, to the trust], [UK GDPR Article 15], [#cite(<uk-gdpr-art15>)]),
  ("3", "S1", "Patient", [search and copy], [A "reasonable and proportionate search" of what the practice holds], [Data (Use and Access) Act 2025, s.78], [#cite(<duaa-s78>, <ico-guide-subject-access>)]),
  ("4", "S2", "Patient", [search and copy], [A "reasonable and proportionate search" of what the trust holds], [Data (Use and Access) Act 2025, s.78], [#cite(<duaa-s78>, <ico-guide-subject-access>)]),
  )
  activity-ladder(rows)
  activity-table(rows)
}

The patient asks twice and receives two copies, which can differ in what
they include. The App cannot be used for either of these type of request.
#cite(<nhsdigital-controllers>)


= The NHS App <sec-app>
The NHS App holds no clinical record of its own. It shows data held by
other systems: it reads a GP system directly, and it reads national
services hosted on the Spine. It keeps the messages sent to it. Patients
see a subset of their record. #cite(<nhsapp-tech-spec>,
<nhsapp-messaging-privacy>)

No route from a trust's EPR to the App appears on @fig-plumbing. A patient sees
a trust's document only where the trust publishes it, or through an entry
the practice has filed. The limits are set out in @sec-app-limits.

The practice and the trust decide what a patient sees. NHS England
reports that all 134 acute and specialist acute trusts in England were connected to the App for referrals and appointments in its
April 2026 newsletter. In all, 149 trusts were live with some feature, 14
of them mental health trusts. Trusts choose whether to provide letters and
questionnaires in the App. The NHS website states that some healthcare
providers do not share hospital documents and questionnaires in the App.
#cite(<nhsapp-ra-newsletter-apr26>, <nhsapp-documents>)

== NHS login
The App authenticates through #strong[NHS login], which NHS England
Digital describes as "a simple, secure and re-usable way to access
multiple digital health and care services" for "patients and the public".
#cite(<nhs-login>)
16.7 million people logged in to the App in England during September 2026,
24% more than in the same month a year before, and 39.3 million were
registered. #cite(<nhsapp-stats-oct26>) Patients who cannot use it --- no smartphone, no email address, or failing
online identity proofing --- fall back on the rights in @sec-rights.

== Proxy access
GP practices can grant #strong[family and carer access], also known as
proxy access. The NHS website states that a parent, family member or carer "may be able
to add someone to your NHS App" to order prescriptions, book appointments,
or view all or part of the GP health record, but that "You and the other
person need to be registered at the same GP surgery to do this."
#cite(<nhsuk-proxy-access>, <nhsuk-carer-access>) Like the rest of digital
access, proxy access is arranged by each practice.

== The GP record
#datatable("data/nhsapp.csv", (25%, 75%),
  caption: [Sections of the GP record visible in the NHS App. #cite(<gp-records-app>)])

Access covers entries added since the practice switched the feature on,
not the historic record. NHS England Digital states that this applies to
"future (prospective) record entries and not historic data". Practices
choose what patients can see and how far back they can see it.
#cite(<gp-records-app>) A patient who wants more requests the detailed
coded record, which the practice also controls, down to the date range and
the level of detail. #cite(<nhsapp-tech-spec>)

The record comes from the practice's clinical system, EMIS Web or
SystmOne (@sec-systems). The App reads it through #strong[IM1], the
supplier's own interface into that system (@sec-pipes). There is no
single national endpoint: each supplier publishes its own, a consumer
pairs with each separately, and each practice authorises the pairing
locally, which is why access is arranged practice by practice. The GP Connect Patient Facing APIs
serve practices on Medicus instead. #cite(<nhsapp-tech-spec>, <gpconnect-pfs>, <im1-standards>,
<nhse-medicus>)

== Hospital data
#datatable("data/hospital.csv", (20%, 38%, 19%, 23%),
  caption: [Hospital and specialist data available in the App, and its origin. #cite(<nhsapp-documents>, <nhsapp-appointments>,
  <pca-how>, <icb-westnorthlondon>, <glos-portal>)])

Appointments and referrals come from the e-Referral Service (e-RS) and
the Patient Care Aggregator (@sec-plumbing). Waiting-list positions and
estimated waits come from a national store built from trusts' statutory
returns, so those are a copy rather than a query. Letters and
questionnaires arrive as a flag: the App shows the ones the trust
publishes and links to the trust's portal for the rest. The trust's record
itself never appears in the App.
#cite(<pca-how>, <wayfinder-spec>, <nhsapp-documents>)

== Integrations <sec-app-sources>
#datatable("data/appsources.csv", (17%, 27%, 13%, 11%, 32%),
  caption: [Use cases in the NHS App, with the pattern each one follows and
  whether it reads or writes. #cite(<nhsapp-tech-spec>, <nhsapp-documents>,
  <pca-how>, <nhsapp-messaging-privacy>)])

NHS England's specification lists three integration patterns for the
App's twenty integrations. @fig-patterns sets them out, splitting the API pattern by which organisation holds the interface.

- #strong[National API.] The App calls the NHS API platform, which calls
  the producer, with the NHS login ID token, and formats the
  answer for the screen.
- #strong[Supplier interface.] The GP record, its documents and test
  results, and the repeat request go through IM1 to the practice's system.
- #strong[Aggregator.] The Patient Care Aggregator asks the e-Referral
  Service and the trust's booking system, merges the answers and keeps none
  of them.
- #strong[Embedded web application.] The App frames another
  organisation's site and signs the patient in once through NHS login. The
  data never passes through the App.
- #strong[Link out.] The App opens a browser window.
- #strong[Push.] A sending organisation pushes a message, and the App
  holds it for as long as the NHS login exists. #cite(<nhsapp-messaging-privacy>)

Health information, service search,
111, online consultation, vaccination booking, the national data
opt-out, Be Part of Research, the proxy-application pilot, and the
Digital Health Check are external web pages, embedded or opened in
a browser. Only the first three patterns put NHS data on a screen the
App controls. Embedded web application and link out hand the patient to
another organisation's page, and push stores a message rather than a
record.

The SCR and NCRS are clinician-facing and have no patient route, so a
medication list in the App came from the practice's system rather than
from the national summary. #cite(<scr-service>, <ncrs-service>) The Federated Data Platform appears only as a
destination. NHS England states that the App sends anonymised analytics to it.
#cite(<nhsapp-tech-spec>)

#figure(fig-app, caption: [Patterns of exchange between the NHS App and
  the organisations behind it.]) <fig-patterns>

== App architecture <sec-app-built>
NHS England runs the App as one of the National Digital Channels.
#cite(<nhsapp-tech-spec>) The Department of Health and Social Care
announced the App in July 2018. NHS Digital and NHS England developed it,
and Kainos worked on design and delivery, through the beta and after
launch. #cite(<dhhs-nhsapp-2018>, <kainos-nhsapp>)

The iOS and Android apps are native shells around a web application. The
web layer holds the business logic, and the native shell supplies
biometrics, notifications, file storage, the calendar, and the camera
used at registration. The same web layer serves a browser, so the App
runs on a desktop, with some features mobile only.
#cite(<nhsapp-tech-spec>)

The service runs on Microsoft Azure in two UK regions, mostly on Azure
Kubernetes Service, with serverless components for the rest. Traffic
arrives through Akamai and a Kona web application firewall, and Azure
Traffic Manager. The platform adds and removes capacity as load changes.
#cite(<nhsapp-tech-spec>)

The App hands authentication to NHS login over OAuth.
#cite(<nhsapp-tech-spec>)
Registration checks a passport or driving licence and a liveness test
through iProov. NHS login proofs accounts to p0, p5, or p9. p5 proves identity
from answers to questions; p9 proves it by matching the person to the
photo on their document. The App accepts
p5 and p9. GP systems lift an account to p9 after the IM1 linkage check.
#cite(<nhsapp-tech-spec>)

NHS England counts three integration patterns: API, responsive web, and
link out. #cite(<nhsapp-tech-spec>) Many APIs are reached through the NHS
API management platform, which handles
authentication with NHS login. Third-party services send messages through
the NHS App API, which is how NHS Notify reaches the App. #cite(<nhsapp-tech-spec>, <nhsapp-api>)

== Limitations <sec-app-limits>
#strong[The trust's record.] The App does not read it. A hospital's
contribution arrives as a copy: a document or a questionnaire the trust
publishes, which the App lists, or an entry the practice has added to its
own record, such as a test result (@sec-test-result).
#cite(<nhsapp-documents>, <pca-how>)

#strong[The historic GP record.] The App shows entries added after the
practice switched access on. It shows nothing from before that date unless the
patient asks for the detailed coded record; the practice then sets what it
contains.
#cite(<gp-records-app>, <nhsapp-tech-spec>)

#strong[Mental health records.] A mental health trust joins the App the
same way an acute trust does. Of the 149 trusts live with some feature in
April 2026, 14 were mental health trusts.
#cite(<nhsapp-ra-newsletter-apr26>)

#strong[Prescription tracking.] 3,376 pharmacy sites were live with the
national tracking service in October 2026, 32% of the total. The rest had
no tracking. #cite(<nhsapp-stats-oct26>)

#strong[Vaccination booking.] The App stopped taking COVID-19 and flu
vaccination bookings in September 2026 and restored flu booking on
7 December 2026. The release note of 24 September 2026 records the removal
without giving a reason. #cite(<nhsapp-release-notes>)

== Release history <sec-app-history>
The App was in private beta by September 2018 and in the Apple and
Google stores in December 2018. #cite(<kainos-nhsapp>) NHS England began
the public rollout on 23 January 2019; it was expected then that most
practices would be live between April and June and all of them by 1 July 2019. #cite(<nhse-app-rollout>)

By December 2023, its fifth anniversary, 33.6 million people had
registered, and there were 25.8 million monthly logins in November 2023.
#cite(<nhse-app-five-years>)

NHS England's release notes list 113 releases between 10 January 2023,
version 2.26, and 7 December 2026, version 4.88. In 2026 there were 37,
one every nine days. Most fix bugs, change wording, or widen
accessibility; features arrive between them. #cite(<nhsapp-release-notes>)

In October 2026 the App had 39.6 million registered users, 101.8 million
login sessions, and 8.0 million repeat prescription orders.
#cite(<nhsapp-stats-oct26>)

= Patients' rights and supplier obligations <sec-rights>
Access is a copy on request. Each organisation owes it separately.
Exemptions apply, and the right is not continuous digital access.
#cite(<sar-patients>, <ico-health-info>)

#strong[Legal right.] NHS England states: "You have a legal right to ask
for a copy of the personal information a health or care organisation holds
on you." #cite(<sar-patients>)

#strong[Legal basis.] The right derives from the UK General Data
Protection Regulation (UK GDPR), Article 15, and the Data Protection Act
2018. #cite(<sar-nhsengland>, <ico-health-info>)

#strong[Practical terms.] Access is in most cases free, must be answered
within one month of receipt, and can be extended by up to two further
months where necessary, if the request is complex or the controller
receives several requests of the same kind from the person. #cite(<ico-guide-subject-access>) Since
5 February 2026 the one-month period has paused while a controller
awaits clarification of the request. #cite(<duaa-s76>)

#strong[Exemptions.] The Information Commissioner's Office (ICO)
recognises an exemption where disclosure "would likely cause serious
harm to the physical or mental health of any person". This is the
serious harm test. A health professional may apply it. Anyone
else may rely on it only with an opinion from the appropriate health
professional, obtained within the last six months. There are further
rules on third-party information such as family members, on
information processed by a court,
and on information given in the expectation that it would not be
disclosed. #cite(<ico-health-info>)

#strong[The Data (Use and Access) Act 2025.] The Act inserted Article
15(1A) into the UK GDPR, which bounds the duty: the controller must make a
"reasonable and proportionate search" of the information it holds.
#cite(<uk-gdpr-art15>) It added a legal professional privilege exemption
to the law enforcement provisions of the Data Protection Act 2018
(section 45A); the UK GDPR right of access already excluded privileged
material under paragraph 19 of Schedule 2 to that Act. #cite(<duaa-s78>,
<duaa-s79>, <dpa-sch2-p19>)

#strong[Other rights.] Access is Article 15 of UK GDPR. The remaining
individual rights --- rectification of inaccurate data (Article 16),
erasure (Article 17), restriction (Article 18), portability (Article 20),
and objection (Article 21) --- are owed by the same controllers.
#cite(<ico-individual-rights>) A patient corrects an error by identifying
which system holds it and asking that organisation, not "the NHS". The
rights regime matches the fragmented storage described in @sec-systems.

== Automatic online access
GP practices must give patients online access to new record information,
subject to the exceptions in the regulation, under #strong[regulation 71ZA] of the National Health Service (General
Medical Services Contracts) Regulations 2015. Statutory Instrument
2020/226 inserted it on 1 April 2020 and Statutory Instrument 2023/449
substituted it on 15 May 2023. #cite(<reg71za-legislation>, <si-2020-226>,
<si-2023-449>, <nhsengland-online-access>)

Automatic access covers prospective entries. A patient asks the practice
for the historic coded record, and uses a subject access request for what
the practice will not show. #cite(<reg71za-legislation>,
<nhsengland-online-access>)

The practice decides which parts of the record to show; @sec-app sets
out what the App displays. #cite(<gp-records-app>)

The House of Commons Library describes the position as legal rights plus
"plans to improve data sharing in the NHS in England", and says the
government intends to create a single patient record. #cite(<commons-sn07103>)

== Controllers and processors <sec-controllers>
Patients' rights are owed by the data controller, the organisation
that decides why and how the record is used. Suppliers are typically
processors, and the obligations that reach them do so
indirectly, through NHS contracts, framework terms, and mandated
information standards. #cite(<nhsdigital-controllers>, <uhnm-dpa>)

NHS England Digital publishes guidance on identifying controllers and
processors because the distinction decides which party owes the right of
access. A supplier processing data on a trust's instructions is a
processor. #cite(<nhsdigital-controllers>)

One trust's standard supplier contract states that "The Trust acts as the
Data Controller", with the supplier as processor. A patient's Article
15 request therefore goes to the practice or trust. In the typical
processor arrangement the supplier owes the patient no freestanding duty
and is not the one to answer the request, though controller status is
decided case by case, and a supplier processing data for its own
purposes would itself be a controller for that processing.
#cite(<uhnm-dpa>, <nhsdigital-controllers>)

== Supplier obligations <sec-obligations>
#datatable("data/obligations.csv", (21%, 14%, 37%, 28%),
  caption: [Mechanisms that bind technology suppliers, directly or indirectly.
  #cite(<reg71za-legislation>, <nhsengland-online-access>, <nhsdigital-im1>,
  <nhsdigital-gpconnect>, <nhs-standard-contract-general>,
  <nhs-standard-contract-service>, <nhsdigital-dspt>, <hsca-s250>, <pkb-gp>)])

Patient-facing access is a product feature. Each trust decides whether
to offer it. #cite(<icb-westnorthlondon>, <glos-portal>)


= Patient data standards <sec-standards>
NHS England publishes standards in a national directory. #cite(<standards-directory>)
Some carry legal force as information standards published under section 250
of the Health and Social Care Act 2012; the Data Security and Protection
Toolkit (DSPT) binds through the NHS Standard Contract instead.
#cite(<hsca-s250>, <dapb4020>) The binding core for records is
SNOMED CT (Systematized Nomenclature of Medicine Clinical Terms) for
clinical coding, UK Core FHIR R4 for exchange, PDS and the NHS Number for
identity, dm+d for medicines, and the DSPT for security. #cite(<snomed-ct>, <dm-d>)
@sec-interfaces covers how those standards travel between systems.

NHS England publishes the #strong[NHS Standards Directory], which lists
standards that "help data work together for users in health and adult
social care within England". Its roughly 90 topics run from access to
records and continuity of care through coding, demographics, messaging,
and referrals to security, vaccination, and women's health.
#cite(<standards-directory>)

#datatable("data/standards.csv", (22%, 36%, 42%),
  caption: [Main standards relating to patient records.
  #cite(<standards-fhir>, <standards-ukcore>, <dapb4020>, <hl7-fhir-overview>, <nhs-service-standard>, <nhsdigital-info-standards>, <nhsdigital-standards-collections>, <nhsdigital-api-catalogue>, <interopen-fhir-openehr>, <snomed-ct>, <dm-d>, <opcs4-icd10>, <prsb-standards>)])

Three authors from INTEROPen, the openEHR Foundation, and the Ripple
Foundation wrote in March 2019: "Poor interoperability between health and
social care applications remains a critical barrier to the effective
digitisation of health and social care. Whilst HL7 FHIR is rapidly
becoming established as the preferred data exchange standard in the UK, a
number of NHS organisations and vendors are deploying applications built
on the openEHR standard." A 2023 review in
Future Healthcare Journal records openEHR deployments in London and Wales
alongside FHIR. #cite(<interopen-fhir-openehr>, <fhi-interop-pathways>)

= The devolved nations <sec-nations>
The systems and counts in @sec-systems describe England. The other three
nations and the Isle of Man hold their records differently: each keeps
them in a few hundred practices and a few dozen trusts or health boards.

#datatable("data/nations.csv", (11%, 10%, 11%, 23%, 23%, 22%),
  caption: [Patient-record arrangements in the four nations of the United
  Kingdom, December 2026. The Isle of Man is described at the end of the
  section. The
  populations are Office for National Statistics mid-2025 estimates;
  practice counts from each nation's own
  source; @sec-systems gives 6,215 practices and the trust EPR instances, and
  the section 250 row of the obligations table comes from the Act.
  #cite(<ons-population>, <phs-gp-lists>, <bma-wales-practices>, <nisra-fps-ni>,
  <hsca-s250>)])

== Scotland
Scotland had 887 GP practices in April 2025, and is consolidating them
onto a single clinical system. The 2019 GP IT framework, £65m across three suppliers,
collapsed to one. Microtest and EMIS pulled out, and INPS, whose Vision Digital Health
described as "the main GP software for Scotland", entered administration
and was bought by OneAdvanced.
#cite(<phs-gp-lists>, <bbc-scotland-vision3>, <dhn-vision-scotland>)
Practices have been migrating to Vision 3 since August 2025; four health
boards had fully moved and about 67% of practices were on it by December
2026. Pamela Doran, practice manager at Kenmure Medical Practice in
Bishopbriggs, said: "We are using a product that is not fit for purpose and
we have real safety concerns around this." One health board's FOI response
showed Vision "may silently replace the original dosage instruction with
its default" on a copied methotrexate prescription. The British Medical Association (BMA) says it is "extremely concerned by
the level of disruption experienced by some practices". The health
secretary said the system was performing safely for hundreds of practices
in Scotland and that reported incidents were falling.
#cite(<bbc-scotland-vision3>)

The national programmes the Cabinet Secretary described to Parliament are
platform- and data-level --- the National Digital Platform, a National
Clinical Data Store, an Integrated Social Care and Health Record,
regional clinical portals --- plus national summaries. The Cabinet Secretary wrote to the Health, Social Care and Sport Committee
on 17 January 2024 that community pharmacists "can now access the Emergency
Care Summary (ECS) and Key Information Summary (KIS)", Scotland's analogues of the SCR.
#cite(<sg-epr-letter>)

MyCare.scot, which Digital Healthcare Scotland calls its "Digital Front
Door", launched for a dermatology cohort in NHS Lanarkshire in December 2025, went nationwide
in April 2026 and reached the app stores in June 2026. The first version
shows medications, allergies, and vaccination history, and appointment
booking is reported to be years away. #cite(<govscot-mycare>,
<digihealthcare-mycare>, <nursingtimes-mycare>)

== Wales
Wales had 368 GP practices at the end of 2025, and since June 2026 every
one of them uses EMIS Web, after 193 practices were migrated from Vision in what DHCW called
"the move to a single clinical system across Welsh primary care", with
more than 1.75 million patient records moved. #cite(<bma-wales-sos>, <bma-wales-practices>,
<dhcw-emis-wales>) Digital Health and Care Wales (DHCW) runs the
national services above them. DHCW states that the Welsh Clinical Portal "gives NHS health professionals
in Wales access to patients' digital health records in one place".
#cite(<dhcw-wcp>) The Welsh Nursing Care Record has
standardised nursing documentation since 2021.
#cite(<dhcw-annualreport>)

Wales also uses the Spine, which "supports the IT infrastructure for
health and social care in England, Wales and Isle of Man". #cite(<nhs-spine>)
On 29 September 2026 DHCW reported that community pharmacies in Wales are
now able to receive Electronic Prescription Service prescriptions. Full GP
implementation was targeted for November 2026, and DHCW has published no
confirmation that the target was met.
#cite(<dhcw-eps-pharmacy>, <dhcw-annualreport>) Patients use the NHS Wales
App, which DHCW reports has more than three-quarters of a million
registered users. NHS Wales states that it authenticates through NHS login, which "is
provided by NHS England and is not currently available in Welsh", and it
shows the practice's summary care record, medicines, and allergies, with fuller record access where the practice enables it. Patients Know Best (PKB),
the patient-held record of @sec-phr, is integrated into the NHS Wales
App as well as England's. #cite(<dhcw-annualreport>, <nhs-wales-app>,
<nhs-wales-app-help>, <pkb-1in6>)

== Northern Ireland
Northern Ireland replaced its trusts' records rather than connecting
them. The encompass programme, built with Epic, completed region-wide go-live
in May 2025; the Department of Health says it "allows for a single digital
care record for every citizen in Northern Ireland who receives health and
social care". Implemented first in the South Eastern
Trust, it now runs hospital and community care. #cite(<doh-ni-encompass>) Primary care is not part of it:
the Department of Health states that "Primary Care is not currently using
encompass", so the 305 GP practices keep their own systems while hospital and community care run
on one. #cite(<doh-ni-encompass>, <nisra-fps-ni>)

The patient side is My Care, the portal the Department of Health says
allows almost 300,000 people --- around 15% of the adult population --- to
"view medication, appointments and some test results online". #cite(<doh-ni-encompass>)

== Isle of Man
The Isle of Man sits inside the Spine's geography: NHS England Digital's
directions record the island's access to the NHS App and NHS login, and its
GPs run a patient IT system supplied through the Isle of Man Government.
#cite(<govim-emis>, <iom-nhsapp>)

= Current initiatives <sec-initiatives>
Several initiatives address the gap in @sec-rights, where access is owed
by each controller separately. Two are national programmes and one is a
patient-held record (@sec-phr). Each sits above the existing records
rather than replacing them.

== Single Patient Record
The SPR will join patient data from existing source systems into one
record, available to clinicians and to patients. #cite(<spr-factsheet>,
<kingsfund-spr>) NHS England states: "From 2028, we expect people to
start viewing their SPR data through the NHS App." #cite(<spr-nhsengland>)

The Health Bill, introduced in May 2026, would supply the statutory
framework. It establishes the purpose of the SPR, to bring patient
information from existing sources together and make it available to
patients and to their providers. It allows the Secretary of State to
specify in regulations who can and must share data with the record, who
can see it, and how the system is enforced. #cite(<spr-factsheet>) As of
December 2026 the bill has finished its Commons stages and is in Lords
committee. #cite(<commons-cbp11078>, <lords-committee-stage>) The same
bill abolishes NHS England and transfers its functions to the Department
of Health and Social Care and to integrated care boards.
#cite(<lords-bill-brief>, <commons-cbp11078>)

The Bill's fact sheet states that the approach to the SPR will be
"interoperable by design, so NHS systems work seamlessly together".
#cite(<spr-factsheet>)

The SPR is to be built on existing EPRs and shared care records rather
than replacing them, delivered through contracts with multiple suppliers
and no single supplier dominating. It will be rolled out first along the
maternity and frailty pathways. #cite(<spr-factsheet>)

The Department of Health and Social Care gives three dates:

- By March 2027, clinicians are to have improved access to records for at least
  80% of patients, by connecting existing shared care records.
- From 2028, the ambition is that patients view a #emph[core set] of their data in the NHS App.
- By 2030, the goal is that the whole population of England has access to the full range of data. #cite(<spr-factsheet>)

== Federated Data Platform
The Federated Data Platform (FDP) is separate from the SPR. It is an
operational analytics platform, awarded in November 2023 to a consortium
led by Palantir. The award notice gives the value as £182,242,760, says it
is not a committed amount, and forecasts up to £330m. The platform
connects operational information across the NHS and does not hold the
patient record. #cite(<fdp-award>, <fdp-explainer>, <kingsfund-spr>)

NHS England published the contract in January 2024, 586 pages long.
Digital Health News reported that it "blocks out significant parts of the
content, including most of the information under the heading 'protection
of personal data'"; it was republished with fewer redactions in March
2024. #cite(<dhn-fdp-contract>, <dhn-fdp-republication>)

In November 2026 the government announced it would not exercise the
February 2027 break clause, so the contract runs until March 2029 with a
fresh procurement planned from the second half of 2027. At that point 170
trusts were viewing data through the platform and 142 were live. #cite(<hansard-fdp-2026>) The chair of the Commons
Science, Innovation and Technology Committee called the decision "deeply
disappointing" and said it reinforced concerns about "vendor lock-in".
#cite(<cw-fdp-2029>)

== Patient-held records <sec-phr>
The SPR and the FDP aggregate data held by other systems. A third
category puts the patient at the centre of the aggregation. Patients Know
Best (PKB), a social enterprise "established ... in 2008" by Dr Mohammad
Al-Ubaydli, describes itself as "the world's largest Personal Health
Record (PHR) solution". PKB reports 8 million registered patients, one in
six adults across England and Wales, and "over 33 million test results
every month". In the 6B register's patient-portal category
(@sec-categories), PKB is the second most-used of 29 products, with 31
trust implementations.
#cite(<pkb-1in6>, <techregister-pkb>)

PKB describes itself as aggregating "data from public and private sector
organisations, medical devices and wearables, alongside patient entered
data, all in a single patient record", and as having "the unique ability to
securely share their data with any individual or organisation anywhere in
the world". #cite(<pkb-1in6>) Since May 2025
anyone aged 16 or over in England can copy their GP data in --- PKB reports
that "over 5 million patients have requested" it --- via the IM1 Patient
Facing Services API,
integrated with both EMIS and SystmOne. A PKB record can therefore
combine the GP view with the letters and results of every trust that has
bought in.
#cite(<pkb-1in6>, <pkb-gp>, <pkb-wiki>)

It is free to patients. PKB states: "It is paid for by organisations
such as your hospital, health board or local practice". The record is
integrated "into the NHS App in England from 2020 and more recently the
NHS Wales App". #cite(<pkb-home>, <pkb-1in6>) Most registered patients do not log in. One in three registered patients logged in at least once a month in July
2026, up from a baseline of one in four. PKB also reports that it has "launched
as the single digital patient record for all 20 million citizens of
Lagos State, Nigeria". #cite(<pkb-1in6>)

The difference from the SPR is custody. The SPR will show patients a
view of data that others hold; PKB makes the patient the point of
aggregation and sharing, and has done since before either national
programme existed. It cannot reach the records of organisations that
have not bought in. Coverage remains trust by trust and practice by
practice.

= Outages and ransomware attacks <sec-outages>
Three incidents took a hosted service offline:

- In August 2022, ransomware at Advanced --- whose products include the
  CareNotes EPR in @sec-epr-table --- took hosted NHS software offline,
  including 111, and data was stolen. #cite(<cw-advanced>)
- In June 2024, ransomware at Synnovis, a pathology provider co-owned
  by Guy's and St Thomas' and King's College Hospital trusts, disrupted
  blood testing across south-east London and postponed thousands of
  appointments and procedures across the affected trusts.
  #cite(<nhsengland-synnovis>)
- On 4 November 2024, an EMIS outage left practices on a system used at
  "more than half of practices across the country" unable to see records
  or book appointments; one GP described "a recurrent issue, with the
  EMIS system going down four or five times in 2024".
  #cite(<gponline-emis-outage>)

= Summary <sec-summary>
England keeps a patient's records in several places. About 6,215 GP
practices hold the longitudinal record on EMIS Web or SystmOne.
#cite(<gponline-medicus>) Each of about 200 trusts holds its own EPR, and
two of the 209 rows record none. #cite(<epr-list-6b>) The Spine services hold a summary of GP data in the
SCR, which in June 2020 NHS England Digital put at over 96% of people in
England, and indexes of demographics and of document locations.
#cite(<scr-viewing>, <pds-service>, <nrl-service>) The dispense record holds what was dispensed.
#cite(<eps-service>) Controller status is decided for each holder
separately, so a patient requests, views, and corrects each copy
separately. #cite(<nhsdigital-controllers>)

The NHS App shows GP entries added since the practice switched on access,
and the appointments, referrals, letters, and questionnaires that a
trust publishes. It keeps the messages sent to it and shows no part of
a trust's EPR. #cite(<gp-records-app>, <nhsapp-documents>,
<nhsapp-messaging-privacy>)

Wales moved every practice to EMIS Web in June 2026. #cite(<dhcw-emis-wales>)
Scotland is moving its practices to Vision 3, with about 67% on it by
December 2026. #cite(<bbc-scotland-vision3>) Northern Ireland runs
hospital and community care on one record, encompass, for a population of
1.9 million; its GP practices keep their own systems.
#cite(<doh-ni-encompass>, <ons-population>) England kept two GP system suppliers and approved a third,
Medicus Health, in June 2025. #cite(<gponline-duopoly>, <nhse-medicus>)

The Single Patient Record will join data from existing systems, with
patients viewing a core set in the App from 2028 and the full range by 2030. #cite(<spr-factsheet>) Until then, Patients Know Best (PKB), with 8 million registered patients, aggregates records for the organisations that have bought in. #cite(<pkb-1in6>)

= Glossary <sec-glossary>
All terms in alphabetical order. The appendix groups them by type.
#block(above: 6pt, below: 8pt)[
  #set text(size: 8.5pt)
  Type codes: Or organisation, Pr programme, Se service, Sy system,
  In interface, St standard, Te terminology, La law.
]
#gloss-table(
  gloss-rows,
  cols: ("term", "expansion", "type", "what", "pedigree", "scope", "cite"),
  widths: (15%, 14%, 6%, 22%, 16%, 22%, 5%),
)

#let gloss-groups = (
  ("Organisations", "Organisation",
    [Bodies that own, operate, or regulate a system, a service, or a standard.]),
  ("Programmes", "Programme",
    [Work with a start and a finish, run by an organisation.]),
  ("Services", "Service",
    [National functions shared by many organisations and run by a public body; the function outlasts the software that provides it.]),
  ("Systems", "System",
    [Software an organisation buys or builds to hold or show records on its behalf.]),
  ("Interfaces", "Interface",
    [Specifications for how one system asks another for something.]),
  ("Standards", "Standard",
    [Instruments published by a body with authority over a record's content, encoding, or security.]),
  ("Terminology", "Terminology",
    [Controlled vocabularies for coding clinical content.]),
  ("Law", "Law",
    [Statutes and regulations that create duties over records.]),
)

= Appendix <sec-appendix>
The glossary lists every term alphabetically. This part of the appendix
lists the same terms by type, so a reader can see all the items of one kind
without knowing which term to look up.

#for (title, kind, note) in gloss-groups [
  #heading(level: 2, outlined: false)[#title]
  #par(note)
  #gloss-table(
    gloss-rows.filter(r => r.type == kind),
    widths: (15%, 19%, 26%, 18%, 17%, 5%),
  )
]

#heading(numbering: none)[References]
#bibliography("refs.yml", style: "ieee", title: none)
