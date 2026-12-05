// Research note on patient record data in the NHS.
// Formatting: theme.typ. Bibliography: refs.yml. Large tables: data/*.csv.

#import "theme.typ": *

// The build date is supplied by the Makefile (--input date=YYYY-MM-DD) and
// drives both the title page and the output filename.
#let build-date = sys.inputs.at("date", default: "2026-12-05")
#let stamp = datetime(
  year: int(build-date.slice(0, 4)),
  month: int(build-date.slice(5, 7)),
  day: int(build-date.slice(8, 10)),
)

#show: report.with(
  title: "Research on Patient Record Data in the NHS",
  author: "Timothy Corbett-Clark",
  date: stamp.display("[day padding:none] [month repr:long] [year]"),
)

= The NHS App <sec-app>
The NHS App is a front-end. It holds no patient data itself and renders
data fetched live from other systems (GP systems via GP Connect,
national services on the Spine) behind an NHS login. Patients see a
subset of their record.

== Primary care
NHS England Digital lists the patient-visible sections as:

#datatable("data/nhsapp.csv", (25%, 75%))

Practices must give access to #strong[new] information "as it is added"
--- "This applies to future (prospective) record entries and not
historic data." Practices also "choose what patients can see in their
health record and set how far back patients can view their record."
#cite(<gp-records-app>)

GP records come from each practice's clinical system (EMIS Web or
SystmOne, \~99% of the market), accessed through GP Connect. #cite(<nhs-spine>)

== Secondary care
Hospital and specialist data in the App, and what falls outside it.
#cite(<nhsapp-documents>, <nhsapp-appointments>, <icb-westnorthlondon>, <glos-portal>)

#datatable("data/hospital.csv", (26%, 46%, 28%))

== National data (the Spine)
The Spine "provides a hosting platform for critical national services,
including: Electronic Prescription Service (EPS), Personal Demographics
Service (PDS), GP Connect, National Care Records Service (NCRS), Summary
Care Record (SCR)". #cite(<nhs-spine>)

= Patients' rights to access their data <sec-rights>
The right of access is held against each organisation separately (per
controller), is subject to exemptions, and is a right to a copy on
request rather than to continuous digital access.

#strong[Legal right.] "You have a legal right to ask for a copy of the
personal information a health and care organisation holds about you."
#cite(<sar-patients>)

#strong[Legal basis.] The UK GDPR right of access (Article 15) and the
Data Protection Act 2018. #cite(<sar-nhsengland>, <ico-health-info>)

#strong[Practical terms.] Normally free, one calendar month to respond,
extendable by two further months for complex requests. #cite(<ico-getting-copies>, <ashfords-duaa>)

#strong[Exemptions.] The Information Commissioner's Office (ICO)
confirms an exemption where disclosure "would likely cause serious harm
to the physical or mental health of any person" (the #strong[serious
harm test], only available to health professionals / those under their
direction), plus rules on third-party information (e.g.~family members),
court-processed information, and information given in expectation of
non-disclosure. #cite(<ico-health-info>)

#strong[The Data (Use and Access) Act 2025.] It gave statutory force to
the "reasonable and proportionate" search standard, so controllers are
"not required to conduct an exhaustive search", and created a legal
professional privilege exemption. #cite(<ashfords-duaa>, <govuk-duaa>, <ico-guide-subject-access>)

== Default-on digital access
#strong[GP practices] are contractually required to give patients online
access to #strong[new (prospective)] coded record information, under
#strong[regulation 71ZA] of the GP Contracts Regulations 2015 (inserted
by the 2023 amendment, effective 31 October 2023 and 15 May 2023
triggers). #cite(<reg71za-openleg>, <reg71za-legislation>, <nhsengland-online-access>, <nhsdigital-nhsapp-access>)

#strong[Historic GP entries] are not covered by that default; access
requires a subject access request.

#strong[Hospital records] have no equivalent default-on obligation
identified. Access is ad hoc, trust-by-trust (see @sec-app).

