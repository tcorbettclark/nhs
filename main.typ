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
The NHS App is a front-end. It holds no patient data itself: it renders
data from other systems behind an NHS login, drawing on GP systems
through GP Connect and on national services hosted on the Spine. Patients
see a subset of their record.

== Primary care
The App exposes the following sections of the GP record.

#datatable("data/nhsapp.csv", (25%, 75%))

Access covers entries added since the practice switched the feature on,
not the historic record. NHS England Digital states that this applies to
"future (prospective) record entries and not historic data", and
practices choose what patients can see and how far back they can see it.
#cite(<gp-records-app>)

The record itself comes from the practice's clinical system, EMIS Web or
SystmOne, which together cover about 99% of the market. The App reads it
through GP Connect. #cite(<nhs-spine>)

== Secondary care
Hospital and specialist data in the App.
#cite(<nhsapp-documents>, <nhsapp-appointments>, <icb-westnorthlondon>, <glos-portal>)

#datatable("data/hospital.csv", (26%, 46%, 28%))

== National data (the Spine)
The Spine "provides a hosting platform for critical national services,
including: Electronic Prescription Service (EPS), Personal Demographics
Service (PDS), GP Connect, National Care Records Service (NCRS), Summary
Care Record (SCR)". #cite(<nhs-spine>)

= Patients' rights to access their data <sec-rights>
The right of access is a right to a copy on request. It is held against
each organisation separately rather than against the NHS as a whole, it
is subject to exemptions, and it does not amount to continuous digital
access.

#strong[Legal right.] "You have a legal right to ask for a copy of the
personal information a health and care organisation holds about you."
#cite(<sar-patients>)

#strong[Legal basis.] The right derives from UK GDPR Article 15 and the
Data Protection Act 2018. #cite(<sar-nhsengland>, <ico-health-info>)

#strong[Practical terms.] Access is normally free, must be answered
within one calendar month, and can be extended by two further months for
complex requests. #cite(<ico-getting-copies>, <ashfords-duaa>)

#strong[Exemptions.] The ICO recognises an exemption where disclosure
"would likely cause serious harm to the physical or mental health of any
person". This is the #strong[serious harm test], available only to
health professionals or to those under their direction. There are
further rules on third-party information such as family members, on
information processed by a court, and on information given in the
expectation that it would not be disclosed. #cite(<ico-health-info>)

#strong[The Data (Use and Access) Act 2025.] The Act gave statutory force
to the "reasonable and proportionate" search standard, so controllers
are "not required to conduct an exhaustive search", and it created a
legal professional privilege exemption. #cite(<ashfords-duaa>, <govuk-duaa>, <ico-guide-subject-access>)

== Default-on digital access
GP practices must give patients online access to new record information
under #strong[regulation 71ZA] of the GP Contracts Regulations 2015, as
inserted by a 2023 amendment. #cite(<reg71za-openleg>, <reg71za-legislation>, <nhsengland-online-access>, <nhsdigital-nhsapp-access>)

Historic GP entries are not covered. Obtaining those requires a subject
access request.

Hospital records have no equivalent default-on obligation that I could
identify. Access is ad hoc and organised trust by trust, as @sec-app
shows.

The House of Commons Library describes the position as legal rights plus
"plans to improve data sharing in the NHS in England", not yet
implemented. #cite(<commons-sn07103>, <commons-cbp10686>)

= Major systems holding patient data today
== National platforms
These hold national data for England, Wales and the Isle of Man.
#cite(<nhs-spine>, <dhn-datacentres>, <dcd-decommission>, <fdp-award>)

#datatable("data/platforms.csv", (17%, 37%, 16%, 30%))

== Primary care
Most GP practices in England run one of two clinical systems.
#cite(<gponline-medicus>, <gponline-duopoly>, <tpp-uk-figures>, <techregister-epr-list>)

#datatable("data/primary.csv", (15%, 31%, 15%, 39%))

The EMIS and SystmOne instances hold longitudinal records for most of
the population, where the 214 trusts hold episodic records. GP data is
also the only category with a contractual default-on route to patients
(reg 71ZA).

