// Research note on patient record data in the NHS.
// Formatting: theme.typ. Bibliography: refs.yml. Large tables: data/*.csv.

#import "theme.typ": *
#import "figs/fig-app.typ": fig as fig-app
#import "figs/fig-prescription.typ": fig as fig-prescription
#import "figs/fig-booking.typ": fig as fig-booking
#import "figs/fig-plumbing.typ": fig as fig-plumbing
#import "figs/fig-counts.typ": fig as fig-counts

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
  author: "TCC",
  date: stamp.display("[day padding:none] [month repr:long] [year]"),
  about: [
    #block(above: 0pt, below: 0.9em, width: 100%)[
      #align(center)[
        #set text(font: sans, size: 14pt, weight: "bold")
        About
      ]
    ]
    This document addresses the following questions:

    + What is in the NHS App, and where does the data come from?
    + What rights do patients have to see their data?
    + What are the major systems holding patient records today?
    + How many systems are there? Products? Instances?
    + How does data move between them, and where are the copies kept?
    + What are the differences among the devolved nations?
    + What are the obligations of the providers?
    + What are the relevant standards?
    + What are the recent and current initiatives?

    Health and social care is devolved; access law is UK-wide, but the
    systems are not. England is covered in the most detail.
  ],
)

= The NHS App <sec-app>
The NHS App holds no clinical record of its own. It renders data from
other systems behind an NHS login, reading GP systems
directly and national services hosted on the Spine, and it keeps only
the messages sent to it. Patients see a subset of their record.

Their trust and their practice decide what a patient sees. In April 2026
every acute and specialist acute trust in England --- 134 of 134 --- was
connected to the App for referrals and appointments, and 149 trusts were
live with some feature, 14 of them mental health trusts. Trusts choose
whether to provide letters and questionnaires in the App, and the
NHS website states that some healthcare providers do not share hospital
documents and questionnaires in the App.
#cite(<nhsapp-ra-newsletter-apr26>, <nhsapp-documents>) The
newsletter page was last edited on 24 September 2026 and gives no date
for its dashboard.

== NHS login
The App authenticates through #strong[NHS login], which "provides
patients and the public with a simple, secure and re-usable way to
access multiple digital health and care services". #cite(<nhs-login>)
16.7 million people used the App in England in September 2026, 24% more
than in the same month a year before. #cite(<nhsapp-stats>) It is
not the only route in. Patients who cannot use it --- no smartphone, no
email address, or failing online identity proofing --- fall back on the
rights in @sec-rights.

== Proxy access
GP practices can grant #strong[family and carer access], also known as
proxy access. A parent, family member or carer "may be able to add
someone to your NHS App" to order prescriptions, book appointments or
view all or part of the GP health record, but "you and the other
person need to be registered at the same GP surgery".
#cite(<nhsuk-proxy-access>, <nhsuk-carer-access>) Like the rest of digital access, proxy
access is arranged practice by practice; there is no equivalent for
trust records.

== Primary care
#datatable("data/nhsapp.csv", (25%, 75%),
  caption: [Sections of the GP record visible in the NHS App. #cite(<gp-records-app>)])

Access covers entries added since the practice switched the feature on,
not the historic record. NHS England Digital states that this applies to
"future (prospective) record entries and not historic data", and
practices choose what patients can see and how far back they can see it.
#cite(<gp-records-app>) A patient who wants more requests the detailed
coded record, which the practice also controls, down to the date range and
the level of detail. #cite(<nhsapp-tech-spec>)

The record itself comes from the practice's clinical system, EMIS Web or
SystmOne, which together cover about 99% of the market.
#cite(<bjgp-ehr-market>, <dhn-vision-scotland>) That share has risen from 73% in 2011 as competitors
were squeezed out, and Vision, from INPS (a Cegedim subsidiary that
OneAdvanced bought in 2025), once the third major system,
was down to nine practices (0.1% of the total) by 2024.
#cite(<bjgp-ehr-market>)

The App reads that record through #strong[IM1], #emph[Interface
Mechanism 1]: the supplier's own interface into its system, specified
under the Digital Care Services framework that replaced GP Systems of
Choice (GPSoC) in 2020. There is no single national endpoint. Each
supplier publishes its own, a consumer application pairs with each one
separately, and each practice authorises the pairing locally, which
is why access is arranged practice by practice. Practices on Medicus ---
the first new entrant, approved in June 2025 --- are served through the
GP Connect Patient Facing APIs instead, which NHS England restricts to
new market entrants and which are "in use with the NHS App as the
consumer".
#cite(<nhsapp-tech-spec>, <gpconnect-pfs>, <im1-standards>, <im1-mechanisms>, <nhse-medicus>)

== Secondary care
#datatable("data/hospital.csv", (20%, 38%, 19%, 23%),
  caption: [Hospital and specialist data available in the App, and where
  the copy sits. #cite(<nhsapp-documents>, <nhsapp-appointments>,
  <pca-how>, <icb-westnorthlondon>, <glos-portal>)])

Appointments and referrals come from the e-Referral Service (e-RS) and
the Patient Care Aggregator (PCA), which asks the trust's booking
system, merges the answers and keeps none of them. Waiting-list
positions and estimated waits come from a national store built from
trusts' statutory returns, so those are a copy rather than a query.
Letters and questionnaires work the same way. The aggregator returns a
flag and a link, and the App opens the trust's portal, where the letter
sits. The hospital's record itself never appears in the App.
#cite(<pca-how>, <wayfinder-spec>, <nhsapp-documents>)

== National data (the Spine)
The Spine "provides a hosting platform for critical national services,
including: Electronic Prescription Service (EPS), Personal Demographics
Service (PDS), GP Connect, National Care Records Service (NCRS), Summary
Care Record (SCR)". #cite(<nhs-spine>)

PDS, the SCR and NCRS are described below. EPS and GP Connect carry
prescriptions and GP records, and appear in @sec-plumbing. MESH is the file
transport underneath the other services.

#strong[PDS.] The national demographics index, holding the NHS Number and
the identity other systems key on. #cite(<pds-service>)

#strong[SCR.] "A national database that holds electronic records of important
patient information such as current medication, allergies and details of any
previous bad reactions to medicines, created from GP medical records",
visible "by authorised staff involved in the patient's direct care". Over 96%
of people in England have one, and a patient can decline one by returning a
form to the practice. #cite(<scr-service>, <scr-viewing>)

#strong[NCRS.] It "provides a quick, secure and free to use way for health and
care workers to access national patient information".
#cite(<ncrs-service>)