#strong[House of Commons Library researchers] describe the position as
legal rights plus "plans to improve data sharing in the NHS in England":
not yet implemented. #cite(<commons-sn07103>, <commons-cbp10686>)

= Major systems holding patient data today
== National platforms
National systems holding patient data across England, Wales and the Isle
of Man. #cite(<nhs-spine>, <dhn-datacentres>, <dcd-decommission>, <fdp-award>)

#datatable("data/platforms.csv", (17%, 37%, 16%, 30%))

== Primary care
Clinical systems used by GP practices in England. #cite(<gponline-medicus>, <gponline-duopoly>, <tpp-uk-figures>, <techregister-epr-list>)

#datatable("data/primary.csv", (15%, 31%, 15%, 39%))

The EMIS and SystmOne instances hold longitudinal records for most of
the population; the 214 trusts hold episodic records. GP data is the
only category with a contractual default-on route to patients (reg
71ZA).

== Secondary care <sec-epr-table>
EPR products in use across 209 English trusts, by count, type and vintage.
#cite(<techregister-epr-list>, <epr-list-6b>, <dhn-dedalus-orbis>, <guardian-lorenzo>, <hansard-nhs-ict>, <fhi-dedalus>, <dhn-gosh-epic>, <dhn-cambridge-epic>)

#datatable("data/epr.csv", (13%, 12%, 6%, 16%, 53%), aligns: (col, _) => if col == 2 { right } else { left })

== The other \~19 categories per trust
Beyond the EPR, every trust runs around nineteen further categories of
system, from patient administration and diagnostics to document
management and workforce management, itemised in @sec-categories. GP
practices additionally run document management, digital triage and
patient communication tools. #cite(<techregister>, <techregister-expansion>)

== Shared care records
"Some areas of England have made real progress through shared care
records… But they only work at a regional level and do not connect
nationally, and #strong[they do not give patients direct access to their
own information]." #cite(<spr-factsheet>, <fhi-epr-snapshot>)

= How many systems are there?
== Instances
\~44,000 Spine-connected systems overall, comprising \~6,215 practice-level
instances, \~214 trust-level EPR instances, plus
community/MH/ambulance/hospice/dentistry/optometry instances.

"Spine supports the IT infrastructure for health and social care in
England, Wales and Isle of Man, joining together over #strong[44,000
healthcare IT systems in 26,000 organisations]." #cite(<nhs-spine>, <spine-portal>, <service-catalogue>)

Not all systems are connected to Spine: local departmental tools,
spreadsheets, imaging archives and rota systems are excluded, so 44,000
is a floor rather than a total.

Manchester University NHS Foundation Trust had "#strong[over 1000
individual information systems]" across 10 hospitals before its HIVE
EPR, and "None of these health information technology systems had the
full functionality of an integrated electronic patient record".
#cite(<burns-hive>)

Hospitals used "21 separate electronic systems to record patient health
care", according to Imperial College research: systems that "cannot
'talk' to each other". #cite(<bbc-21-systems>)

Staff needed "up to 15 different systems" / logins to do their job
(ordering x-rays, lab results, A&E records, rotas). #cite(<bbc-15-logins>)

== Primary care
#strong[6,215 GP practices] in England. "Around three in five …
currently use EMIS IT systems, while around two in five use TPP
(SystmOne)": approximately #strong[3,700 EMIS instances and 2,500
SystmOne instances]. #cite(<gponline-medicus>)

A DHSC strategic advisor called "the duopoly of SystmOne and EMIS …
unfit for purpose … a barrier to change". #cite(<gponline-duopoly>, <bjgp-ehr-market>)

The first new entrant in "the first shake-up of the GP IT market in
quarter of a century" --- #strong[Medicus Health] --- was approved in
June 2025 and at that point ran at #strong[4 sites / 42,000 patients].
#cite(<gponline-medicus>)