== Secondary care <sec-epr-table>
EPR products in use across 209 English trusts, by count, type and
vintage. #cite(<techregister-epr-list>, <epr-list-6b>, <dhn-dedalus-orbis>, <guardian-lorenzo>, <hansard-nhs-ict>, <fhi-dedalus>, <dhn-gosh-epic>, <dhn-cambridge-epic>)

#datatable("data/epr.csv", (13%, 12%, 6%, 16%, 53%), aligns: (col, _) => if col == 2 { right } else { left })

== Other categories of system
Every trust also runs around nineteen further categories of system,
from patient administration and diagnostics to document management and
workforce management; @sec-categories lists them with their
abbreviations expanded. GP practices separately run document
management, digital triage and patient communication tools.
#cite(<techregister>, <techregister-expansion>)

== Shared care records
Shared care records give clinicians a regional view of a patient's care,
but "they only work at a regional level and do not connect nationally,
and they do not give patients direct access to their own information".
#cite(<spr-factsheet>, <fhi-epr-snapshot>)

= How many systems are there?
== Instances
The Spine joins "over 44,000 healthcare IT systems in 26,000
organisations" across England, Wales and the Isle of Man.
#cite(<nhs-spine>, <spine-portal>, <service-catalogue>)

Those systems comprise roughly 6,215 practice-level instances, 214
trust-level EPR instances, and further community, mental health,
ambulance, hospice, dentistry and optometry systems. The figure is a
floor rather than a total, because systems without a Spine connection,
including local departmental tools, spreadsheets, imaging archives and
rota systems, are not counted.

The same concentration is visible inside single organisations. Manchester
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
use EMIS IT systems, while around two in five use TPP (SystmOne)", which
gives roughly 3,700 EMIS instances and 2,500 SystmOne instances.
#cite(<gponline-medicus>)

Concentration is a live policy question. A strategic adviser at the
Department of Health and Social Care called "the duopoly of SystmOne and
EMIS … unfit for purpose … a barrier to change".
#cite(<gponline-duopoly>, <bjgp-ehr-market>)

The first new entrant in what NHS England called "the first shake-up of
the GP IT market in quarter of a century", Medicus Health, was approved
in June 2025 and then ran at four sites covering 42,000 patients.
#cite(<gponline-medicus>)

== Secondary care
- About 209--214 EPR instances, one per trust, drawn from roughly 36
  products. @sec-epr-table gives the breakdown by supplier and vintage.