#strong[MESH.] Message Exchange for Social Care and Health carries files
between the other services. NHS England Digital reports about 22,000
active mailboxes in a month and 30 to 60 million messages a month. It
is the mechanism by which a discharge summary reaches a practice.
#cite(<mesh-service>, <toc-discharge-standard>)

== Use cases and patterns <sec-app-sources>
#datatable("data/appsources.csv", (17%, 27%, 13%, 11%, 32%),
  caption: [Use cases in the NHS App, with the pattern each one follows and
  whether it reads or writes. #cite(<nhsapp-tech-spec>, <nhsapp-documents>,
  <pca-how>)])

#tablenote[The slots come from the aggregator. The booking itself is a
  write: IM1's Patient suite carries booking as well as repeat requests and
  document filing. #cite(<im1-standards>)]

NHS England's specification lists three integration patterns for the
App's twenty-odd integrations. This note splits the API pattern by which
organisation holds the interface, which gives five patterns, drawn in
@fig-patterns on #ref(<fig-patterns>, form: "page").

- #strong[National API.] The App calls the NHS API platform, which calls
  the producer, with the NHS login ID token as the claim, and formats the
  answer for the screen.
- #strong[Supplier interface.] The GP record, its documents and test
  results, and the repeat request go through IM1 to the practice's system,
  with the NHS login credentials handed over.
- #strong[Aggregator.] The Patient Care Aggregator asks the e-Referral
  Service and the trust's booking system, merges the answers and keeps none
  of them.
- #strong[Embedded web application.] The App frames another
  organisation's site and signs the patient in once through NHS login. The
  data never passes through the App.
- #strong[Link out.] The App opens a browser window.

Most screens are the last two kinds. Health information, service search,
111, online consultation, vaccination booking, the national data
opt-out, Be Part of Research, the proxy-application pilot and the
Digital Health Check are other people's web pages, embedded or opened in
a browser. Only the first three patterns put NHS data on a screen the
App controls.

The SCR and NCRS are clinician-facing and have no patient route, so a
medication list in the App came from the practice's system rather than
from the national summary. The Federated Data Platform appears only as a
destination. The App sends anonymised analytics to it.
#cite(<nhsapp-tech-spec>)

#figure(fig-app, caption: [Patterns of exchange between the NHS App and
  the organisations behind it.]) <fig-patterns>

== App architecture <sec-app-built>
NHS England runs the App as one of the National Digital Channels.
#cite(<nhsapp-tech-spec>) The Department of Health and Social Care
announced the App in July 2018. NHS Digital and NHS England developed it,
and Kainos worked on design and delivery from 2017, through the beta and
after launch. #cite(<dhhs-nhsapp-2018>, <kainos-nhsapp>)

The iOS and Android apps are native shells around a web application. The
web layer holds the business logic, and the native shell supplies
biometrics, notifications, file storage, the calendar, and the camera
used at registration. The same web layer serves a browser, so the App
runs on a desktop, with some features mobile only.
#cite(<nhsapp-tech-spec>)

The service runs on Microsoft Azure in two UK regions, mostly on Azure
Kubernetes Service, with serverless components for the rest. Traffic
arrives through Akamai and a Kona web application firewall, and Azure
Traffic Manager. Capacity is added and removed as load changes.
#cite(<nhsapp-tech-spec>)

Login hands off to NHS login over OAuth. #cite(<nhsapp-tech-spec>)
Registration checks a passport or driving licence and a liveness test
through iProov. Accounts are proofed to p0, p5 or p9. p5 proves identity
from answers to questions; p9 proves it by matching the person to the
photo on their document. The App accepts
p5 and p9, and calls IM1 to check GP linkage details, which lifts an
account to p9. #cite(<nhsapp-tech-spec>)

NHS England counts three integration patterns: API, responsive web and
link out. #cite(<nhsapp-tech-spec>) The matrix in @sec-app-sources splits
the API pattern by which organisation holds the interface. Most APIs are reached through the NHS
API management platform, which handles authentication with NHS login,
and third-party services send messages through the NHS App API, which is
how NHS Notify reaches the App. #cite(<nhsapp-tech-spec>, <nhsapp-api>)

== Limits of the App <sec-app-limits>
#strong[Hospital records.] The App does not show them. A letter or a
questionnaire appears only when the trust publishes it, and then as a link
to the trust's portal; the document stays there.
#cite(<nhsapp-documents>, <nhse-epr-integration>)

#strong[The older GP record.] The App shows entries added after the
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
vaccination bookings in September 2026. NHS England has published no
reason. #cite(<nhsapp-release-notes>)

== Release history <sec-app-history>
The App was in private beta by September 2018 and in the Apple and
Google stores in December 2018. #cite(<kainos-nhsapp>) NHS England began
the public rollout on 23 January 2019, with most practices live between
April and June and all of them by 1 July 2019.
#cite(<nhse-app-rollout>)

By December 2023, its fifth anniversary, 33.6 million people had
registered, and 25.8 million logged in in November 2023.
#cite(<nhse-app-five-years>)

NHS England's release notes list 113 releases between 10 January 2023,
version 2.26, and 7 December 2026, version 4.88. Thirty-seven of them fall
in 2026, about one a week. Most fix bugs, change wording, or widen accessibility; features
arrive between them. #cite(<nhsapp-release-notes>)

In October 2026 the App had 39.6 million registered users, 101.8 million
login sessions, and 8.0 million repeat prescription orders.
#cite(<nhsapp-stats-oct26>)

= Patients' rights to access their data <sec-rights>
The right of access is a right to a copy on request. It is held against
each organisation separately rather than against the NHS as a whole. It
is subject to exemptions, and it does not amount to continuous digital
access. #cite(<sar-patients>, <ico-health-info>)

#strong[Legal right.] "You have a legal right to ask for a copy of the
personal information a health or care organisation holds on you."
#cite(<sar-patients>)

#strong[Legal basis.] The right derives from the UK General Data
Protection Regulation (UK GDPR), Article 15, and the Data Protection Act
2018. #cite(<sar-nhsengland>, <ico-health-info>)

#strong[Practical terms.] Access is in most cases free, must be answered
within one month of receipt, and can be extended by up to two further
months for complex requests. #cite(<ico-guide-subject-access>) Since
5 February 2026 the one-month period has paused while a controller
awaits clarification of the request. #cite(<duaa-s76>)