== Secondary care
- #strong[\~209--214 EPR instances], one per trust, drawn from \~36
  products. For the supplier-and-vintage breakdown, see @sec-epr-table.
- Largest deployments, as counts of trusts (derived from 6B's table):
  Oracle Health/Cerner 41, Access Rio 26, SystmOne 24, Epic 18, System C
  17, Nervecentre 13, MEDITECH Expanse 11, Altera Sunrise 11, Dedalus
  Lorenzo 8.
- By organisation type: Acute 115, Mental Health 25, Mental
  Health/Community 25, Community 13, Specialist 11, Ambulance 10,
  Integrated Care 5, Children's 3, Women's and Children's 1, Women's 1
  (total 209).

6B's FOI/news-derived list covers "all #strong[214] NHS Trusts in
England and the Electronic Patient Record (EPR) they have implemented
(as of February 2026)". #cite(<epr-list-6b>)

#strong[Limits of these figures.] 6B self-describes the list as "our
best attempt at gathering data from a mix of Freedom Of Information logs
and news articles, it might not be completely accurate". It also lists
one EPR per trust, though "Sometimes a NHS Trust will be running
multiple EPRs", and it records the incoming system where a trust has
signed a new contract, so it reflects intention as well as current
state.

Cross-check: an FOI to NHS England found #strong[189 of 208 trusts
(91%)] have an active EPR. #cite(<bbh-foi-epr>)

Cross-check: #strong[94% of acute trusts] have an EPR, per Future Health
Intelligence's market snapshot. #cite(<fhi-epr-snapshot>, <dhn-94pc>)

The trust total varies by source (209 / 214 / 208 / 203) because of
mergers and reconfiguration, so any single denominator is approximate.

== Community, mental health, and cross-setting
SystmOne is used beyond general practice: TPP claims "#strong[over 7,000
NHS organisations]" and "#strong[50.2 million] electronic health
records" (about 70% of the UK population), centrally hosted. #cite(<tpp-uk-figures>)

Earlier figures: SystmOne's database held 20m records in 2011 and \~36m
by 2015. #cite(<dhn-systmone-20m>, <dhn-hester>)

== Products vs instances <sec-categories>
Integration work scales with instances, not products.

#strong[\~36 distinct EPR products] are in use across English trusts
(including bespoke in-house builds). Beyond the EPR, the register tracks
#strong[\~20 product categories] per trust:
- #strong[EPR] --- electronic patient record
- #strong[PAS] --- patient administration system
- #strong[TIE] --- trust integration engine
- #strong[ePMA] --- electronic prescribing and medicines administration
- #strong[MIS] --- maternity information system
- #strong[LIMS] --- laboratory information management system
- #strong[RIS] --- radiology information system
- #strong[PACS] --- picture archiving and communication system
- #strong[ED / urgent care] --- emergency department system
- #strong[Patient portal]
- #strong[Data analytics platform]
- #strong[IAM] --- identity and access management
- #strong[EDMS] --- electronic document management system
- #strong[AVT] --- ambient voice technology
- #strong[Virtual ward / remote patient monitoring]
- #strong[TMS] --- theatre management system
- #strong[E-rostering and clinical workforce]
- #strong[Clinical decision support]
- #strong[Diagnostic order communications]
- #strong[Ophthalmology EPR] --- ophthalmology electronic patient record
Combining the two gives an order-of-magnitude estimate of #strong[a few
hundred distinct products] (≈20 categories × 4--8 products each),
deployed \~44,000 times across 26,000 organisations; no published count
exists. #cite(<techregister-epr-list>, <techregister>)

= Obligations of technology providers
Patients' rights run against the #strong[data controller] (the NHS
body), not the supplier. Suppliers are typically #strong[processors].
Obligations reach suppliers only indirectly, through NHS contracts,
framework terms and mandated information standards.

NHS England publishes guidance on identifying controllers and processors
because the distinction determines which party owes the right of access.
A supplier processing data on a trust's instructions is a processor.
#cite(<nhsdigital-controllers>)