- Largest deployments, as counts of trusts (derived from 6B's table):
  Oracle Health/Cerner 41, Access Rio 26, SystmOne 24, Epic 18, System C
  17, Nervecentre 13, MEDITECH Expanse 11, Altera Sunrise 11, Dedalus
  Lorenzo 8.
- By organisation type: Acute 115, Mental Health 25, Mental
  Health/Community 25, Community 13, Specialist 11, Ambulance 10,
  Integrated Care 5, Children's 3, Women's and Children's 1, Women's 1
  (total 209).

6B's FOI- and news-derived list covers "all 214 NHS Trusts in England
and the Electronic Patient Record (EPR) they have implemented (as of
February 2026)". #cite(<epr-list-6b>)

The figures have limits. 6B calls the list "our best attempt at
gathering data from a mix of Freedom Of Information logs and news
articles" and warns that it "might not be completely accurate". It lists
one EPR per trust though "Sometimes a NHS Trust will be running multiple
EPRs", and it records the incoming system where a trust has signed a new
contract, so it reflects intention as well as current use.

Two independent checks agree. An FOI to NHS England found 189 of 208
trusts (91%) with an active EPR, and Future Health Intelligence puts the
acute figure at 94%. #cite(<bbh-foi-epr>, <fhi-epr-snapshot>, <dhn-94pc>)

The trust total varies with source (209, 214, 208, 203) because of
mergers and reconfiguration, so any single denominator is approximate.

== Community and mental health
SystmOne is used well beyond general practice. TPP claims "over 7,000
NHS organisations" and "50.2 million electronic health records", about
70% of the UK population, held centrally. #cite(<tpp-uk-figures>)

Earlier figures show the same trajectory: 20 million records in 2011 and
about 36 million by 2015. #cite(<dhn-systmone-20m>, <dhn-hester>)

== Distinct products <sec-categories>
About 36 distinct EPR products are in use across English trusts,
including bespoke in-house builds. Beyond the EPR, the register tracks
around 20 product categories per trust.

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

Categories are counted in tens and products in hundreds. Combining the
two gives an order-of-magnitude estimate of a few hundred distinct products,
about 20 categories with four to eight products each, deployed around
44,000 times across 26,000 organisations. No published count exists.
#cite(<techregister-epr-list>, <techregister>)

= Obligations of technology providers
Patients' rights are owed by the #strong[data controller], the NHS body
holding the record, not by the supplier. Suppliers are typically
#strong[processors], and the obligations that reach them do so only
indirectly, through NHS contracts, framework terms and mandated
information standards.

NHS England publishes guidance on identifying controllers and processors
because the distinction decides which party owes the right of access: a
supplier processing data on a trust's instructions is a processor.
#cite(<nhsdigital-controllers>)

Standard trust--supplier contracts follow this, with "The Trust acts as
the Data Controller" and the supplier as processor. A patient's Article
15 request therefore goes to the practice or trust. The supplier has no
freestanding duty to the patient and cannot lawfully answer as
controller. #cite(<uhnm-dpa>)

Existing obligations include the following.
#cite(<spr-factsheet>, <reg71za-openleg>, <nhsengland-online-access>, <nhsdigital-im1>, <nhsdigital-gpconnect>, <nhs-standard-contract-general>, <nhs-standard-contract-service>, <nhsdigital-dspt>)

#datatable("data/obligations.csv", (21%, 14%, 37%, 28%))

Patient-facing access is a product feature and a decision for each
trust, not a contractual requirement. #cite(<icb-westnorthlondon>, <glos-portal>)

Where suppliers hold national-scale data, contractual transparency is
contested. NHS England published the Palantir FDP contract at 586 pages
long; it "blocks out significant parts of the content, including most of
the information under the heading 'protection of personal data'".
#cite(<dhn-fdp-contract>, <fdp-award>, <fdp-explainer>)

= Patient data standards
Over a hundred published standards are listed in a national directory,
and several carry legal force under s.250 of the Health and Social Care
Act 2012. The binding core for records is #strong[SNOMED CT] for clinical
coding, #strong[UK Core FHIR R4] for exchange, #strong[PDS] and the NHS
Number for identity, #strong[dm+d] for medicines, and the
#strong[DSPT] for security.

The #strong[NHS Standards Directory] lists them, promising standards that
"help data work together for users in health and adult social care
within England". Its roughly 90 topics run from access to records and
continuity of care through coding, demographics, messaging and
referrals to security, vaccination and women's health.
#cite(<standards-directory>)

The main standards relating to records are as follows.
#cite(<standards-fhir>, <standards-ukcore>, <dapb4020>, <hl7-fhir-overview>, <nhs-service-standard>, <nhsdigital-info-standards>, <nhsdigital-standards-collections>, <nhsdigital-api-catalogue>, <interopen-fhir-openehr>)

#datatable("data/standards.csv", (18%, 38%, 44%))

The INTEROPen and Ripple Foundation paper frames the problem: "Poor
interoperability between health and social care applications remains a
critical barrier to the effective digitisation of health and social
care. Whilst HL7 FHIR is rapidly becoming established as the preferred
data exchange standard in the UK, a number of NHS organisations and
vendors are deploying applications built \[on other approaches\]." The
same tension appears in a 2023 review of pathways to interoperable
records. #cite(<interopen-fhir-openehr>, <fhi-interop-pathways>)

The Health Bill makes "#strong[interoperable by design, so NHS systems
work seamlessly together]" an explicit requirement for the SPR.
#cite(<spr-factsheet>)

= Recent and current initiatives
The gap described in @sec-rights, where access is owed by each controller
separately, is the target of several initiatives already funded and
under way. None replaces the existing records. Each is meant to sit
above them.

