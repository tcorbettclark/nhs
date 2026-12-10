// Working note: extending the NHS App to the trust record.
// Builds on main.typ and cites its sources; does not change main.typ,
// refs.yml, theme.typ or data/. Build with:
//   typst compile app-extension.typ app-extension.pdf --input date=YYYY-MM-DD

#import "theme.typ": *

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
  title: "Extending the NHS App",
  author: "TCC",
  date: stamp.display("[day padding:none] [month repr:long] [year]"),
  about: [
    #block(above: 0pt, below: 0.9em, width: 100%)[
      #align(center)[
        #set text(font: sans, size: 14pt, weight: "bold")
        About
      ]
    ]
    This note addresses the following questions:

    + Which data a patient supplies, and which system holds it.
    + Whether the trust's record is the missing category, and what else is
      missing.
    + Which routes from a trust exist today.
    + How to extend them, and what a simplified target architecture looks
      like.
    + What the challenges, benefits and contractual obstacles are.
    + What to do first, and what has to be decided.
    + What a 90-day pilot would do, and how it would measure value.
    + What existing pilots, PKB, openEHR and NCRS mean for the pilot.
  ],
)

= Scope and method <sec-scope>
The research note describes how patient records are held and moved in
England, with sources. This note takes that description as given and asks
what it would take to extend the NHS App to the trust's record. It does not
change the research note, its bibliography or its data files. A factual
claim about the current estate carries the research note's citation. A
design choice is marked as a proposal. A question the research note does
not answer is marked unknown.

The brief for this revision is fixed: a patient view; all trust types over
time; start with the easiest; the patient controls access; a national copy
is acceptable; a pilot that shows value quickly. The note keeps those
choices and treats the other options as fallbacks or components.

