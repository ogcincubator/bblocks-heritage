# Oral History

An audio or video oral history recording, community narrative, or witness testimony associated
with a heritage site. Modelled as a **CIDOC-CRM E73 Information Object** (the recording as
an information-bearing object) and profiling [`audiovisual-resource`](../audiovisual-resource) (itself a profile of
`digital-representation`) for the HC7 co-type, PROV-O provenance chain, `isAbout` link, audio/video
media type and the generic recording properties (`language`, `duration`, `transcriptUri`,
`creator`, `contributor`, `rights`). Resources that are not interviews belong in
`audiovisual-resource` directly.

This block adds mandatory fields for the **interviewee**, **language**, **consent status**
(required for legal compliance), and an **IIIF Presentation API manifest** enabling playback
and timed annotation in IIIF viewers. It aligns with **schema.org AudioObject/VideoObject**
for web-visible metadata (`schema:interviewee`, `schema:duration`).

## CRM / vocab anchor

| JSON property | Predicate | Notes |
|---|---|---|
| `type` | `rdf:type crm:E73_Information_Object` | Fixed const `"OralHistory"` |
| `title` | `dct:title` | Inherited; human-readable recording title |
| `interviewee` | `schema:interviewee` | URI → actor; mandatory |
| `language` | `dct:language` | Inherited; BCP 47 code; required here |
| `consentStatus` | `dct:accessRights` | Consent/access label; mandatory |
| `iiifManifest` | `dct:hasFormat` | IIIF manifest URI; mandatory |
| `mediaType` | `dct:format` | Inherited; must be audio/* or video/* |
| `rights` | `dct:rights` | Licence; inherited and required here |
| `isAbout` | `crm:P129_is_about` | Inherited; URI of heritage entity; required |
| `transcriptUri` | `crm:P70i_is_documented_in` | Inherited; optional transcript URI |
| `duration` | `schema:duration` | Inherited; ISO 8601 duration, e.g. "PT1H23M" |
| `contributor` | `dct:contributor` | Inherited; interviewer, technician, etc. |
| `theme` | `dct:subject` | Thematic keywords or controlled terms |
| `historicalPeriod` | `crm:P4_has_time-span` | Period addressed in the narrative |

## IIIF integration

The `iiifManifest` URI should point to a IIIF Presentation API 3 manifest. Timed annotations
(interview segments, thematic tags) can be added as IIIF Annotation Pages on the manifest's
Canvas, enabling rich viewer integration without modifying this block's schema.

## Consent handling

`consentStatus` is a required free-text or controlled-vocabulary field. Recommended values:

| Value | Meaning |
|---|---|
| `"consented — public access"` | Interviewee consented to unrestricted publication |
| `"consented — restricted"` | Consented but limited to specific audiences (e.g. researchers) |
| `"anonymised"` | Personal identifiers removed; public access permitted |
| `"pending consent review"` | Under review; restrict access until resolved |

`rights` (inherited from parent) carries the formal licence or copyright statement.

## SHACL targeting

The shape targets the subjects of `schema:interviewee` rather than the E73 class, since other
blocks (for example `digital-representation-feature`) also emit E73.

## Pilot use case

**HM-07** (Villa Portelli, Malta): audio and video testimonies from local residents and
historians recording lived memories of the villa, its garden, and surrounding community.

## HDTO alignment

`hdtoType` (required, inherited from `digital-representation`) is narrowed to a fixed `const` of
`hdto:HC7_Digital_Audiovisual_Object` (⊑ `hdto:HC5_Digital_Representation`), asserted via context
on a plain JSON-LD parse. `crmdigType` (`crmdig:D9_Data_Object`) is also inherited and required.
See [`digital-representation`](../digital-representation)'s description for the shared HC5-family
rationale.