== Single Patient Record
The SPR will join patient data from existing source systems into one
record, available to clinicians and to patients. "From 2028, we expect
people to start viewing their SPR data through the NHS App."
#cite(<spr-nhsengland>, <spr-factsheet>, <kingsfund-spr>)

The Health Bill, introduced in May 2026, supplies the statutory
framework. It establishes the purpose of the SPR, to bring patient
information from existing sources together and make it available to
patients and to their providers, and it allows the Secretary of State to
specify in regulations who can and must share data with the record, who
can see it, and how the system is enforced. #cite(<spr-factsheet>)

The SPR is to be built on existing EPRs and shared care records rather
than replacing them, delivered through contracts with several suppliers
and no single supplier dominating, and rolled out first along the
maternity and frailty pathways. #cite(<spr-factsheet>)

== Timeline
- By March 2027, clinicians have improved access to records for at least
  #strong[80% of patients], by connecting existing shared care records.
- From 2028, patients view a #emph[core set] of their data in the NHS App.
- By 2030, the whole population of England has access to the full range
  of data.
#cite(<spr-factsheet>)

== Federated Data Platform
The FDP is separate from the SPR. It is an operational analytics
platform, awarded to Palantir in December 2023 at
#strong[£182,242,760], which connects operational information across the
NHS rather than holding the patient record.
#cite(<fdp-award>, <fdp-explainer>)

= Summary

#summary-section[Number of systems][
Spine joins 44,000 systems, drawn from a few hundred products. One trust
had over a thousand systems; hospitals use around 21 for clinical care.
The instance count, not the product count, determines the scale of
the work.
#cite(<nhs-spine>, <burns-hive>, <bbc-21-systems>)
]

#summary-section[Access rights][
Article 15 gives a free, one-month right to a copy, but default-on
digital access exists only for prospective GP data, by contract. Historic
GP data and all hospital data require a subject access request.
#cite(<ico-health-info>, <reg71za-openleg>)
]

#summary-section[Per-controller rights][
The right runs against each of up to 26,000 organisations, so there is no
single record that the law treats as the patient's. The Health Bill fact
sheet states: "health and care information is fragmented… patients are
left to fill in the gaps". #cite(<nhs-spine>, <spr-factsheet>)
]

#summary-section[Supplier obligations][
Suppliers are processors, and their obligations are supplier-to-supplier
(IM1's Model Interface Licence), clinician-facing (GP Connect) or
organisational (DSPT). Patient access is a sold feature, not a
contractual requirement. The Health Bill's power to specify "who can see
the data … as well as patients being able to see their own record" would
reverse this. #cite(<spr-factsheet>, <nhsdigital-im1>, <nhsdigital-gpconnect>, <nhsdigital-dspt>)
]

#summary-section[Standards][
Over a hundred standards are listed, with a binding tier (DAPB4020 UK
Core FHIR under s.250 HSCA 2012), but FHIR coexists with HL7 v2 and
proprietary interfaces. INTEROPen's 2019 warning about vendors
"deploying applications built \[on other approaches\]" still applies, and
the SPR is specified as "interoperable by design", a new requirement
rather than a description of current systems.
#cite(<standards-directory>, <dapb4020>, <interopen-fhir-openehr>)
]

#summary-section[Confidentiality][
The published FDP contract runs to 586 pages and is heavily redacted,
including "most of the information under the heading 'protection of
personal data'". #cite(<dhn-fdp-contract>)
]

#summary-section[Legacy systems][
MFT's migration from roughly 1,000 systems had to preserve "access to the
clinical history and ongoing operational reporting" during the
transition. Consolidation risks losing part of the longitudinal record.
#cite(<burns-hive>)
]

#summary-section[Timeline][
By March 2027, 80% of patients' records are connected for clinicians
through shared care records. From 2028, patients view a core set in the
App. By 2030, the whole population has access to the full range of data.
#cite(<spr-factsheet>)
]

#heading(numbering: none)[References]
#bibliography("refs.yml", style: "ieee", title: none)