#strong[Exemptions.] The Information Commissioner's Office (ICO)
recognises an exemption where disclosure "would likely cause serious
harm to the physical or mental health of any person". This is the
#strong[serious harm test], available only to health professionals or to
those under their direction. There are further rules on third-party
information such as family members, on information processed by a court,
and on information given in the expectation that it would not be
disclosed. #cite(<ico-health-info>)

#strong[The Data (Use and Access) Act 2025.] The Act inserted Article
15(1A) into the UK GDPR, so a search must be "based on a reasonable and
proportionate search". It added a legal professional privilege exemption
to the law enforcement provisions of the Data Protection Act 2018
(section 45A); the UK GDPR right of access already excluded privileged
material under paragraph 19 of Schedule 2 to that Act. #cite(<duaa-s78>,
<duaa-s79>, <dpa-sch2-p19>)

#strong[Other rights.] Access is Article 15 of UK GDPR. The remaining
individual rights --- rectification of inaccurate data (Article 16),
erasure (Article 17), restriction (Article 18), portability (Article 20)
and objection (Article 21) --- are owed by the same controllers.
#cite(<ico-individual-rights>) A patient corrects an error by identifying
which system holds it and asking that organisation, not "the NHS". The
rights regime matches the fragmented storage described in @sec-systems.

== Automatic online access
GP practices must give patients online access to new record information
under #strong[regulation 71ZA] of the National Health Service (General
Medical Services Contracts) Regulations 2015, inserted in 2020 and
substituted in 2023. #cite(<reg71za-legislation>, <si-2023-449>,
<nhsengland-online-access>)

Historic GP entries are not covered, and a patient obtains them with a
subject access request. #cite(<nhsengland-online-access>,
<nhsdigital-nhsapp-access>)

Each trust decides which parts of a record to show (@sec-app).

The House of Commons Library describes the position as legal rights plus
"plans to improve data sharing in the NHS in England", not yet
implemented. #cite(<commons-sn07103>)

= Major systems holding patient data today <sec-systems>
== The NPfIT inheritance
The National Programme for IT (NPfIT), launched in 2002, was "designed
to reform the way that the NHS in England uses information" through centrally
specified systems bought under a small number of large contracts.
#cite(<pac-npfit>) It was dismantled in 2011 having cost £9.8
billion, and has been described as "the biggest IT failure ever seen".
#cite(<nao-npfit>, <guardian-npfit>) The programme's electronic patient
record (EPR) products are still in use. Lorenzo, an NPfIT-era product
described as "much-delayed" by the Guardian in 2008, remains in eight
trusts (@sec-epr-table).
#cite(<guardian-lorenzo>) The national initiatives described later sit
above existing systems rather than replacing them.

== National platforms
#datatable("data/platforms.csv", (17%, 37%, 16%, 30%),
  caption: [National platforms holding patient data in England, Wales and the
  Isle of Man. #cite(<nhs-spine>, <dhn-datacentres>, <fdp-award>)])

== Primary care
#datatable("data/primary.csv", (15%, 31%, 15%, 39%),
  caption: [Clinical systems used by GP practices in England.
  #cite(<gponline-medicus>, <gponline-duopoly>, <tpp-uk-figures>,
  <gponline-optum-emis>, <dhn-vision-scotland>)])

The EMIS and SystmOne instances hold longitudinal records for most of
the population; the trusts hold episodic records. GP data is also the
only category that practices must open to patients without being asked
(reg 71ZA).

== Secondary care <sec-epr-table>
#datatable("data/epr.csv", (13%, 12%, 6%, 16%, 53%), aligns: (col, _) => if col == 2 { right } else { left },
  caption: [EPR products in use across about 200 English trusts (209 rows in
  the 6B table), by count, type and
  vintage. #cite(<techregister-epr-list>, <epr-list-6b>, <dhn-dedalus-orbis>, <guardian-lorenzo>, <hansard-nhs-ict>, <fhi-dedalus>, <dhn-gosh-epic>, <dhn-cambridge-epic>)])
#tablenote[Counts and type bands are derived from 6B's published table,
which lists 209 trusts --- its text gives "all 214" --- and includes two
trusts recorded with no EPR.]

== Moving and keeping health records
GP records move with the patient. When a patient changes practice, GP2GP
--- "part of the Spine secure messaging platform" --- "allows healthcare
workers to transfer patients' electronic health records securely and
quickly between their old and new practices", and the GP contract
"requires practices to use the GP2GP facility for the transfer of
patient records between practices". #cite(<gp2gp>,
<nhsengland-gp2gp-contract>) GP2GP is not used where both practices use
SystmOne. #cite(<gp2gp>)

No national service transfers a hospital record between trusts. A
trust's record stays in
its own EPR, one per trust (@sec-epr-table), and a second trust treating
the same patient builds its own. Exchange between trusts is limited to the
discharge summary, which the NHS Standard Contract requires the trust to send to
the GP (@sec-pipes), and, under the EPR integration programme, document
pointers that let a clinician ask where a record is instead of receiving
a copy. #cite(<toc-discharge-standard>, <nhse-epr-integration>)

The Records Management Code of Practice sets retention. GP records
of living patients are under "continual retention" and kept for ten
years after death, while adult hospital records not covered by another
section of the schedule are kept for at least eight years and children's
records until the patient's 25th or 26th
birthday. #cite(<records-retention>)

== Other categories of system
The 6B register tracks nineteen further categories of system for each
trust, from
patient administration systems and diagnostic order communications to
electronic document management and e-rostering; @sec-categories lists them with their
abbreviations expanded. One of them is patient portals (@sec-phr). GP
practices
separately run document management, digital triage and patient
communication tools.
#cite(<techregister>, <techregister-expansion>)

== Shared care records
Shared care records give clinicians a regional view of a patient's care.
"Responsibility for delivering shared care records sits with local
Integrated Care Boards", and unlike the SCR, which "is created from GP
medical records only", a shared care record "brings together data from
the various sources involved in an individual's care".
#cite(<nhsengland-sharedcare>) But "they only work at a regional level
and do not connect nationally, and they do not give patients direct
access to their own information". #cite(<spr-factsheet>,
<fhi-epr-snapshot>)

= Counts of systems, products and instances
== Instances
NHS England reports that the Spine joins "over 44,000 healthcare IT
systems in 26,000 organisations" across England, Wales and the Isle of
Man; the Spine Portal page gives the same two numbers for England alone.
#cite(<nhs-spine>, <spine-portal>) Nothing published defines what counts
as a "system" or lists the organisations.