Standard trust--supplier contracts reflect this: "The Trust acts as the
Data Controller" and the supplier as processor. A patient's Article 15
request therefore goes to the practice or trust; the supplier has no
freestanding duty to the patient and cannot lawfully answer as
controller. #cite(<uhnm-dpa>)

Existing obligations include the following:
#cite(<spr-factsheet>, <reg71za-openleg>, <nhsengland-online-access>, <nhsdigital-im1>, <nhsdigital-gpconnect>, <nhs-standard-contract-general>, <nhs-standard-contract-service>, <nhsdigital-dspt>)

#datatable("data/obligations.csv", (21%, 14%, 37%, 28%))

Patient-facing access is a product feature and a trust decision. Some
trusts run their own portals (Gloucestershire); others offer nothing
beyond letters in the App: "Access to hospital records varies by Trust."
#cite(<icb-westnorthlondon>, <glos-portal>)

For suppliers holding national-scale data, contractual transparency is
contested: NHS England published a #strong[586-page redacted] Palantir
FDP contract that "blocks out significant parts of the content,
including most of the information under the heading 'protection of
personal data'". The FDP contract value is #strong[£182,242,760].
#cite(<fdp-award>, <dhn-fdp-contract>, <fdp-explainer>)

= Patient data standards
Over a hundred published standards are listed in a national directory;
several carry legal force under s.250 of the Health and Social Care Act
\2012. The binding core for records is roughly: #strong[SNOMED CT]
(clinical coding), #strong[UK Core FHIR R4] (exchange), #strong[PDS/NHS
Number] (identity), #strong[dm+d] (medicines), plus #strong[DSPT] for
security.

The #strong[NHS Standards Directory] lists them: "Discover recognised
published standards that help data work together for users in health and
adult social care within England." There are \~90 topics, including:
Access to records; Care records; Coding; Continuity of care; Data
definitions and terminologies; Demographics; Electronic Health Record;
Health Level 7 (HL7); Interoperability (split into Semantic / Structural
\/ Syntactic / Technical / Organisational / Knowledge / Skills); ISO/TC
215; Messaging; Metadata; Naming and Number; Open; Patient
communication; Pharmacy, Medicines and Prescribing; Record; Referrals;
Requests, Orders and Observation; Security, Safety and Privacy;
Vaccination; W3C; Women's health. #cite(<standards-directory>)

The main standards relating to records are as follows.
#cite(<standards-fhir>, <standards-ukcore>, <dapb4020>, <hl7-fhir-overview>, <nhs-service-standard>, <nhsdigital-info-standards>, <nhsdigital-standards-collections>, <nhsdigital-api-catalogue>, <interopen-fhir-openehr>)

#datatable("data/standards.csv", (18%, 38%, 44%))

The INTEROPen/Ripple paper describes the issue: "Poor interoperability
between health and social care applications remains a critical barrier
to the effective digitisation of health and social care. Whilst HL7 FHIR
is rapidly becoming established as the preferred data exchange standard
in the UK, a number of NHS organisations and vendors are deploying
applications built \[on other approaches\]." The same tension appears in
a 2023 review of pathways to interoperable records. #cite(<interopen-fhir-openehr>, <fhi-interop-pathways>)

The Health Bill fact sheet makes "#strong[interoperable by design, so
NHS systems work seamlessly together]" an explicit design requirement
for the SPR. #cite(<spr-factsheet>)

= Recent and current initiatives
The gap described in @sec-rights --- that access is owed by each
controller separately --- is the target of several initiatives already
funded and under way. None of them replaces the existing records; each
is intended to sit above them.

== Single Patient Record
The SPR will join patient data from existing source systems into one
record, available to clinicians and to patients. "From 2028, we expect
people to start viewing their SPR data through the NHS App."
#cite(<spr-nhsengland>, <spr-factsheet>, <kingsfund-spr>)

