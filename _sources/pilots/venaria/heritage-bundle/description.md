# Venaria Pilot Heritage Bundle

The target of the `to-heritage-bundle` transform of
[`pilots.venaria.exchange-dataset`](bblocks://ogc.heritage.pilots.venaria.exchange-dataset).
It is a container: one array per member block, no JSON-LD context of its own. Heterogeneous members
cannot share one context (the feature blocks and the flat blocks alias `type` differently), so each
member is uplifted with its own block's context and the resulting graphs are merged.

## Modelling decisions

| Source | Becomes | Notes |
|---|---|---|
| current space | `architectural-space` | Formal code is the identifier; source and entity codes are alternative identifiers (text, so `002` keeps its zeros). Guide names are titles; historical names go to `historicalNames`. Building URI is minted from the building code, no building record is emitted |
| historical room and its bridge | `historical-place` | The bridge is `currentEquivalent` with `mappingConfidence: unconfirmed`. Read the confidence next to the link |
| photograph | `audiovisual-resource` | Filed under a historical room through `archivalContext` (`dct:relation`). No `isAbout`: filing is not depiction |
| document pointer | `digital-representation` | |
| document source | `source-carrier` | Carrier kind unknown (no `carrierType`), modelled as a carrier because `historical-statement.sourceRecord` expects one. An untitled source is labelled by its UID, never by a borrowed title |
| documentary claim | `historical-statement` | Claim text, native status and disposition are not carried. `confidence` is `unconfirmed`: nobody has assessed the claim |
| HBIM element | `hbim-element` | No `isAbout` until the source assigns one |
| managed object | `human-made-object` | Location is the registered space; type is its classification term |
| HMD term, Family, Type | SKOS concept | Type is narrower than its Family (`broadMatch`); Family to HMD term is only `relatedMatch`. The match terms are used because `ogc.skos.concept` maps `broaderConcepts` and `relatedConcepts` to `skos:broaderConcepts` and `skos:relatedConcepts`, which SKOS does not define; report upstream |

Not carried: source selectors, digests of source editions, mapping-state fields, schedule cells,
candidate classification hints for HBIM elements, and the export source families and types. They remain
in the exchange dataset.

## Placeholder namespace

Record URIs use `https://example.org/pilots/venaria/`. It is a constant in the transform; replace it when
a namespace is agreed.