When the Spine was taken in-house in 2016 it was "the infrastructure
that connects more than 28,000 healthcare IT systems" across 21,000
organisations, carrying 6 billion messages a year.
#cite(<ukauthority-spine-2016>) It passed 1 billion messages in a month
for the first time in October 2018, #cite(<ukauthority-spine-2018>) and
by 2023 it was "handling more than 1.3 billion electronic messages a
month" with 26,000 organisations connected. NHS England Digital's MESH page reports about 22,000 active
mailboxes in a month and 30 to 60 million messages a month.
#cite(<mesh-service>) The system count has grown by half again since 2016 (28,000 to 44,000), and
message volume more than doubled. #cite(<spine-futures>)

Those systems comprise roughly 6,215 practice-level instances, 209--214
trust-level EPR instances, and further community, mental health,
ambulance, hospice, dentistry and optometry systems. Systems without a
Spine connection, including local departmental tools, spreadsheets,
imaging archives and rota systems, are not counted in these figures.

England had 10,388 community pharmacies open at 31 March 2026 --- each
one a Spine-connected organisation, since 97% of the 1.16 billion items
pharmacies dispensed arrived through the Electronic Prescription
Service. #cite(<nhsbsa-gphs>) Practices (6,215), pharmacies (~10,400)
and trusts (209--214) account for roughly 17,000 of the 26,000
organisations. On the system side, the trusts' ~nineteen further
categories per trust add a few thousand instances on top of the EPRs, so
practices, pharmacies and trusts together can carry roughly half of the
44,000. The rest belongs to community, mental health, ambulance,
hospice, dentistry, optometry and social care organisations, for which
no equivalent published counts exist.

The same concentration holds inside single organisations. Manchester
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
England has about 6,215 GP practices. "Around three in five … currently
use EMIS IT systems, while around two in five use TPP (SystmOne)", so
about 60% of practices use EMIS Web and about 40% SystmOne. Vision's
nine remaining practices (0.1% of the total) sit outside those shares.
#cite(<gponline-medicus>, <bjgp-ehr-market>)

A strategic adviser at the Department of Health and Social Care called
"the duopoly of SystmOne and EMIS … unfit for purpose … a barrier to
change".
#cite(<gponline-duopoly>, <bjgp-ehr-market>)

The first new entrant in what NHS England called "the first shake-up of
the GP IT market in quarter of a century", Medicus Health, was approved
in June 2025 and then ran at four sites covering 42,000 patients.
#cite(<gponline-medicus>)

== Secondary care
- About 209--214 EPR instances, typically one per trust, drawn from 31
  named systems: 24 commercial products and seven bespoke in-house
  builds. @sec-epr-table gives the breakdown by supplier and vintage.
