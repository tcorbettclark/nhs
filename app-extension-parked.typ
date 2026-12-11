// Parked sections from app-extension.typ.
// Set aside when the note was split: not built by the Makefile and not part of
// the note. Kept so that the material can be brought back or reused. Build:
//   typst compile app-extension-parked.typ app-extension-parked.pdf --input date=YYYY-MM-DD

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
  title: "Parked sections from Approaches to extend the NHS App",
  author: "Dr Timothy Corbett-Clark",
  date: stamp.display("[day padding:none] [month repr:long] [year]"),
  about: [
    Sections set aside when the note was split into two: challenges and
    benefits, contractual obstacles, open questions, gaps, and the source map.
    They are held here so that they can be brought back or reused, and are not
    part of the note.
  ],
)

= Challenges <sec-challenges>
The approaches differ in the work they ask of a trust, and in the store they
add. The table gives the differences.

#wtable(
  ([Challenge], [A. NRL], [B. MESH], [C. PCA], [D. National copy]),
  (
    ([Coverage], [Trusts that publish], [Trusts that send and practices that file], [Trusts that join a shared care record], [Trusts that feed the copy]),
    ([Trust-side work], [Publish and redact, and expose an endpoint], [Send the document to the practice], [Return a record, match the patient, and set what may be shown], [A feed or adapter to the copy]),
    ([Integration count], [Reuses the NRL; one endpoint per trust], [Reuses MESH; one route per trust and practice], [Reuses the PCA; a locator per trust, or per shared care record], [One store for the App; a feed per trust]),
    ([The store], [None], [A filed copy in the GP record], [None added; the record's copy is used], [A national copy with retention, controller and staleness]),
    ([Identity linkage], [The NRL query by NHS number], [The practice's GP record identity], [PDS match and a trust-side check], [PDS match and a trust-side check]),
    ([Permissions], [The trust chooses what to publish], [The trust chooses what to send; the practice files it], [The trust's patient-facing rule], [A policy engine and a permission receipt]),
    ([Freshness], [At the source], [After the practice files], [The record's copy, or the source], [The copy can be stale; show the last refresh]),
    ([Funding], [The smallest cost], [Practice capacity], [Platform work at the shared care records], [New infrastructure and a run cost]),
  ),
  (12%, 20%, 22%, 22%, 24%),
  caption: [Challenges for the four approaches.],
)

Two challenges separate the approaches.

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
  ([Benefit], [A. NRL], [B. MESH], [C. PCA], [D. National copy]),
  (
    ([Documents], [Yes], [Yes], [Yes], [Yes]),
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
does not give aggregation for one patient, or search across trusts. It is the
smallest increment and it adds no store.

Approach B gives the same documents through the GP record. It reuses the
discharge route and depends on the practice filing the document. It adds a
filed copy in the GP record.

Approach C gives a patient's records through the PCA, which the App already
reads from, and through the shared care records that already hold their
region's data. It repeats the broker pattern that GP Connect uses in front of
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
and apps; the note assumes England only.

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