#wtable(
  ([Mark], [Meaning], [Example]),
  (
    ([Established], [The research note states it, with a citation.], [The App does not read a trust's electronic patient record (EPR).]),
    ([Inferred], [This note reasons from established facts; no source states it directly.], [A trust that cannot verify the NHS number cannot feed the copy.]),
    ([Proposal], [A design choice, not a fact.], [An ingestion broker in front of trust EPRs.]),
    ([Unknown], [The research note does not answer it; evidence is needed.], [What an EPR supplier charges for a patient-access interface.]),
  ),
  (12%, 43%, 45%),
  caption: [How claims are marked in this note.],
)

The note uses the research note's vocabulary. A #emph[store] holds the
record, a #emph[copy] holds some of it nationally, an #emph[index] knows
where it is, a #emph[transfer] moves it between holders, and a #emph[portal]
shows it to a person. A #emph[transaction] keeps one kind of record for
itself. The App is a portal: it holds no clinical record of its own.
#cite(<nhsapp-tech-spec>, <nhsapp-messaging-privacy>)

A trust here means an NHS trust or NHS foundation trust. The research note
counts 209 rows in the 6B table, with two trusts recording no EPR, and
about 207--214 EPR instances drawn from 31 products.
#cite(<epr-list-6b>) The trust's record is the record that trust creates
while it treats the patient. It is distinct from the GP record, from the
national copies on the Spine, and from a document the trust publishes.

= Answers in brief
#wtable(
  ([Question], [Short answer]),
  (
    ([What data comes from the patient?], [The patient supplies declarations and choices: identity and demographics, the pharmacy nomination, access and proxy choices, questionnaire answers, the organ-donation decision and any patient-entered data in a personal health record (PHR). These rest in the practice system, the Personal Demographics Service (PDS), NHS login, NHS Blood and Transplant and the PHR. The clinical record is about the patient, not from the patient.]),
    ([Is the trust's record the obvious gap?], [Yes for the trust's clinical record. No for hospital data as a whole: the App already shows hospital appointments, referrals, waiting-list positions, letters and questionnaires. The historic GP record, mental health, community care, imaging and social care are also missing or partial.]),
    ([Which routes exist today?], [A pointer (the National Record Locator, NRL), an aggregator (the Patient Care Aggregator, PCA, and the e-Referral Service, e-RS), a push (the Transfer of Care discharge standard over the Message Exchange for Social Care and Health, MESH), a portal (link-out or embedded) and a copy (the national waiting-list store). None reads a trust's EPR.]),
    ([What should be built?], [A thin national patient record copy for the pilot, fed by three to five trusts through a Trust Connect (working name) ingestion API. Documents first, then a core set; the App reads the copy. The NRL and trust portals are fallbacks for trusts not in the copy. The copy must migrate to the Single Patient Record (SPR).]),
    ([What does patient-controlled mean?], [The patient opts in to the copy, grants and revokes access, sees the audit and controls proxy access. The trust still withholds content it must withhold under the exemptions; the patient cannot override that. A correction goes to the source, and the copy refreshes.]),
    ([What is the binding obstacle?], [No instrument requires a trust to expose its record to the patient through the App. Article 15 requires an answer to a request. The NHS Standard Contract has no direct patient-access clause. The GP route has regulation 71ZA and the GP IT framework; the trust route has neither. A copy removes the trust-record locator for ingested trusts; it adds a controller, retention and correction problem.]),
  ),
  (23%, 77%),
  caption: [Short answers to the questions on the title page.],
)

The pilot is a 12-week thin copy of discharge summaries and clinic letters
from three trusts on one EPR product. It measures document availability,
patient use and safety before adding structured data. @sec-phases gives the
detail.

= What the patient supplies <sec-patient>
The App is mostly a reader. The patient supplies a small set of data
directly, and the clinical record is about the patient rather than from
them. The distinction matters for architecture: a system that holds
patient-supplied data has a different source of truth from one that holds
clinical observations.

Three terms keep the distinction clear:

- #strong[Patient-supplied.] The patient types, chooses or proves it.
- #strong[Patient-subject.] The record describes the patient, but a
  clinician, laboratory or organisation created the entry.
- #strong[Patient-generated.] The patient measures or records it, often in
  a device or a PHR.

#wtable(
  ([Item], [Supplied at], [Held by], [Copy elsewhere], [Route to the App], [Basis]),
  (
    ([Name, date of birth, address, contact details], [Registration at a practice; no identity document is required], [Practice system; PDS], [PDS is the national demographics index], [The App reads demographics from PDS; the note does not list a demographics section], [Established / inferred]),
    ([NHS number], [Traced by the practice over PDS MESH, or supplied if known], [PDS; practice system], [PDS], [Identifier for the other services], [Established]),
    ([Nominated pharmacy], [The App or the practice], [Practice system; PDS], [The Electronic Prescription Service (EPS) puts it on each prescription], [The App reads and writes the PDS record; the practice-record write is inferred], [Established / inferred]),
    ([Access choices and consent], [The practice; a Summary Care Record (SCR) dissent by form], [Practice system; the SCR copy], [The SCR], [The practice decides what the App shows], [Established]),
    ([Proxy nomination], [The practice], [Practice system], [No national proxy register is described], [The App shows the proxy's view], [Established]),
    ([Questionnaire answers], [The App or a trust portal], [The practice record if filed; the trust EPR if the trust collects it], [Unknown], [The App shows status; the filing route is not described], [Established / unknown]),
    ([Organ-donation decision], [The App], [NHS Blood and Transplant], [None in the App], [National API], [Established]),
    ([Messages], [A provider, not the patient], [NHS App Messaging Service], [None described], [The App shows them and keeps them], [Established]),
    ([Patient-entered data], [Patients Know Best (PKB) or another PHR], [PKB, a third party], [The source organisations keep their own copies], [PKB is integrated with the App; the mechanism is not described], [Established / unknown]),
    ([Identity account], [NHS login], [NHS login], [None in the App], [Open Authorization (OAuth) token], [Established / unknown]),
  ),
  (15%, 17%, 17%, 14%, 19%, 18%),
  caption: [Data the patient supplies, the App's copy, and where each rests.],
)

The registration facts are the clearest case. A patient needs no identity
document, no proof of address and no NHS number to register; an NHS number
only makes it easier to find the record. #cite(<nhsuk-register-gp>) The
practice enters the facts in its own system, and PDS carries the
demographics and the registered practice as the national index. PDS holds
80 million records, 60 million for people currently registered with a GP,
and no clinical data. #cite(<pds-service>)

The choices are a separate category. The pharmacy nomination is written
into the practice record and appears on each prescription; the research
note marks the write path as inferred. #cite(<im1-standards>,
<eps-service>) The access choice is the practice's: it decides which parts
of the GP record to show, how far back, and whether to enable access at
all. #cite(<gp-records-app>, <nhsengland-online-access>) The proxy choice
is also local: a practice grants family or carer access, and both people
must be registered at the same surgery. #cite(<nhsuk-proxy-access>,
<nhsuk-carer-access>) The SCR dissent is a form to the practice; the
national copy then leaves out the additional information.
#cite(<scr-service>)

The App's own copy is narrow. It keeps the messages sent to it for as long
as the NHS login exists, and it holds no clinical record.
#cite(<nhsapp-messaging-privacy>, <nhsapp-tech-spec>) NHS login holds the
identity account and the proofing evidence; the research note describes
the proofing levels p0, p5 and p9 and says the App accepts p5 and p9, but
it does not describe the account's retention. #cite(<nhsapp-tech-spec>)
The research note's integration table (`data/appsources.csv`) records the
organ-donation decision as a national API write, held by NHS Blood and
Transplant. #cite(<nhsapp-tech-spec>)

The clinical record is different in kind. A clinician may record what the
patient says: an allergy, a medicine, a family history, a symptom. The
entry is patient-reported in origin, but the practice or trust is the
holder, and the clinician decides how to code and sign it. The research
note's App table does not distinguish patient-reported from
clinician-observed entries. A Fast Healthcare Interoperability Resources
(FHIR) `Provenance` resource or the
`performer` field on an `Observation` could carry that distinction, but
the source system has to populate it. That is a proposal, not a current
feature.

The App is not a system of record. It holds messages and session state.
Identity is in NHS login; demographics are in PDS; clinical entries are in
the practice or trust system; patient-entered data is in a PHR. An
extension that copies hospital data into the App changes the retention,
controller and correction analysis. The first design question is whether
the App reads or holds.

= Where the record rests <sec-holders>
The research note's map draws sixteen nodes in six classes. This table
names the App's read surface rather than repeating the map: what each node
holds, whether the App reads it, and whether the node is a national copy.

#wtable(
  ([Node], [Class], [Holds], [The App reads it], [Copy]),
  (
    ([S1 GP system], [Store], [The longitudinal GP record], [Yes, through Interface Mechanism 1 (IM1); Medicus through GP Connect], [No]),
    ([S2 Trust EPR], [Store], [The trust's own record of care], [No], [No]),
    ([C1 SCR], [Copy], [A GP summary for direct care], [No patient route], [Yes]),
    ([C2 EPS], [Copy], [The prescription and its outcome], [Status and the collection barcode], [Yes]),
    ([I1 PDS], [Index], [Demographics, NHS number, registered GP, nominated pharmacy], [Yes, for demographics (inferred)], [National index]),
    ([I2 PCA], [Index], [Which booking system knows which NHS number], [Yes], [No; transient]),
    ([I3 NRL], [Index], [A pointer to each shared document], [Not stated; the index is described as clinician-facing], [No; a pointer]),
    ([T1 MESH], [Transfer], [Files between organisations], [No direct route], [No; until collected]),
    ([T2 IM1 and GP Connect], [Transfer], [Queries and writes against a GP system], [Yes], [No, by licence or design]),
    ([P1 NCRS], [Portal], [Chargeable status; a view of other services (National Care Records Service)], [No patient route], [No]),
    ([P2 NHS App], [Portal], [Messages], [Yes], [Messages only]),
    ([P3 Trust portal], [Portal], [The trust's view of part of the record], [Link-out or embedded], [At the trust]),
    ([X1 Pharmacy system], [Transaction], [Dispensing], [No], [No]),
    ([X2 e-RS], [Transaction], [The referral], [Yes], [The referral]),
    ([X3 111 and out of hours], [Transaction], [The call and its assessment], [No], [No]),
  ),
  (18%, 9%, 31%, 27%, 15%),
  caption: [The App's read surface across the research note's node classes.],
)

The read surface is narrow. The App reads the GP system through IM1, PDS
for demographics (inferred), and the national services: the PCA, e-RS and
EPS status. The Spine hosts PDS and EPS.
#cite(<nhsapp-tech-spec>, <im1-standards>, <pds-service>, <pca-how>,
<nhsapp-appointments>, <eps-service>) It does not read the trust EPR, the
SCR, NCRS, the pharmacy system or 111. The SCR and NCRS are
clinician-facing and have no patient route. #cite(<scr-service>,
<ncrs-service>) The trust's record is the broadest holder the App cannot
read.

= The trust's record and the other gaps <sec-gaps>
The trust's clinical record is the obvious missing category. It is one of
several, and the phrase "hospital records" hides four different problems.
This section separates them.

== What the App shows from a trust today
The App's hospital features sit around the record: appointments, referrals,
letters and waiting lists. The record itself is absent.

#wtable(
  ([Item], [Route], [Copy], [Coverage], [Basis]),
  (
    ([Referrals and appointments], [e-RS and the PCA], [No at the aggregator; the referral stays in e-RS], [All 134 acute and specialist acute trusts were connected for referrals and appointments in April 2026], [Established]),
    ([Waiting-list position and estimated wait], [Trusts' statutory returns to a national store], [Yes, a national copy], [Not stated by trust], [Established]),
    ([Letters and questionnaires], [The trust publishes; the App lists and links to the trust portal], [At the trust], [Trust by trust; the trust chooses whether to provide them], [Established]),
    ([The trust's clinical record], [No route], [At the trust], [None], [Established]),
    ([Hospital-ordered results], [Only where the result is filed in the GP record], [At the practice], [Depends on the practice and the filing date], [Established / inferred]),
    ([Hospital medicines and allergies], [Only what the GP record holds], [At the practice], [A trust-only entry is not shown], [Inferred]),
    ([Imaging and images], [No route; a report may reach the GP record], [At the trust or the picture archiving system], [None for images], [Established / unknown]),
  ),
  (20%, 28%, 18%, 20%, 14%),
  caption: [What the App shows from a trust today.],
)

The App serves every acute and specialist acute trust in England, 134 of
134, for referrals and appointments. In April 2026, 149 trusts were live
with some feature, 14 of them mental health trusts.
#cite(<nhsapp-ra-newsletter-apr26>) The missing item is the record the
trust creates while it treats the patient; the appointment and the letter
are already there. The trust's record never appears in the App.
#cite(<nhsapp-documents>, <pca-how>)

== The other missing categories
#wtable(
  ([Category], [Holder], [In the App today], [Why it matters], [Basis]),
  (
    ([The historic GP record], [The practice system], [No; access covers entries added after the practice switched access on], [Most patients have a GP record; the App shows only the prospective part], [Established]),
    ([Mental health record], [Mental health trusts], [Documents and appointments only; 14 mental health trusts were live with some feature], [The record is sensitive, held in a separate trust, and subject to additional exemptions], [Established / inferred]),
    ([Community health record], [Community trusts and SystmOne], [No], [District nursing, allied health and community care sit outside hospital and GP], [Inferred]),
    ([Imaging], [Picture archiving and radiology systems], [No images; a report may reach the GP record], [Images are large and usually sit outside the GP record], [Established / unknown]),
    ([Social care record], [Local authorities], [No], [A different legal regime and a different controller], [Unknown]),
    ([Private care], [Private providers], [No], [Outside the NHS; the research note does not cover it], [Unknown]),
    ([Patient-generated data], [PKB and devices], [Only through PKB, where the trust or patient has bought in], [The patient is the source; the App is not the store], [Established / unknown]),
    ([Dental, optometry and pharmacy records], [Those providers], [No], [Part of the 44,000 connected systems; no equivalent counts], [Established / unknown]),
  ),
  (17%, 16%, 24%, 29%, 14%),
  caption: [Categories missing from the App, and why each is different.],
)

The trust's record is the broadest missing category by clinical content.
It is also the most fragmented: 209 trusts across 31 EPR products,
against two GP systems holding most of the GP record. By population, the
historic GP record is the larger gap: most patients have a GP record,
and the App shows only the part added after the practice switched access
on. #cite(<gp-records-app>) The research note gives no measure of records
or bytes, so "broadest" here means the range of clinical content, not
volume.

Three qualifications matter.

- #strong[The secondary-care estate divides into four areas.] Acute care,
  mental health, community care and imaging have different holders,
  different data and different redaction rules. A single "hospital
  records" feature would hide that.
- #strong[The historic GP record is a policy gap.] The record is already
  held and the route already exists. The App shows prospective entries
  only, and the patient asks the practice for the detailed coded record.
  #cite(<gp-records-app>, <nhsengland-online-access>) Fixing this needs
  clinical safety and practice capacity; it does not need a new national
  API.
- #strong[Social care is a different legal regime.] Local authorities hold
  it; the research note covers health and adult social care in the
  standards, but not the social care systems. Treating it as an NHS
  integration would be a category error. This is marked unknown because
  the note does not cover it.

== Trust types and pilot order
All trust types are in scope. The pilot order is decided by the cost of the
adapter, not by the type alone. One EPR product can cover more than one
type: SystmOne covers 24 trusts in community and mental health as well as
general practice. #cite(<tpp-uk-figures>, <epr-list-6b>) The first pilot
should use one product across two types where possible, so the same adapter
proves the pattern.

#wtable(
  ([Type], [Rows in 6B], [What the record holds], [Order], [Why]),
  (
    ([Acute], [115], [Admissions, outpatient care, procedures, diagnostics; the discharge summary], [1], [The largest group; the Transfer of Care standard already produces a document for ordinary and day-case admissions]),
    ([Community], [13], [District nursing, allied health and community care], [2], [High patient volume; SystmOne covers community and mental health trusts as well as GP practices]),
    ([Mental health], [25], [Mental health care, including community care], [3], [Sensitive; a separate trust; additional exemptions; 14 mental health trusts are live with some App feature]),
    ([Mental health and community], [25], [Both], [3], [The same redaction problem as mental health, and often the same EPR product]),
    ([Specialist], [11], [Specialist care; the content varies by specialty], [4], [Smaller numbers; highly specialised records]),
    ([Children's, women's and maternity], [5], [Maternity and children's care], [4], [Sensitive; different consent and proxy rules]),
    ([Ambulance], [10], [Episodic calls and assessments], [5], [A call record, not a longitudinal record; less patient value]),
    ([Integrated care], [5], [Cross-organisation care], [5], [Shared care records; regional rather than national]),
  ),
  (15%, 9%, 28%, 8%, 40%),
  caption: [Trust types in the 6B table and a proposed pilot order.],
)
#tablenote[Counts are the 6B table's organisation types. The order is a
  proposal: the adapter is the cost driver, so one product across two types
  is worth more than one type across two products.]

The first pilot cohort should include at least one acute trust and, where
the same EPR product covers it, one community or mental health trust. If no
product covers both, use one acute trust and one product, then add a second
product. The type is the second decision; the product is the first.

= Routes that exist today <sec-routes>
A route from a trust to the App already exists for documents,
appointments, referrals and discharges. None of the routes reads the
trust's EPR. The table separates the five kinds. The last row is the
route that does not exist, and the rest of the note is about building a
route to it.

#wtable(
  ([Route], [From, to], [Carries], [Direction], [Retention], [Patient-facing today]),
  (
    ([NRL pointer and fetch], [Trust, through the NRL, to a consumer], [A document pointer; the content is fetched from the holder], [Push the pointer; pull the content], [Pointer; content at the trust], [Clinician today; the App's route is not stated]),
    ([e-RS], [Practice, through e-RS, to the trust], [The referral, the booking and the outcome], [Push and pull], [Referral in e-RS], [Yes]),
    ([PCA], [Trust booking system, through the PCA, to the App], [Appointments, referrals, document and questionnaire flags], [Pull and merge], [Transient], [Yes]),
    ([Waiting-list store], [Trust returns, to a national store, to the App], [Waiting-list position and estimated wait], [Push], [National copy], [Yes]),
    ([Transfer of Care discharge], [Trust, over MESH, to the practice], [The discharge summary], [Push, store and forward], [Practice record after collection], [Indirect]),
    ([GP Connect Send Document], [A provider, into a practice], [A PDF document], [Push], [Practice record], [Indirect]),
    ([Trust portal], [Trust, to the App], [The trust's view of part of the record], [Link-out or embedded], [At the trust], [Link-out]),
    ([PKB], [Trust, to PKB, to the App], [An aggregated record, including patient-entered data], [Push and aggregate], [At PKB], [Yes, where bought in]),
    ([Shared care record], [Regional providers, to a regional record], [A regional view for clinicians], [Regional], [Regional], [Regional only]),
    ([NCRS], [National services, to a clinician], [A clinician's view], [Pull], [No clinical copy], [No patient route]),
    ([Direct trust FHIR API], [Trust, to the App], [Structured record], [Pull], [No route today], [No]),
  ),
  (16%, 18%, 24%, 14%, 14%, 14%),
  caption: [Routes from a trust that exist today, and the one that does not.],
)
#tablenote[All routes except the last are established in the research note.
  The last is the gap this note is about.]

The routes divide into five kinds:

- #strong[A pointer.] The NRL holds a pointer for each shared document,
  and the consumer fetches the content from the holder. The research
  note's activity shows a clinician searching by NHS number and fetching
  the document. #cite(<nrl-service>, <nhsapp-documents>)
- #strong[An aggregator.] The PCA asks only the booking systems whose
  locators name the patient, merges the answers and keeps none of them.
  #cite(<pca-how>, <wayfinder-spec>) The e-RS holds the referral itself.
- #strong[A push.] The Transfer of Care standard carries the discharge
  summary to the practice over MESH, and the NHS Standard Contract
  requires an acute trust to send it. #cite(<toc-discharge-standard>,
  <mesh-service>) GP Connect Send Document pushes a PDF into a practice,
  but NHS England Digital is no longer onboarding suppliers to it.
  #cite(<gpconnect-send-document>)
- #strong[A portal.] The App frames another organisation's site and signs
  the patient in once through NHS login; the data never passes through the
  App. #cite(<nhsapp-tech-spec>) Link-out and embedded web application are
  the two App patterns for this.
- #strong[A copy.] The national waiting-list store is built from trusts'
  statutory returns, so it is a copy rather than a query.
  #cite(<nhsapp-appointments>)

A national patient record copy would be a sixth kind. The waiting-list
store is a narrow precedent: a national copy built from trusts' returns. A
patient record copy would be broader but built the same way: trusts push,
the copy indexes, the App reads. The brief accepts a copy, so the rest of
this note treats it as the pilot route rather than a last resort.

The closest route to the trust's record is the NRL. It is a national index
of document pointers, searched by NHS number, and the content stays with
the holder. It is not a route to a structured record, and the research
note describes its asker as a clinician. A patient-facing query would need
a policy and information-governance change as well as an App screen.

#block(
  fill: luma(246),
  inset: 10pt,
  stroke: (left: 2pt + black),
  width: 100%,
)[
  #strong[There is no national read API for a trust EPR.] The existing
  routes are a pointer, an aggregator, a push, a portal and a copy. A
  hospital-record feature can extend the pointer and the portal now, add a
  trust-side read API, or build a national copy. The copy is not a read API;
  it is a store the App reads.
]

= Five ways to extend <sec-options>
The brief narrows the choice. A patient view, all trust types, a copy
acceptable and a pilot that shows value quickly point to a copy-first
pilot. The options are components of that pilot: C is the trust-side
ingestion interface, D is the ingestion broker, E is the copy, and A and B
are fallbacks for trusts not in the copy. The table compares them on what
the trust must build and what the App must call. The recommendation
follows the comparison.

#wtable(
  ([Option], [What the App calls], [What the trust implements], [Central copy], [Coverage], [Main risk]),
  (
    ([A. NRL document access], [The NRL, then the trust's FHIR document endpoint], [A `DocumentReference` and a `Binary` endpoint for each patient-visible document], [None], [Documents only], [The trust must publish and redact; no structured data]),
    ([B. Portal federation], [The trust portal, through NHS login single sign-on], [A portal and a standard deep link], [None], [Whatever the portal shows], [Fragmented experience; no aggregation; identity handoff]),
    ([C. Trust patient API], [Each trust or supplier separately], [A patient-facing FHIR API, modelled on IM1 or GP Connect], [None], [Structured data, trust by trust], [Integration count; supplier capability; assurance per supplier]),
    ([D. National trust record broker], [One national API], [A FHIR facade or an adapter to the trust's interfaces], [None by default; optional short cache], [Structured data across trusts], [A national programme; funding; central policy]),
    ([E. National copy], [The SPR or a national store], [A feed or a shared record], [Yes], [Structured data and documents], [Retention, controller status, staleness, cost, duplication]),
  ),
  (17%, 20%, 25%, 12%, 12%, 14%),
  caption: [Five ways to extend the App, from a pointer to a national copy.],
)

== A. NRL document access
The trust publishes a `DocumentReference` for each document it wants the
patient to see: a discharge summary, a clinic letter, an appointment
outcome, a questionnaire, a result letter. The NRL indexes the pointer by
NHS number, document type, author and date. The App queries the NRL with
the patient's NHS number, receives the pointers, and fetches the content
from the trust's `Binary` endpoint. The trust remains the holder and the
controller; the App keeps nothing, or a short-lived encrypted copy with an
explicit rule.

This is the smallest increment. It reuses the NRL, the FHIR document
model and the App's existing documents section. It gives patients the
discharge summary and the clinic letter, which the trust already produces.
It does not give structured observations, a medication list, an allergy
list, graphs or search across trusts. It also depends on the trust
publishing and redacting each document, which is a staff cost.

The research note's discharge activity already produces the document: the
trust sends the summary to the practice over MESH. #cite(<toc-discharge-standard>,
<mesh-service>) A trust could publish the same summary to the NRL at the
same time, so the patient sees it without waiting for the practice to file
it. That is a proposal; the research note does not describe a trust
publishing to the NRL for patients.

== B. Portal federation
The App opens the trust's portal in a browser or frames it as an embedded
web application, and NHS login signs the patient in once. The data never
passes through the App. The trust's portal already exists in many places:
the research note records local patient portals as a category, linked but
not merged, and PKB has 31 trust implementations.
#cite(<nhsapp-documents>, <techregister-pkb>)

This is the fastest route to coverage and the weakest route to a single
experience. Each portal has its own design, its own access rules and its
own availability. The App cannot aggregate, search or measure across
portals. The identity handoff is a security boundary: the App must not
leak the NHS login token to an untrusted page, and the portal must not
assume that a framed page is trusted. The App store rules for embedded
web content are a separate constraint.

Portal federation is the right fallback where a trust has no API and no
prospect of one. It is not the target architecture. It leaves the patient
with a list of portals, which is the problem the App was meant to solve.

== C. Trust patient API
Each EPR supplier exposes a patient-facing API, modelled on the GP
supplier interfaces. The API is the trust-side interface that feeds the
copy. The App, or the broker, pairs with the trust, and the trust
authorises the connection. The API returns FHIR resources for the core
set: `Patient`, `Appointment`, `Encounter`, `Condition`, `Procedure`,
`Observation`, `DiagnosticReport`, `MedicationStatement`,
`AllergyIntolerance`, `DocumentReference` and `QuestionnaireResponse`.
The trust remains the controller and decides what the API exposes.

The GP analogue is real. IM1 is the supplier's own interface into the GP
system, and GP Connect is the national mediation service in front of it.
#cite(<im1-standards>, <nhsdigital-gpconnect>) The trust analogue does not
exist as a national specification. An EPR supplier may have a FHIR API;
the research note does not record which products do, and that is a
discovery task. The 31 products and seven bespoke builds in the 6B table
make a supplier-by-supplier approach expensive. #cite(<epr-list-6b>) The
approach works for a pilot with a willing supplier; it does not scale to
209 trusts without a broker or a mandate. In the copy-first pilot, C is
the interface the pilot trust implements; the broker in D is how the copy
reaches it.

== D. National trust record broker
This note calls the broker Trust Connect as a working name. A national
mediation service sits in front of trust EPRs, as GP Connect
sits in front of GP systems. In the copy-first pilot, the copy calls the
broker; the App calls the copy. The broker matches the record to the
patient, applies the trust's policy, calls the trust's FHIR facade or an
adapter, normalises the answer, and writes it to the copy. The trust stays
the holder and the controller of the source. The broker stages a message
for ingestion; the copy is the store.

The broker needs five components:

- #strong[A directory and matching service.] For a push copy, the trust
  sends the record with the NHS number and the broker matches it to the
  patient. For a pull fallback, the directory says which trust to ask.
- #strong[An identity linkage.] NHS login proves the person; PDS supplies
  the NHS number; the trust confirms that the number belongs to its
  record. The GP route uses an IM1 linkage check; the trust route needs an
  equivalent.
- #strong[A policy engine.] The trust's rules on what may be shown, to
  whom, and when: prospective or retrospective, redaction, safeguarding,
  children, capacity, proxy and third-party information.
- #strong[An adapter.] A FHIR facade for trusts that have one; an adapter
  for those that do not. The adapter is where the long-tail cost sits.
- #strong[An audit and consent record.] Who asked, for which patient, for
  which organisation, under which permission, and what was returned.

The broker is the ingestion route because it gives the copy one contract
and the trusts one conformance target. It is also a national programme with
a funding line, a legal basis and an operating model. The copy is the
record; the broker must not become a second one. The design rule is stage,
validate, write and discard, not fetch-on-demand with an open-ended cache.

== E. National copy
A national store joins data from EPRs and shared care records, and the App
reads the copy. The brief accepts a copy. The pilot copy is thin and
time-limited: documents and a core set from three to five trusts,
with a second trust type on the same EPR product where possible. The SPR
is the long-term vehicle; the pilot copy must have a migration path to it.
The SPR will join patient data from existing source systems into one
record, available to clinicians and patients, with patients viewing a core
set in the App from 2028. #cite(<spr-factsheet>, <spr-nhsengland>) The SPR
is to be built on existing EPRs and shared care records, delivered through
contracts with multiple suppliers. #cite(<spr-factsheet>)

A copy gives availability, a consistent experience, aggregation and
graphs. It also creates the problems the research note describes: a second
holder, a retention rule, controller status decided case by case, a
correction route, staleness and a security concentration.
#cite(<nhsdigital-controllers>) The Federated Data Platform is a separate
operational analytics platform, not the patient record, and it is not a
substitute. #cite(<fdp-award>, <fdp-explainer>, <kingsfund-spr>)

The design constraint is provenance, retention and a migration path.
Every item carries the source organisation, the source record identifier,
the version, the date and the last refresh. The source remains
authoritative. A correction goes to the source, and the copy refreshes. The
pilot copy excludes imaging and holds only the structured fields and
documents in the core set. The copy is the pilot. The SPR is the long-term national join.

== Recommendation
The recommendation is a sequence. Each step assumes the previous one
produced evidence.

#wtable(
  ([Horizon], [Choice], [Why]),
  (
    ([Now, 0--3 months], [E pilot, fed by C and D; A and B as fallbacks], [A thin copy of discharge summaries and clinic letters from three to five trusts, on one EPR product; measure value before adding structured data.]),
    ([Next, 3--9 months], [Add a core set; add a second trust type], [Structured data and a community or mental health trust on the same product; ten to twenty trusts; measure freshness, correction and safety.]),
    ([Later, 9--24 months], [Scale the copy; migrate to the SPR], [A mandate and funding move coverage from pilots to the national estate; the copy becomes the SPR access layer or is replaced by it.]),
    ([Do not], [A permanent second copy without a migration path], [It duplicates the SPR, adds a controller and retention problem, and competes for the same interfaces.]),
  ),
  (17%, 30%, 53%),
  caption: [A pilot-first sequence from a thin copy to the SPR.],
)

The copy is the pilot. The SPR is the destination. If the pilot cannot show document
availability and patient use within 12 weeks, adding structured data does not
rescue it.

= A simplified target architecture <sec-target>
The simplification is one contract, one identity, one permission model,
one audit trail and one viewer, with the record left where it is. The
estate keeps its 31 EPR products and its national services; the App stops
integrating with each one separately.

== One access contract
A single FHIR R4 contract, profiled with UK Core, defines the core set and
the read operations. Each trust or supplier publishes a
`CapabilityStatement` saying which resources and operations it supports.
The App discovers the capability and renders what is available. A
conformance suite and a reference adapter reduce the cost for the long
tail. The contract is versioned, with a deprecation policy.

The core set should be small in the first release: the patient's
demographics, appointments, encounters, conditions, procedures, current
medications, allergies, selected observations and diagnostic reports, and
document references. Imaging is a link to a viewer; the App does not copy
the image.
The full record is not a first-release requirement; the GP route's
prospective-only rule is a precedent for starting narrow.
#cite(<gp-records-app>)

== One copy, with provenance
The pilot copy holds the documents and the core set the App shows. It is
not a second system of record. Every item carries the source organisation,
the source record identifier, the version, the date and the last refresh.
The source remains authoritative. A correction goes to the source; the copy
refreshes and shows the correction. The copy holds no imaging in the pilot,
only the structured fields and documents in the core set.

Retention is explicit. The copy keeps what the patient can see and deletes
it when the patient revokes access or when the retention schedule expires.
A legal hold overrides deletion. A patient can see which organisations have
contributed and when. The copy operator is a controller or a processor; the
DPIA and the controller map decide which. The copy must migrate to the SPR,
so its schema and provenance fields should follow the SPR's design.

== One identity and one linkage
NHS login authenticates the patient; PDS supplies the NHS number; the
trust confirms that the NHS number belongs to its record. The GP route
does the last step through the IM1 linkage check, and the practice lifts
the account to p9. #cite(<nhsapp-tech-spec>, <im1-standards>) A trust has
no national equivalent check today. The options are a PDS trace plus a demographic
match, a trust-issued access code, an in-person or remote verification, or
a step-up authentication in the trust portal. Each has a different fraud
and coercion risk. This is a design decision.

Proxy access is the same problem across organisations. The research note
describes proxy access as practice-granted and limited to patients at the
same surgery. #cite(<nhsuk-proxy-access>) A trust route needs a proxy
model that works across a practice and a trust, and a national proxy
register is not described. A proposal is a per-organisation proxy grant
with a consistent App experience; the legal basis for a cross-organisation
proxy needs advice.

== One permission model
Four things are often conflated: authentication (who the patient is),
authorisation (what the App may ask for), permission (what the patient has
agreed to) and disclosure policy (what the trust will show). The trust is
the controller; the App must not hold the redaction rules. The trust or the
broker evaluates the policy and returns a permission receipt: patient,
organisation, scope, purpose, expiry and the decision. The App stores the
receipt, not the clinical content.

The disclosure policy needs categories rather than a single switch:

- Prospective or retrospective.
- Documents, structured data, or both.
- Sensitive categories: mental health, sexual health, safeguarding,
  third-party information, genetic data.
- Children, capacity and proxy.
- Serious harm and the exemptions the ICO recognises.
  #cite(<ico-health-info>)

The GP route avoids the hardest version of this problem by showing
prospective entries and letting the practice choose. #cite(<gp-records-app>)
A trust record is retrospective and contains more third-party and
safeguarding content. A raw API would expose it. The policy engine
belongs in the product; the API carries the answer.

Patient-controlled has a precise meaning here. The patient opts in to the
copy, grants and revokes access, sees the audit and controls proxy access.
The trust still decides what may lawfully be shown and withholds content
under the exemptions; the patient cannot override that. A revocation stops
future ingestion and deletes the copy, subject to a legal hold; the source
record is unchanged. A correction goes to the source, and the copy
refreshes.

== One index
PDS is the identity index. The NRL is the document index. The PCA is the
appointment and referral index. In a copy-first pilot, the copy is also an
index: it knows which organisations contributed a record for this NHS
number. That removes the trust-record locator from the critical path for
ingested trusts.

The locator remains a fallback. For a patient with no copy, the App can ask
the NRL, the PCA or a trust portal. A fetch-on-demand locator is only needed
if the App must ask a trust directly. The pilot should not build a locator;
it should measure how many patients have no copy and use the fallback.

== One viewer
The App renders a standard set of FHIR resources in a consistent view: a
timeline of encounters, a document list, a results view, a medication and
allergy view, and an appointment view. Every item shows the holder, the
author, the date and the last update. A document opens in a PDF viewer; an
image opens in a Digital Imaging and Communications in Medicine (DICOM)
web viewer or links to the trust's viewer. The App
does not copy images.

The viewer needs plain-language explanations and a route to ask. The
research note's test-result activity ends with an explanation step, which
is the precedent. #cite(<nhsapp-release-notes>) A result without context
is a safety risk.

== One write path
Read access is the first release. The write paths should be narrow and
standard:

- Bookings through the PCA and the Booking and Referral Standard (BaRS),
  not a per-trust booking API.
- Questionnaires as a `QuestionnaireResponse`, filed to the trust, with a
  status the patient can see.
- Corrections as a `Task` or `Communication` request to the trust, not a
  direct write to the EPR. The clinician remains the author.
- Permission changes through one consent and proxy service, or a
  consistent per-organisation flow.

A direct write to a clinical record by the App could make the App an
author and a controller of the entry. The research note's IM1 Transaction
API files a document into the practice record; that is a narrow precedent,
not a general write model. #cite(<im1-standards>)

== One assurance regime
The GP route has an assurance stack: the Digital Care Services framework,
IM1 pairing, GP Connect compliance and governance, the Data Security and
Protection Toolkit (DSPT), and the Model Interface Licence.
#cite(<nhsdigital-im1>, <nhsdigital-gpconnect>, <nhsdigital-dspt>) A trust
route should reuse it rather than invent a second one: one information
governance questionnaire, one clinical safety case, one penetration test
standard, one audit schema, one incident process.

The copy adds four controls: a Data Protection Impact Assessment (DPIA)
for the copy, a retention and deletion test, a source-of-truth test that
the copy agrees with the source, and a security review of a national
concentration.

The research note does not cover the clinical risk management standards
for a patient-facing view. The programme must confirm the current
standards and whether the App or the trust is the deploying organisation.
That is a gap in this note.

== One commercial model
If the trust pays for the interface and the staff time, the patient and the
system benefit. That misalignment is why voluntary adoption is likely to
be patchy. The GP route has a supplier obligation through the GP IT
framework and a practice obligation through regulation 71ZA. The trust
route needs a national baseline: a funded interface in the Standard
Contract or a framework, a price cap for the baseline, a reference adapter,
and a certification route. Without it, the trusts with the oldest EPRs and
the least capacity are likely to be the last to join.

The copy has a run cost and an ingestion cost. The trust pays for the
adapter and the staff time; the copy operator pays for storage, operations
and security. A national baseline should fund the ingestion, the copy and
the App.

== Today and target
#wtable(
  ([Concern], [Today], [Target], [First step]),
  (
    ([Integration], [Per supplier, per practice, per trust portal], [One national contract; a broker and adapters], [Publish the core set and the conformance suite]),
    ([Identity], [NHS login plus the IM1 pairing], [NHS login, PDS and a trust linkage check], [Pilot the linkage with one trust]),
    ([Permission], [Practice-level switches], [A trust policy engine and a permission receipt], [Define the disclosure categories]),
    ([Documents], [NRL for clinicians; trust portals for patients], [A thin copy of documents with provenance, plus NRL and portal fallbacks], [Ingest discharge summaries and clinic letters]),
    ([Copy], [None for patient records; a waiting-list copy only], [A thin pilot copy with provenance, migrating to the SPR], [Ingest documents from three trusts]),
    ([Appointments], [PCA and e-RS], [Same routes, wider coverage and write paths], [Extend the PCA to the remaining trusts]),
    ([Results], [GP record only], [Copy plus GP record, with provenance], [Start with selected observations]),
    ([Corrections], [Separate request to each holder], [One request task, routed to the holder], [Define the correction flow]),
    ([Retention], [No patient-record copy], [A schedule, revocation and deletion], [Write the retention test]),
    ([Audit], [Per system], [One schema across the copy, broker and trusts], [Agree the audit fields]),
    ([Assurance], [GP Connect assurance], [The same regime, extended to trusts and the copy], [Map the existing controls]),
    ([Funding], [Per trust or per supplier], [A funded ingestion and copy baseline], [Cost the pilot and the first 20 trusts]),
  ),
  (13%, 27%, 34%, 26%),
  caption: [The current estate and the simplified target.],
)

= Challenges <sec-challenges>
The technical challenges are ingestion coverage, identity matching and the
long tail. The locator is a fallback problem now. The legal challenge is
the permission model. The commercial challenge is who pays. The table
gives the short form; the three that decide the programme follow.

#wtable(
  ([Challenge], [Why it is hard], [What reduces it], [Basis]),
  (
    ([The long tail of EPRs], [31 products and seven bespoke builds; a specification must be implemented many times], [A broker with adapters, a reference implementation, conformance tiers and a portal fallback], [Established / proposal]),
    ([Ingestion coverage], [The copy is only as good as the trusts that feed it; a trust that cannot verify the NHS number cannot feed it], [PDS trace, demographic match, an exception queue, a fallback locator], [Inferred]),
    ([Identity linkage], [NHS login proves the person, not the trust record; local identifiers and duplicates remain], [PDS trace, demographic match, a trust access code, step-up authentication], [Inferred]),
    ([Permissions and redaction], [Retrospective records contain third-party, safeguarding and sensitive content], [A trust policy engine, disclosure categories, a permission receipt, clinical review], [Inferred]),
    ([Clinical safety], [A raw result or diagnosis can alarm or mislead; the App's explanation is general], [Plain language, signposting, a safety case, a correction route, prospective-first], [Established / proposal]),
    ([Copy freshness and correction], [The copy can be stale or wrong; the source is authoritative], [Event-driven push, a last-updated timestamp, a refresh, a correction route], [Inferred]),
    ([Copy retention and deletion], [A copy needs a retention schedule, revocation and deletion], [Patient-controlled deletion, a legal hold, an audit record], [Inferred]),
    ([Patient opt-in and equity], [An opt-in copy creates a two-tier service; the patients who need it most may not opt in], [Measure the opt-in rate, assisted opt-in, keep the Article 15 route], [Inferred]),
    ([Availability], [The copy answers when a trust is down, but the copy is itself a national dependency], [Multi-region operation, a status page, a fallback to the source], [Established / proposal]),
    ([Broker staging], [A staging store can become a second copy], [Stage, validate, write and discard; no open-ended cache], [Inferred]),
    ([Data quality and correction], [Hospital records contain errors, free text and third-party information], [Provenance, a correction request, a "report a problem" route], [Inferred]),
    ([Standards and semantics], [Local codes, Health Level Seven (HL7) v2, free text, imaging and documents], [A core set, UK Core profiles, Systematized Nomenclature of Medicine Clinical Terms (SNOMED CT) and dm+d mapping, document-first for the rest], [Established / proposal]),
    ([Volume and performance], [Long histories, large documents and images on a mobile connection], [Pagination, server-side filters, lazy loading, a document viewer, no image copies], [Inferred]),
    ([Supplier incentives], [A patient API may compete with a supplier's portal or carry an interface fee], [A framework obligation, a baseline price, certification, a reference adapter], [Inferred / unknown]),
    ([Cost and benefits], [The trust pays and the patient benefits; the copy adds a run cost], [A funded baseline, a pilot evaluation, a cost-per-trust model], [Unknown]),
    ([Organisational change], [NHS England is to be abolished and its functions transferred; the SPR is a moving target], [Align the copy and broker with the SPR; a stable senior owner; a modular contract], [Established / proposal]),
    ([Devolved nations], [Wales, Scotland and Northern Ireland have their own apps and records], [England first; a nation-by-nation route], [Established]),
    ([Security], [A national copy is a concentration risk; OAuth tokens, document URLs and uploaded files add attack surface], [Segmentation, encryption, access control, malware scanning, penetration tests, audit], [Inferred]),
    ([Digital inclusion], [A mobile App is not accessible to everyone], [Keep the Article 15 route, assisted access, proxy access, translations], [Established]),
  ),
  (15%, 35%, 38%, 12%),
  caption: [Challenges, why each is hard, and what reduces it.],
)

Three challenges decide the programme.

#strong[Ingestion coverage.] The copy is only as good as the trusts that
feed it. A pilot with three trusts covers three trusts. The long tail is the
product adapter. The pilot must measure the ingestion
rate, the exception queue and the time from discharge to copy. A trust that
cannot verify the NHS number cannot feed the copy; the record goes to an
exception queue.

#strong[The permission model.] The GP route works because the practice
decides what to show and the access is prospective. A trust record is
retrospective, and it contains third-party information, safeguarding notes
and sensitive categories. The patient-controlled model gives the patient
opt-in, revocation and audit; it does not give the patient the power to
override the trust's legal duty to withhold exempt content. The policy
engine is therefore part of the product.

#strong[The commercial model.] If the trust pays for the interface and the
staff time, the patient and the wider system benefit. The copy adds a run
cost. The GP route has a legal obligation and a supplier framework. The
trust route has neither. Without a funded mandate, the first trusts to join
are likely to be the ones with the most capable EPRs, and the patients
with the oldest records are likely to wait longest.

= Benefits <sec-benefits>
The benefits are for the patient, the clinician and the system.

#wtable(
  ([Benefit], [Mechanism], [Who benefits], [Who pays], [Evidence]),
  (
    ([Understanding and self-management], [The patient sees the diagnosis, the medicine, the result and the letter where the care happened], [The patient; the clinician], [The trust], [Expected; no outcome data]),
    ([Safety and correction], [The patient spots an error, a missing allergy or a duplicate medicine and asks for a correction], [The patient; the trust], [The trust; the App], [Expected; route not built]),
    ([Continuity], [A view across trusts, even though the record does not move], [The patient; the next clinician], [The trust; the broker], [Expected; no transfer route]),
    ([Availability], [The copy answers when the trust is down and shows the last refresh], [The patient], [The copy operator], [Expected; pilot measure]),
    ([Administrative burden], [Fewer calls and letters for documents, results and appointments], [The trust; the practice], [The trust], [Expected; may displace work]),
    ([Equity], [One entry point for patients who can use it], [The patient], [The App; the trust], [Mixed]),
    ([Interoperability spillover], [A standard patient API also serves clinicians, shared care records and research with safeguards], [The system], [The trust; the supplier], [Expected; GP precedent]),
    ([Supplier market], [One contract and a certification route for every trust], [Suppliers; new entrants], [The supplier; the framework], [Expected]),
    ([System learning], [Usage and gaps show what patients need], [NHS England], [The App], [Expected; privacy limits]),
  ),
  (18%, 36%, 16%, 15%, 15%),
  caption: [Expected benefits, their mechanism and who bears the cost.],
)

The research note does not measure outcomes. The benefits above are
mechanisms, not proven effects. The copy changes the benefit case: it makes
the patient view reliable, and it creates a second record that can be stale
or wrong. The evaluation must measure freshness and correction as well as
access. The App's scale is the reason to care: in October 2026 it had 39.6
million registered users, 101.8 million login sessions and 8.0 million
repeat prescription orders. #cite(<nhsapp-stats-oct26>) A small per-patient
benefit is large in aggregate, and a small safety risk is large at the same
scale. The evaluation must measure both.

The equity benefit is the least certain. The patients who most need a
hospital record may be the least able to use a smartphone App. The
Article 15 route and assisted access are not optional extras; they are the
fallback for everyone the App does not reach. #cite(<uk-gdpr-art15>,
<ico-guide-subject-access>)

= Contractual obstacles <sec-contracts>
The instruments bind different actors. Most create a duty to answer a
request; none creates a duty to expose a record.

#wtable(
  ([Instrument], [What it does today], [What is missing], [Who must act], [Difficulty]),
  (
    ([UK GDPR Article 15 and the Data (Use and Access) Act 2025], [A right to a copy on request, with a reasonable and proportionate search], [It does not require continuous digital access or an API], [The trust; the ICO guidance], [Low right; high route]),
    ([Regulation 71ZA of the GP contracts], [Requires practices to give online access to prospective coded record information], [There is no trust equivalent], [DHSC; NHS England], [High]),
    ([NHS Standard Contract], [Data protection, information provision and service standards; Service Condition 11 covers the discharge summary], [No direct patient-access clause is identified in the research note's obligations table, and no clause requiring a trust to feed a national copy is identified], [NHS England; DHSC], [Medium]),
    ([GP IT Futures and Digital Care Services], [Requires foundation suppliers to provide an interface mechanism; IM1 and GP Connect PFS], [No equivalent obligation for EPR suppliers], [NHS England; the framework], [Medium]),
    ([Section 250 of the Health and Social Care Act 2012], [Information standards carry legal force for the bodies and providers they name], [No patient-access API or copy standard is identified], [DHSC; the Data Alliance Partnership Board], [High]),
    ([DSPT and the Data Security and Protection Toolkit], [Self-assessment and supplier contracts], [It does not create a patient-access duty], [NHS organisations], [Low]),
    ([Controller and processor arrangements], [The trust is usually the controller; the supplier is usually the processor; the copy operator and the App's status are decided case by case], [The trust-to-NHS England basis for the copy and the broker is not described], [The trust; NHS England; legal advice], [High]),
    ([Liability and indemnity], [The trust is responsible for the record; the supplier for the software], [Who answers for a wrong, missing or stale display in the App], [The trust; NHS England; the supplier], [High]),
    ([Records management and retention], [The source record has a retention schedule; the copy has none], [How long the copy keeps each item, how a patient revokes it and how a legal hold overrides deletion], [NHS England; the trust; the copy operator], [High]),
    ([Patient rights over the copy], [Article 15 and Article 16 are owed by the source controller], [How a request reaches the copy, and how a correction reaches the source and the copy], [The trust; NHS England; legal advice], [High]),
    ([Funding], [The App is run nationally; the trust pays for its EPR], [Who pays for the interface, the ingestion, the copy and the staff time], [NHS England; the Treasury; the trust], [High]),
    ([The devolved nations], [Wales, Scotland and Northern Ireland run their own records and apps], [A UK-wide route], [The devolved governments], [High]),
    ([The SPR and the Health Bill], [The SPR will join data from existing systems; the Bill would abolish NHS England], [The technical design and the final statutory basis], [DHSC; Parliament], [High]),
  ),
  (20%, 25%, 25%, 16%, 14%),
  caption: [Instruments that could require trust patient access, and what each lacks.],
)

The binding constraint is contractual: no instrument requires a trust to
expose its record to the patient through the App. Article 15 requires an
answer to a request, not an interface. The research note's obligations
table records "No direct patient-access clause identified" for the NHS
Standard Contract. #cite(<nhs-standard-contract-general>,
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
automatically reach the copy; the copy is a separate holding. The pilot
DPIA must map each flow.

The NHS instruments in this table are England-only; UK GDPR is UK-wide.
Wales, Scotland and Northern Ireland have their own contracts, standards
and apps; @sec-questions returns to the scope.

A mandate needs one of three instruments. The first is a new Service
Condition in the NHS Standard Contract, with a technical standard and a
funding line. The second is a section 250 information standard, which is
more durable because it binds the bodies and providers it names.
#cite(<hsca-s250>, <dapb4020>) The third is a national EPR framework
clause, which is the slowest because it reaches only new procurements.
The first is the most direct. The second binds more actors and lasts
longer. The third avoids reopening existing contracts.

== What a mandate would need to say
- #strong[The patient-view policy.] What may be shown, what must be
  withheld, and how the trust records the decision.
- #strong[The API standard.] FHIR R4 with UK Core profiles, the core set,
  the scopes, the audit fields and the retention rule.
- #strong[The copy rules.] What the copy holds, how long it keeps it, how a
  patient revokes it, how a correction reaches the source and the copy, and
  who controls it.
- #strong[The identity and linkage requirement.] NHS login, PDS and a
  trust-side check, with a proxy rule.
- #strong[The availability and reporting requirement.] Coverage, latency,
  incident reporting and a per-trust status.
- #strong[The funding.] Who pays for the interface, the adapter, the copy
  and the trust's staff time.
- #strong[The date and the transition.] Existing contracts, new
  procurements and a phased coverage target.
- #strong[The assurance.] A DPIA for the copy, a clinical safety case, the
  DSPT and a penetration test.

= A phased approach <sec-phases>
The pilot is the unit of evidence. The first 90 days must show that a
trust can feed a copy and a patient can use it. The later phases scale
what the pilot proves.

== Pilot selection
The pilot chooses the EPR product before the trust type. The product drives the
adapter cost. A product that covers acute and community or mental health is
worth more than a second trust on a second product.

- One EPR product with a documented FHIR or document interface.
- The trust already sends discharge summaries under the Transfer of Care
  standard, or publishes documents to a portal.
- The trust verifies NHS numbers and can report its exception rate.
- A named chief information officer, information governance lead and
  clinical safety officer.
- A data-sharing agreement that can be signed in weeks.
- A patient panel and a clinical champion.
- Agreement to publish a minimum set: discharge summary, clinic letter and
  appointment outcome.
- Agreement to a last-updated timestamp and a correction route.

== Pilot phases
#wtable(
  ([Phase], [Time], [Scope], [Deliverables], [Exit criterion]),
  (
    ([0. Setup], [0--6 weeks], [Three to five trusts on one EPR product, including one community or mental health trust if the product covers it; a patient panel], [A data-sharing agreement, a DPIA, a permission design, a document profile, a baseline], [A signed agreement; three trusts; a baseline]),
    ([1. Thin copy], [6--12 weeks], [Discharge summaries and clinic letters from three trusts], [An ingestion adapter, the copy, the App viewer, opt-in and revoke, audit, a last-updated timestamp], [Three trusts feeding; 80% of new documents in the copy within 24 hours; 100 patients; a safety review]),
    ([2. Core set], [3--6 months], [Add encounters, conditions, medications, allergies and selected results; add a second trust type or a second product], [The core set, FHIR profiles, permission categories, a correction route], [Ten trusts; 500 patients; freshness and correction targets met]),
    ([3. Scale], [6--12 months], [More trusts and products; fallback routes; write paths], [Certification, a reference adapter, a funding line, a mandate case], [Twenty or more trusts; three or more products; a benefits case]),
    ([4. Converge], [12--24 months], [Migrate to the SPR], [A copy schema mapped to the SPR; a migration plan], [The SPR live or a migration agreed]),
  ),
  (12%, 11%, 28%, 28%, 21%),
  caption: [A pilot-first sequence from a thin copy to the SPR.],
)

== Success measures
The pilot needs a baseline and a target. The targets below are proposals.

#wtable(
  ([Measure], [Target], [Why it matters]),
  (
    ([Time to first copy], [12 weeks], [The route works end to end]),
    ([Trusts feeding], [Three], [Coverage of the pilot cohort]),
    ([New documents in the copy within 24 hours], [80%], [Freshness; a stale copy is a safety risk]),
    ([Patients with at least one document], [100], [The copy reaches patients as well as interfaces]),
    ([Weekly active users], [30% of pilot patients], [The patient view is used]),
    ([Patients reporting the record useful], [70%], [Value as well as access]),
    ([Corrections acknowledged], [100%], [The correction route works]),
    ([Serious safety incidents], [Zero], [The clinical safety case holds]),
    ([Patients with no copy], [Measured], [The fallback and the coverage gap]),
    ([Cost per patient], [Baseline], [The business case]),
  ),
  (38%, 22%, 40%),
  caption: [Pilot success measures and proposed targets.],
)

The workstreams are separate because they fail separately:

#wtable(
  ([Workstream], [First deliverable], [Decision needed]),
  (
    ([API and data], [The document profile and the FHIR profiles], [Which document types first?]),
    ([Identity], [A trust linkage check], [PDS match, access code, or step-up?]),
    ([Permissions], [The disclosure categories], [Which categories are withheld?]),
    ([Clinical safety], [A hazard log and a patient-facing explanation], [Which documents and results need an explanation?]),
    ([Information governance], [A DPIA and a controller map], [Is the copy a processor or a controller?]),
    ([Commercial], [A cost per trust and a funding route], [Who pays for the interface and the copy?]),
    ([Evaluation], [A baseline and a control group], [What does success mean in 12 weeks?]),
    ([Delivery], [A pilot trust and a supplier], [Which EPR product first?]),
  ),
  (19%, 45%, 36%),
  caption: [Workstreams, their first deliverable and the decision each needs.],
)

= Open questions <sec-questions>
The first six questions now have decisions. The rest decide the pilot.

#wtable(
  ([Question], [Decision]),
  (
    ([Product], [A patient view]),
    ([Trust types], [All types over time; acute first; the EPR product is the first choice, then the trust type]),
    ([Scope], [Documents first, then a core set; all types over time]),
    ([Control], [Patient-controlled: opt in, grant and revoke, audit, proxy. The trust still withholds exempt content]),
    ([Copy], [Accepted: a thin pilot copy with provenance and an SPR migration path]),
    ([Approach], [Pilot-first; show value in 12 weeks]),
  ),
  (20%, 80%),
  caption: [Decisions recorded for this revision.],
)

The open questions that change the pilot:

+ #strong[What does patient-controlled mean in the consent flow?] One opt-in
  to the copy, or an opt-in per trust? Can the patient hide a sensitive
  category from their own view, or only revoke an organisation? What
  happens to the copy on revocation, and what does a legal hold override?
+ #strong[Which pilot trusts and EPR product?] The selection criteria are in
  @sec-phases. The product choice matters more than the trust choice.
+ #strong[Who owns and operates the pilot copy?] NHS England, a trust, a
  supplier or a joint arrangement. The answer decides the controller map,
  the DPIA and the liability.
+ #strong[What is the legal basis for the copy?] Public task, consent, or a
  other statutory basis. The answer decides what the patient can revoke
  and what the copy can hold.
+ #strong[What is the pilot budget and duration?] A 12-week pilot needs a
  team, a trust-side adapter and a copy environment. The budget decides
  the number of trusts and the scope.
+ #strong[What is the clinical safety sign-off route?] Who is the deploying
  organisation, which standards apply, and who signs the hazard log.
+ #strong[What is the success threshold?] The targets in @sec-phases are
  proposals. Confirm or change them before the pilot starts.
+ #strong[What is the migration path to the SPR?] The copy schema,
  provenance fields and deletion route should be the SPR's, or mapped to
  them.
+ #strong[What is out of scope for the pilot?] Imaging, social care, private
  care and write paths are the obvious exclusions. Confirm them.
+ #strong[England only, or the UK?] The NHS App is England and the Isle of
  Man. Wales, Scotland and Northern Ireland have their own apps and
  records. A UK-wide feature is four programmes.

= Feedback and next steps <sec-feedback>
This section records the four questions from the review and what the
research note says. The first is a fact; the other three are design
choices.

#wtable(
  ([Question], [What the evidence says], [What it means for the pilot], [Sources]),
  (
    ([Are there any pilots already?], [The research note records one explicit pilot, the NHS App proxy-application pilot. It records no national pilot of a trust-record copy. Adjacent limited rollouts are MyCare.scot's dermatology cohort, the SPR's first maternity and frailty pathways, PKB's 31 trust implementations and the GP Connect Patient Facing APIs with Medicus.], [There is no trust-record copy pilot to join. Use the adjacent rollouts as comparators and avoid duplicating them.], [#cite(<nhsapp-tech-spec>, <govscot-mycare>, <spr-factsheet>, <pkb-1in6>, <gpconnect-pfs>)]),
    ([Can we use PKB?], [PKB reports 8 million registered patients, one in six adults, 31 trust implementations, integration into the NHS App and NHS Wales App, GP data copied through IM1 and patient-entered data. It is paid for by organisations. Coverage is trust by trust, and most registered patients do not log in.], [Use PKB as a comparator where a pilot trust already uses it. It is not the national copy: it is a separate holder, its coverage is voluntary and it does not read the trust EPR.], [#cite(<pkb-1in6>, <pkb-gp>, <pkb-home>, <techregister-pkb>)]),
    ([Is openEHR relevant?], [Some NHS organisations and vendors deploy openEHR in London and Wales. FHIR is the preferred exchange standard, and UK Core FHIR R4 is mandated by DAPB4020. openEHR is a clinical model and repository, not an exchange API.], [Use FHIR R4 and UK Core at the trust boundary and in the copy. Use openEHR only where a pilot trust already uses it, through an adapter. Do not introduce a second national standard for the pilot.], [#cite(<interopen-fhir-openehr>, <fhi-interop-pathways>, <standards-ukcore>, <dapb4020>)]),
    ([Why not an API on NCRS?], [NCRS stores chargeable status; everything else it shows comes from another service. It is clinician-facing, has no patient route and holds no copy. It does not hold the trust EPR.], [An NCRS API would expose national summaries, not the hospital record. It does not replace the trust-side ingestion or the copy. Reject it as the route to the trust record.], [#cite(<ncrs-service>)]),
  ),
  (18%, 40%, 30%, 12%),
  caption: [The four review questions, the evidence and the implication.],
)

== PKB as a pilot arm
PKB already provides a patient-held record for organisations that have
bought in. It copies GP data through IM1, holds patient-entered data and is
integrated into the App. #cite(<pkb-1in6>, <pkb-gp>) A pilot trust that
already uses PKB can run a comparator arm: same trust, same patients, two
routes. The comparison tests whether the national copy adds coverage,
freshness or patient value over a patient-held record. It does not test the
national ingestion route, because PKB's coverage is voluntary and its
governance is separate.

The decision is whether to run that arm. If a pilot trust already uses PKB,
run it and measure the same success measures; if no pilot trust uses PKB, do
not introduce it for the pilot.

== openEHR as an internal model
openEHR is a clinical data model and repository; FHIR is an exchange format.
The App and the trust boundary should be FHIR R4 and UK Core, because that
is the national standard. The copy could use openEHR internally if a pilot
trust or shared care record already does, but that adds a mapping layer and
a second skill set. The pilot's core set is small enough for FHIR resources.
#cite(<interopen-fhir-openehr>, <fhi-interop-pathways>, <standards-ukcore>)

The decision is whether any pilot site uses openEHR. If one does, map it to
FHIR at the adapter; if none does, do not introduce it.

== Why not an API on NCRS
NCRS is a clinician-facing portal. It stores chargeable status; everything
else it shows comes from another service; it has no patient route and holds
no copy. It does not hold the trust's EPR. #cite(<ncrs-service>) An API on
NCRS would expose the national summaries it already shows, not the hospital
record. It would add a patient route to a clinician tool and still need the
trust-side source.

NCRS could be a route for national summaries, but the App already reads PDS
and EPS, and the SCR has no patient route. That is a separate feature, not
the hospital record.

== Next steps
+ Pick the pilot EPR product and the three to five trusts, using the
  criteria in @sec-phases.
+ Decide who owns and operates the copy, and on what legal basis.
+ Decide whether the copy is opt-in or default-on with opt-out.
+ Decide whether to run a PKB comparator arm.
+ Confirm the success measures and the 12-week date.
+ Confirm England-only or UK scope.

= Gaps in this note <sec-gaps-note>
This note is an architecture proposal. It has not been verified as a
programme design. It does not know the following, and says so rather than
guessing. The most consequential gaps are the ingestion capability and its
price, the legal basis and controller status of the copy, and the cost and
success evidence. Each needs discovery before a design choice.

#wtable(
  ([Gap], [Why it matters], [How to close it]),
  (
    ([Ingestion capability], [The adapter design and the cost per trust depend on what each product exposes], [Ask the suppliers and the trusts; run a technical discovery]),
    ([EPR contract terms and interface pricing], [The commercial model and the mandate depend on them], [Read the contracts; ask the framework team]),
    ([NHS login account retention], [The App's identity copy and the deletion route depend on it], [Ask NHS login; read the privacy notice]),
    ([A trust-side identity linkage], [Fraud and coercion risk depend on it], [Design a pilot; test with patients and trusts]),
    ([Source data quality and NHS number coverage], [A trust that cannot verify the NHS number cannot feed the copy], [Measure the exception rate in discovery]),
    ([The legal basis and controller status of the copy], [The DPIA, the patient's rights and the liability depend on it], [Obtain legal advice; map each flow]),
    ([Copy retention and deletion], [The copy's retention, revocation and legal hold decide the DPIA and patient trust], [Write the retention test; obtain legal advice]),
    ([Patient consent and revocation], [The patient-controlled model depends on a consent flow and a deletion route], [Design with patients; obtain legal advice]),
    ([Pilot trust and product], [The pilot cannot start without a willing trust and a product with a documented interface], [Use the selection criteria in @sec-phases]),
    ([The section 250 route and timeline], [A mandate by standard is the most durable route], [Ask DHSC and the Data Alliance Partnership Board]),
    ([Costs, benefits and patient demand], [The business case and the priority depend on them], [A pilot with a control group]),
    ([Social care, private care and imaging], [These are separate gaps with separate holders], [A separate note; the research note does not cover them]),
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
    ([Routes and retention], [Stores, copies, indexes, transfers, portals and transactions; Routine activities], [#cite(<nrl-service>, <pca-how>, <mesh-service>, <toc-discharge-standard>)]),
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