- Largest deployments, as counts of trusts (derived from 6B's table):
  Oracle Health/Cerner 41, Access Rio 26, SystmOne 24, Epic 18, System C
  17, Nervecentre 13, MEDITECH Expanse 11, Altera Sunrise 11, Dedalus
  Lorenzo 8.
- By organisation type: Acute 115, Mental Health 25, Mental
  Health/Community 25, Community 13, Specialist 11, Ambulance 10,
  Integrated Care 5, Children's 3, Women's and Children's 1, Women's 1
  (total 209).

The nine largest are drawn in @fig-counts on #ref(<fig-counts>, form: "page").

#figure(fig-counts, caption: [EPR products by number of English trusts.
  #cite(<techregister-epr-list>, <epr-list-6b>)]) <fig-counts>

6B's Freedom of Information (FOI) and news-derived list covers "all 214
NHS Trusts in England and the Electronic Patient Record (EPR) they have
implemented (as of February 2026)". #cite(<epr-list-6b>)

The figures have limits. 6B calls the list "our best attempt at
gathering data from a mix of Freedom Of Information logs and news
articles" and that it "might not be completely accurate". It lists one
EPR per trust though "Sometimes a NHS Trust will be running multiple
EPRs", and it records the incoming system where a trust has signed a new
contract, so it reflects intention as well as current use.

An FOI to NHS England found 189 of 208 trusts (91%) with an active EPR,
and Future Health Intelligence puts the acute figure at 94%.
#cite(<bbh-foi-epr>, <dhn-94pc>, <fhi-epr-snapshot>)

The trust total varies with source (209, 214, 208, 203) because of
mergers and reconfiguration.

== Community and mental health
SystmOne is used well beyond general practice. TPP claims its systems
assist "more than 300,000 users and 7,800 NHS organisations" and that
SystmOne "makes the 61 million electronic health records stored on our
database securely available across the NHS" --- a central database
comparable in size to the UK population. #cite(<tpp-uk-figures>)

SystmOne held 20 million records in 2011 and about 36 million by
2015. #cite(<dhn-systmone-20m>, <dhn-hester>)

== Distinct products <sec-categories>
The 6B list names 31 distinct systems across English trusts --- 24
commercial products and seven bespoke in-house builds. Beyond the EPR,
the register tracks 19 further product categories per trust, 20 with the EPR.

#termtable("data/categories.csv", (17%, 27%, 56%), what: true,
  caption: [Categories of system tracked per trust in the 6B register.
  #cite(<techregister>, <techregister-expansion>)])

Combining the two gives around a hundred distinct products --- about
twenty categories with four to eight products each --- deployed around
44,000 times across 26,000 organisations. No published count exists.
#cite(<techregister-epr-list>, <techregister>)

== Outages and ransomware attacks
- In August 2022, ransomware at Advanced --- whose products include the
  CareNotes EPR in @sec-epr-table --- took hosted NHS software offline,
  including 111, and data was stolen. #cite(<cw-advanced>)
- On 4 November 2024, an EMIS outage left practices on a system used at
  "more than half of practices across the country" unable to see records
  or book appointments; one GP described "a recurrent issue, with the
  EMIS system going down four or five times in 2024".
  #cite(<gponline-emis-outage>)
- In June 2024, ransomware at Synnovis, a pathology provider co-owned
  by Guy's and St Thomas' and King's College Hospital trusts, disrupted
  blood testing across south-east London and postponed thousands of
  appointments and procedures across the affected trusts.
    #cite(<nhsengland-synnovis>)


= Stores, copies, indexes, transfers and portals <sec-plumbing>
#strong[System responsibilities:] a store holds the record, a copy
holds some of it nationally, an index knows where it is, a transfer
mechanism moves it between holders, and a portal shows it to a person.
A transaction keeps one kind of record for itself: a referral in e-RS, a
call and its assessment in 111.

Each system is described once, under its responsibility, on the same
five points: what it #emph[stores], what it #emph[accepts], what it
#emph[serves], the #emph[direction] the data travels in, and whether it
holds a #emph[copy] or a pointer. One appears twice: EPS, because it
leaves a dispense record behind.


== Stores and copies
Two systems hold the record.
#datatable("data/stores.csv", (14%, 40%, 14%, 18%, 14%),
  caption: [Location and retention of GP records.
  #cite(<records-retention>, <gponline-medicus>, <tpp-uk-figures>)])

#strong[EMIS Web.] #emph[Stores] the longitudinal GP record for about
about 60% of practices, covering
consultations, coded entries, test results, documents and appointments.
#emph[Accepts] entries from practice staff; transfers by GP2GP when a
patient changes practice; letters and discharge summaries arriving over
MESH; pathology results; repeat-prescription requests sent from the App.
#emph[Serves] the App through IM1, the SCR by upload, GP Connect,
e-RS and MESH. #emph[Direction] both. #emph[Copy] none beyond itself: it
is the system of record, and everything else here derives from it or
points at it. #cite(<gponline-medicus>, <nhsapp-tech-spec>)

#strong[SystmOne.] #emph[Stores] the same, in one shared database rather
than a server per practice. TPP puts it at "61 million electronic health
records", "more than 300,000 users and 7,800 NHS organisations"; it
covers about 40% of practices, 24 trusts, and much
community and mental health care. #emph[Accepts] as EMIS Web.
#emph[Serves] as EMIS Web, the App reading through IM1. #emph[Direction]
both. #emph[Copy] none beyond itself: the system of record.
#cite(<tpp-uk-figures>, <gponline-medicus>, <nhsapp-tech-spec>)

Three national services hold copies of parts of it.
#datatable("data/copies.csv", (16%, 34%, 20%, 18%, 12%),
  caption: [National services that hold part of the record.
  #cite(<scr-service>, <eps-service>, <nhsapp-messaging-privacy>)])

#strong[SCR.] #emph[Stores] a national copy of the parts of the GP record
a clinician may need in a hurry (current medication, allergies and
adverse reactions, plus additional information where the patient has
agreed). Over 96% of people in England have one and a patient may opt
out.
#emph[Accepts] from GP clinical systems, by automatic upload.
#emph[Serves] clinicians in direct care, through NCRS, trust portals, 111
and out-of-hours services. #emph[Direction] push in, pull out.
#emph[Copy] yes: a summary of GP data held nationally by NHS England,
which decides its controller status case by case (@sec-obligations).
#cite(<scr-service>, <scr-viewing>)

The dispense record is described with the transfer mechanisms in
@sec-pipes.

== Indexes
#datatable("data/indexes.csv", (12%, 40%, 24%, 24%),
  caption: [Index pointers and exclusions.
  #cite(<pds-service>, <pca-how>, <wayfinder-spec>, <nrl-service>)])

#strong[PDS.] #emph[Stores] demographics and nothing clinical: NHS
number, name, address, date of birth, contact details, registered GP and
nominated pharmacy, across 80 million records, 60 million of them for
people currently registered with a GP. #emph[Accepts] registrations and
amendments from practices and trusts, and bulk extracts over PDS MESH.
#emph[Serves] every other system here, the App and the NHS account.
#emph[Direction] in by push, out by pull. #emph[Copy] yes, of
demographics only. It is the national index and the only national
identifier. It has no user interface and no record of care.
#cite(<pds-service>)

#strong[PCA.] #emph[Stores] record locators, which say which booking
system knows which NHS number so that it can ask only the relevant ones.
Appointments, referrals, documents and questionnaires are recorded as
#emph[transient] in NHS England's specification for the service, so they
pass through and are not kept. #emph[Accepts] from the e-Referral
Service and from trust booking systems and patient portals.
#emph[Serves] the NHS App and nothing else --- "the patient-facing
Patient Care Aggregator API can only be used by our own NHS App".
#emph[Direction] pull on request, push for locators and notifications.
#emph[Copy] no: an index of locators. #cite(<pca-how>, <wayfinder-spec>)
One lookup runs as @fig-booking on #ref(<fig-booking>, form: "page").

#figure(fig-booking, caption: [An appointment lookup through the Patient
  Care Aggregator, which asks, merges and keeps nothing. #cite(<pca-how>,
  <wayfinder-spec>)]) <fig-booking>

A second index is being built for documents. #strong[NRL.] #emph[Stores]
a DocumentReference for each shared document --- what it is, who holds
it and how to fetch it. #emph[Accepts] pointers that provider
organisations publish, including a trust's document pointers under the
EPR integration programme, sent through the Booking and Referral
Standard instead of a copy of the document. #emph[Serves] consumers that
search by NHS number, so that a clinician can ask what exists without
the content moving.
#emph[Direction] push in from the provider, pull for the consumer.
#emph[Copy] none: a pointer. #cite(<nrl-service>, <nhse-epr-integration>)

== Transfer mechanisms <sec-pipes>
#datatable("data/pipes.csv", (14%, 30%, 18%, 22%, 16%),
  caption: [Transfer mechanisms, their contents and retention.
  #cite(<im1-standards>, <mesh-service>, <gpconnect-pfs>, <eps-service>)])

#strong[IM1.] #emph[Stores] nothing; it is the supplier's own interface into
the system that does. #emph[Accepts] requests from a consumer
application that has paired with that supplier and been assured --- the
Pairing Integration Pack is supplier-specific, and the practice
authorises the pairing locally. #emph[Serves] patient-facing
applications through its Patient suite, and practice-side products
through Transaction and Bulk; EMIS adds a Partner API. #emph[Direction]
pull, with write paths in the Patient and Transaction suites ---
booking, repeat requests, filing a document. #emph[Copy] none: the
Patient API "cannot be used by the consuming system to view, retain,
cache, analyse, process, or store any of the data displayed to the
user". #cite(<im1-standards>, <im1-mechanisms>)

#strong[GP Connect.] #emph[Stores] nothing. It is the national counterpart
to IM1: a set of APIs and a mediation service in front of the same
practice system, so that a consumer integrates once rather than once per
supplier. #emph[Accepts] requests from approved consumers. #emph[Serves]
clinicians, through Access Record, and patients, through the Patient
Facing APIs used by the App. #emph[Direction] pull, except for Send
Document, which pushes a PDF the other way into the practice.
#emph[Copy] none: the response is assembled from the practice's own
system at the time of the call. #cite(<nhsdigital-gpconnect>, <gpconnect-how>,
<gpconnect-pfs>, <gpconnect-send-document>)

#strong[MESH.] #emph[Stores] message files in mailboxes until the
recipient collects them (up to 50GB per file, a non-delivery report to
the sender if nothing collects them within five days, and delivery
status the sender can track). #emph[Accepts] any file from any connected
organisation, about 22,000 active mailboxes in a month, moving 30 to
60 million messages a month. #emph[Serves] the same. #emph[Direction] push, store and forward.
#emph[Copy] none. It carries the discharge summary to the practice, the
pathology result back to the GP and the PDS trace. GP2GP uses the HL7
V3 message format on the Spine secure messaging platform.
#cite(<mesh-service>, <pds-mesh-api>, <gp2gp-hl7v3>)

The Transfer of Care standard for acute inpatient discharge governs "the
creation and issue of ... discharge documents from acute trusts to GP
Practice systems", and conformance with it "is a requirement of the NHS
Standard Contract, Service Condition 11" for every acute trust and
independent provider of day-case care. #cite(<toc-discharge-standard>)

#strong[EPS.] #emph[Stores] the prescription and its outcome: items,
prescriber, nominated dispenser, dispensing status and the token the
patient presents. NHS England states that it "is not a clinical
prescribing system", only "responsible for managing the workflow of
prescriptions from prescribers to dispensers". #emph[Accepts] from
prescribers in general practice and, increasingly, in hospitals and
community services. #emph[Serves] pharmacy systems, the NHSBSA for
payment, and the App for status and the barcode. #emph[Direction] push
out to the dispenser, pull for status. #emph[Copy] the dispense record,
which persists because payment depends on it; over 95% of prescriptions
in England are electronic. #cite(<eps-service>, <nhsbsa-gphs>)
One prescription runs end to end in @fig-prescription on #ref(<fig-prescription>, form: "page").

#figure(fig-prescription, caption: [A repeat prescription from request to
  collection, and the dispense record that payment depends on.
  #cite(<im1-standards>, <eps-service>, <nhsbsa-gphs>)]) <fig-prescription>

== Portals <sec-portals>
#strong[NCRS.] #emph[Stores] nothing. It gives a clinician "a quick,
secure and free to use way ... to access national patient information"
in a single view. #emph[Accepts] birth notifications and chargeable
status, which it writes to PDS.
#emph[Serves] clinicians in direct care. #emph[Direction] pull.
#emph[Copy] none: a portal. #cite(<ncrs-service>)







== Relevant specifications <sec-interfaces>
Most of these specifications are Fast Healthcare Interoperability
Resources (FHIR) APIs. They are published in three places --- the API
catalogue for interfaces, the Standards Directory for mandated
standards, and programme papers for architecture.

#datatable("data/interfaces.csv", (34%, 44%, 22%), bold-first: false,
  caption: [Specifications behind the systems.
  #cite(<nhsdigital-api-catalogue>, <standards-directory>)])

The Technical Specification for NHS Wayfinder Services, v6.0, approved
on 19 June 2025, sets out the logical architecture, the data exchanged
and the security of the Patient Care Aggregator and its reporting
service. It is marked OFFICIAL and partly redacted, it names its
reviewers by role (cyber security, information governance, legal) and
states, flow by flow, whether data is stored in a database, held in a
cache or transient. The transient flags for the Patient
care Aggregator flows rest on it. #cite(<wayfinder-spec>)

All of these specifications are national. Implementation is mandatory
for some and optional for others. Send Document is "no longer onboarding
suppliers"; the Patient Facing APIs are open to new market entrants
only, which is why they serve Medicus and not the 99% of practices on
IM1; the REST prescription tracker is deprecated in favour of a FHIR
replacement. Suppliers differ in what they have built behind them, and
in who is allowed to connect.
#cite(<gpconnect-send-document>, <gpconnect-pfs>, <eps-tracker-api>)
The six classes are drawn together in @fig-plumbing on #ref(<fig-plumbing>, form: "page").

#figure(fig-plumbing, caption: [Stores, copies, indexes, transfers, portals
  and transactions. #cite(<nhs-spine>, <scr-service>, <eps-service>,
  <pds-service>, <pca-how>, <nrl-service>, <mesh-service>, <ncrs-service>,
  <nhsapp-tech-spec>)]) <fig-plumbing>