The Health Bill, introduced in May 2026, supplies the statutory
framework. It establishes the SPR's purpose, to bring patient
information from existing sources together and make it available to
patients and to their providers, and allows the Secretary of State to
specify in regulations who can and must share data with it, who can see
it, and how it is enforced. #cite(<spr-factsheet>)

The SPR is to be built on existing EPRs and shared care records rather
than replacing them, delivered through contracts with several suppliers
and no single supplier dominating, and rolled out first along the
maternity and frailty care pathways. #cite(<spr-factsheet>)

== Timeline
- By March 2027, clinicians have improved access to records for at least
  #strong[80% of patients], by connecting existing shared care records.
- From 2028, patients view a #emph[core set] of their data in the NHS App.
- By 2030, the whole population of England has access to the full range
  of data.
#cite(<spr-factsheet>)

== Federated Data Platform
The FDP is separate from the SPR: an operational analytics platform,
awarded to Palantir in December 2023 at #strong[£182,242,760], which
connects operational information across the NHS rather than holding the
patient record. #cite(<fdp-award>, <fdp-explainer>)

= Summary
#strong[\1. Number of systems: \~44,000 deployments of a few hundred
products.]

Spine joins 44,000 systems; one trust had 1,000+; hospitals use \~21 for
clinical care. Integration work scales with instances, not products.
#cite(<nhs-spine>, <burns-hive>, <bbc-21-systems>)

#strong[\2. Access rights are broad; digital access is narrow.]

Article 15 gives a free, one-month right to a copy. Default-on digital
access exists only for prospective GP data, by contract. Historic GP
data and all hospital data require a subject access request. The right
is not the same as access. #cite(<ico-health-info>, <reg71za-openleg>)

#strong[\3. Access rights are per-controller, so "my record" doesn't
exist as a legal object.]

The patient's right is against each of up to 26,000 organisations. The
Health Bill fact sheet states: "health and care information is
fragmented… patients are left to fill in the gaps". #cite(<nhs-spine>, <spr-factsheet>)

#strong[\4. Suppliers are processors and have no patient-facing duty.]

The obligations are supplier-to-supplier (IM1's Model Interface
Licence), clinician-facing (GP Connect), or organisational (DSPT).
Patient access is a sold feature, not a contractual requirement. The
Health Bill's power to specify "who can see the data … as well as
patients being able to see their own record" would reverse this.
#cite(<spr-factsheet>, <nhsdigital-im1>, <nhsdigital-gpconnect>, <nhsdigital-dspt>)

#strong[\5. Standards are numerous; adoption is uneven.]

100+ standards in the directory, with a binding tier (DAPB4020 UK Core
FHIR under s.250 HSCA 2012). FHIR coexists with HL7 v2 and proprietary
interfaces, and INTEROPen's 2019 warning about vendors "deploying
applications built \[on other approaches\]" still applies. The SPR is
specified as "interoperable by design", a new requirement rather than a
description of current systems. #cite(<standards-directory>, <dapb4020>, <interopen-fhir-openehr>)

#strong[\6. Commercial confidentiality blocks scrutiny.]

The published FDP contract runs to 586 pages and is heavily redacted,
including "most of the information under the heading 'protection of
personal data'". #cite(<dhn-fdp-contract>)

#strong[\7. Decommissioning legacy systems is a clinical risk.]

MFT's migration from \~1,000 systems had to preserve "access to the
clinical history and ongoing operational reporting" during transition.
Consolidation risks losing part of the longitudinal record. #cite(<burns-hive>)

#strong[\8. Delivery is staged to 2030.]

2027: 80% of patients' records connected for clinicians via shared care
records. 2028: patients view a #emph[core set] in the App. 2030: "the
whole population of England will have access to the full range of data".
#cite(<spr-factsheet>)

#heading(numbering: none)[References]
#bibliography("refs.yml", style: "ieee", title: none)