= The devolved nations <sec-nations>
The counts above are England's. The other three nations answer the same
fragmentation differently, at a scale where "every practice" and "every
trust" are hundreds of organisations rather than thousands.

#datatable("data/nations.csv", (11%, 10%, 11%, 23%, 23%, 22%),
  caption: [Patient-record arrangements by nation, December 2026.
  #cite(<ons-population>, <phs-gp-lists>, <bma-wales-practices>, <nisra-fps-ni>)])

== Scotland
Scotland has 887 GP practices, and is consolidating them onto a single
clinical system. The 2019 GP IT framework, £65m across three suppliers,
collapsed to one. Microtest and EMIS pulled out, and INPS, whose Vision
was already "the main GP software for Scotland", entered administration
and was bought by OneAdvanced.
#cite(<phs-gp-lists>, <bbc-scotland-vision3>, <dhn-vision-scotland>)
Practices have been migrating to Vision 3 since August 2025; four health
boards had fully moved and about 67% of practices were on it by December
2026. GPs described the system as "not fit for purpose", and one health
board's FOI response showed Vision "may silently replace the original
dosage instruction with its default" on a copied methotrexate
prescription. The British Medical Association (BMA) says it is
"extremely concerned by the level of disruption"; the health secretary
says the system is "performing safely for hundreds of practices in
Scotland" and that reported incidents are falling.
#cite(<bbc-scotland-vision3>)

The
national programmes the Cabinet Secretary described to Parliament are
platform- and data-level --- the National Digital Platform, a National
Clinical Data Store, an Integrated Social Care and Health Record,
regional clinical portals --- plus national summaries. Community
pharmacists "can now access the Emergency Care Summary (ECS) and Key
Information Summary (KIS)", Scotland's analogues of the SCR.
#cite(<sg-epr-letter>)

MyCare.scot, the national "digital front door", launched for a
dermatology cohort in NHS Lanarkshire in December 2025, went nationwide
in April 2026 and reached the app stores in June 2026; the first version
shows medications, allergies and vaccination history, with appointment
booking reported to be years away. #cite(<govscot-mycare>,
<digihealthcare-mycare>, <nursingtimes-mycare>)

== Wales
Wales has 368 GP practices, and since June 2026 every one of them uses
EMIS Web, after 193 practices were migrated from Vision to complete "the
move to a single clinical system across Welsh primary care", with 1.75
million patient records moved. #cite(<bma-wales-sos>, <bma-wales-practices>,
<dhcw-emis-wales>) Digital Health and Care Wales (DHCW) runs the
national services above them. The Welsh Clinical Portal "gives NHS
health professionals in Wales access to patients' digital health records
in one place". #cite(<dhcw-wcp>) The Welsh Nursing Care Record has
standardised nursing documentation since 2021.
#cite(<dhcw-annualreport>)

Wales also uses England's Spine. The Electronic Prescription Service is
live in every community pharmacy in Wales (DHCW, 29 September 2026) and
was targeted for full GP implementation by November 2026. DHCW has
published no confirmation that the target was met.
#cite(<dhcw-eps-pharmacy>, <dhcw-annualreport>) Patients use the NHS Wales App --- DHCW
reports more than three-quarters of a million registered users --- which
authenticates through "NHS login ... provided by NHS England" and shows
the practice's summary care record, medicines and allergies, with fuller
record access where the practice enables it. Patients Know Best (PKB),
the patient-held record of @sec-phr, is integrated into the NHS Wales
App as well as England's. #cite(<dhcw-annualreport>, <nhs-wales-app>,
<nhs-wales-app-help>, <pkb-1in6>)

== Northern Ireland
Northern Ireland replaced its trusts' records rather than connecting
them. The encompass programme, built with Epic, "has created a single
digital care record for every citizen in Northern Ireland"; implemented
first in the South Eastern Trust, it completed region-wide go-live in
May 2025, when "all Health and Social Care Trusts across Northern
Ireland [were] integrated into one digital" record.
#cite(<dhcni-encompass>, <doh-ni-golive>) Primary care is not part of it
--- "Primary Care is not currently using encompass" --- so the 305 GP
practices keep their own systems while hospital and community care run
on one. #cite(<doh-ni-encompass>, <nisra-fps-ni>)

The patient side is My Care, the portal through which almost 300,000
people --- around 15% of the adult population --- "can view medication,
appointments and some test results online". #cite(<doh-ni-encompass>)

== Isle of Man
The Isle of Man explains the odd geography of the Spine. The island runs
no separate national platform. Its GPs run EMIS and its patients use the
NHS App and NHS login, with NHS England Digital's directions recording
the Isle of Man's access to both. #cite(<govim-emis>, <iom-nhsapp>)

= Obligations of technology providers <sec-obligations>
Patients' rights are owed by the #strong[data controller], the NHS body
holding the record, not by the supplier. Suppliers are typically
#strong[processors], and the obligations that reach them do so only
indirectly, through NHS contracts, framework terms and mandated
information standards.

NHS England publishes guidance on identifying controllers and processors
because the distinction decides which party owes the right of access.
#cite(<nhsdigital-controllers>) A supplier processing data on a trust's
instructions is a processor. #cite(<nhsdigital-controllers>)

Standard trust--supplier contracts follow this, with "The Trust acts as
the Data Controller" and the supplier as processor. A patient's Article
15 request therefore goes to the practice or trust. In the typical
processor arrangement the supplier owes the patient no freestanding duty
and is not the one to answer the request, though controller status is
decided case by case, and a supplier processing data for its own
purposes would itself be a controller for that processing.
#cite(<uhnm-dpa>, <nhsdigital-controllers>)

#datatable("data/obligations.csv", (21%, 14%, 37%, 28%),
  caption: [Mechanisms that bind technology suppliers, directly or indirectly.
  #cite(<reg71za-legislation>, <nhsengland-online-access>, <nhsdigital-im1>, <nhsdigital-gpconnect>, <nhs-standard-contract-general>, <nhs-standard-contract-service>, <nhsdigital-dspt>)])

Patient-facing access is a product feature. Each trust decides whether
to offer it. #cite(<icb-westnorthlondon>, <glos-portal>)

Contractual transparency is contested where suppliers hold
national-scale data. NHS England published the Palantir FDP contract at
586 pages long; it "blocks out significant parts of the content,
including most of the information under the heading 'protection of
personal data'".
#cite(<fdp-award>, <dhn-fdp-contract>, <fdp-explainer>)

= Patient data standards <sec-standards>
Many standards are published in a national directory, and several
carry legal force under section 250 of the Health and Social Care Act
2012. The binding core for records is #strong[SNOMED CT]
(Systematized Nomenclature of Medicine Clinical Terms) for clinical
coding, #strong[UK Core FHIR R4] for exchange, #strong[PDS] and the NHS
Number for identity, #strong[dm+d] for medicines, and the
#strong[DSPT] (Data Security and Protection Toolkit) for security. @sec-interfaces covers how those standards travel between systems.

NHS England publishes the #strong[NHS Standards Directory], which lists
standards that "help data work together for users in health and adult
social care within England". Its roughly 90 topics run from access to
records and continuity of care through coding, demographics, messaging
and referrals to security, vaccination and women's health.
#cite(<standards-directory>)

#datatable("data/standards.csv", (22%, 36%, 42%),
  caption: [Main standards relating to patient records.
  #cite(<standards-fhir>, <standards-ukcore>, <dapb4020>, <hl7-fhir-overview>, <nhs-service-standard>, <nhsdigital-info-standards>, <nhsdigital-standards-collections>, <nhsdigital-api-catalogue>, <interopen-fhir-openehr>)])

INTEROPen and the Ripple Foundation state that "Poor interoperability
between health and social care applications remains a critical barrier
to the effective digitisation of health and social care. Whilst HL7 FHIR
is rapidly becoming established as the preferred data exchange standard
in the UK, a number of NHS organisations and vendors are deploying
applications built \[on other approaches\]." A 2023 review in
Future Healthcare Journal records openEHR deployments in London and Wales
alongside FHIR. #cite(<interopen-fhir-openehr>, <fhi-interop-pathways>)

The Health Bill makes "#strong[interoperable by design, so NHS systems
work seamlessly together]" an explicit requirement for the Single
Patient Record (SPR).
#cite(<spr-factsheet>)

= Recent and current initiatives
Several initiatives address the gap in @sec-rights, where access is owed
by each controller separately. Two are national programmes and one is a
patient-held record (@sec-phr). Each sits above the existing records
rather than replacing them.

== Single Patient Record
The SPR will join patient data from existing source systems into one
record, available to clinicians and to patients. The Department of Health and Social Care states: "From
2028, we expect people to start viewing their SPR data through the NHS
App."
#cite(<spr-factsheet>, <spr-nhsengland>, <kingsfund-spr>)

The Health Bill, introduced in May 2026, supplies the statutory
framework. It establishes the purpose of the SPR, to bring patient
information from existing sources together and make it available to
patients and to their providers, and it allows the Secretary of State to
specify in regulations who can and must share data with the record, who
can see it, and how the system is enforced. #cite(<spr-factsheet>) As of
December 2026 the bill has finished its Commons stages and is in Lords
committee. #cite(<commons-cbp11078>, <lords-committee-stage>) The same
bill abolishes NHS England and transfers its functions to the Department
of Health and Social Care and to integrated care boards.
#cite(<lords-bill-brief>, <commons-cbp11078>)

The SPR is to be built on existing EPRs and shared care records rather
than replacing them, delivered through contracts with several suppliers
and no single supplier dominating, and rolled out first along the
maternity and frailty pathways. #cite(<spr-factsheet>)

== Timeline
- By March 2027, clinicians are to have improved access to records for at least
  #strong[80% of patients], by connecting existing shared care records.
- From 2028, patients view a #emph[core set] of their data in the NHS App.
- By 2030, the whole population of England has access to the full range
  of data.
#cite(<spr-factsheet>)

== Federated Data Platform
The FDP is separate from the SPR. It is an operational analytics
platform, awarded to Palantir in December 2023 at
#strong[£182,242,760]. The award notice states that the value is not a
committed amount and could rise to a forecast £330m. The platform connects
operational information across the NHS and does not hold the patient
record.
#cite(<fdp-award>, <fdp-explainer>)

In November 2026 the government announced it would not exercise the
February 2027 break clause, so the contract runs until March 2029 with a
fresh procurement planned from late 2027. At that point 170 trusts had
signed up to the platform and 142 were live. #cite(<hansard-fdp-2026>) The chair of the Commons
Science, Innovation and Technology Committee called the decision "deeply
disappointing" and said it reinforced concerns about "vendor lock-in".
#cite(<cw-fdp-2029>)

== Patient-held records <sec-phr>
The SPR and the FDP aggregate data that organisations hold. A third
category puts the patient at the centre of the aggregation. Patients
Know Best (PKB), a social enterprise "established ... in 2008" by Dr
Mohammad Al-Ubaydli, describes itself as "the world's largest
Personal Health Record (PHR) solution", with 8 million registered
patients, one in six adults across England and Wales, releasing "over
33 million test results every month". In the 6B register's patient-portal category
(@sec-categories), PKB is the second most-used of 29 products, with 31
trust implementations.
#cite(<pkb-1in6>, <techregister-pkb>)

PKB "aggregates data from public and private sector organisations,
medical devices and wearables, alongside patient entered data, all in a
single patient record", and, in PKB's words, "the
unique ability to securely share their data with any individual or
organisation anywhere in the world". #cite(<pkb-1in6>) Since May 2025
anyone aged 16 or over in England can copy their GP data in --- "over 5 million
patients have requested" it --- via the IM1 Patient Facing Services API,
integrated with both EMIS and SystmOne. A PKB record can therefore
combine the GP view with the letters and results of every trust that has
bought in.
#cite(<pkb-1in6>, <pkb-gp>, <pkb-wiki>)

It is free to patients. PKB states: "It is paid for by organisations
such as your hospital, health board or local practice", and the record
is integrated "into the NHS App in England from 2020 and more recently
the NHS Wales App". #cite(<pkb-home>, <pkb-1in6>) The limit is engagement rather than
registration. One in three registered patients logged in at least once
in July 2026, up from a baseline of one in four. PKB also reports that it has "launched
as the single digital patient record for all 20 million citizens of
Lagos State, Nigeria". #cite(<pkb-1in6>)

The difference from the SPR is custody. The SPR will show patients a
view of data that others hold; PKB makes the patient the point of
aggregation and sharing, and has done since before either national
programme existed. It cannot reach the records of organisations that
have not bought in. Coverage remains trust by trust and practice by
practice.

= Summary
England keeps a patient's records in several places. About 6,215 GP
practices hold the longitudinal record on EMIS Web or SystmOne.
#cite(<gponline-medicus>) Each of about 200 trusts holds its own EPR.
#cite(<epr-list-6b>) The Spine services hold a summary of GP data in the
SCR, which over 96% of people in England have, and indexes of
demographics and of document locations. #cite(<scr-service>, <pds-service>,
<nrl-service>) The dispense record holds what was dispensed.
#cite(<eps-service>) Each holder is a separate controller, so a patient
requests, views and corrects each copy separately. #cite(<nhsdigital-controllers>)

The NHS App shows GP entries added since the practice switched on access,
and the appointments, referrals, letters and questionnaires that a
trust publishes. It keeps the messages sent to it and shows no part of
a trust's EPR. #cite(<gp-records-app>, <nhsapp-documents>, <nhsapp-tech-spec>)

Wales moved every practice to EMIS Web in June 2026. #cite(<dhcw-emis-wales>)
Scotland is moving its practices to Vision 3, with about 67% on it by
December 2026. #cite(<bbc-scotland-vision3>) Northern Ireland runs
hospital and community care on one record, encompass, for 1.9 million
people; its GP practices keep their own systems. #cite(<doh-ni-encompass>,
<nisra-fps-ni>) England kept two GP system suppliers and approved a third,
Medicus Health, in June 2025. #cite(<gponline-duopoly>, <nhse-medicus>)

The Single Patient Record will join data from existing systems, with
patients viewing a core set in the App from 2028 and the full range by
2030. #cite(<spr-factsheet>) Until then, Patients Know Best (PKB), with
8 million registered patients, aggregates records for the organisations
that have bought in. #cite(<pkb-1in6>)

= Glossary <sec-glossary>
#heading(level: 2, outlined: false)[All terms]
Every term used in this document, in alphabetical order.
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
    [Bodies that own, operate or regulate a system, a service or a standard.]),
  ("Programmes", "Programme",
    [Work with a start and a finish, run by an organisation.]),
  ("Services", "Service",
    [National functions shared by many organisations and run by a public body; the function outlasts the software that provides it.]),
  ("Systems", "System",
    [Software an organisation buys or builds to hold or show records on its behalf.]),
  ("Interfaces", "Interface",
    [Specifications for how one system asks another for something.]),
  ("Standards", "Standard",
    [Published rules for what a record contains, how it is encoded and how it is kept secure.]),
  ("Terminology", "Terminology",
    [Controlled vocabularies for coding clinical content.]),
  ("Law", "Law",
    [Statutes and regulations that create duties over records.]),
)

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
