# HBIM Ontology

The terms that [`hbim-element`](bblocks://ogc.heritage.hbim-element) needs and that no published
vocabulary provides. Ontology IRI: `https://w3id.org/ogc/hosted/heritalise/hbim`. Terms use slash
IRIs under it, for example `https://w3id.org/ogc/hosted/heritalise/hbim/ifcGlobalId`.

## What it reuses instead of defining

| Need | Reused term |
|---|---|
| Typed value of an IFC property occurrence | `rdf:value` |
| Element identifier | `hbim:ifcGlobalId` is a sub-property of `crm:P1_is_identified_by` |

## What it defines

One class, `IfcPropertyOccurrence`, and these properties (`unit` is the unit symbol from the model, such as `mm`, and is absent for values without a unit): `ifcGlobalId`, `ifcClass`, `ifcStepId`,
`ifcTag`, `modelIdentifier`, `modelSha256`, `sourceCategory`, `sourceFamilyName`, `sourceTypeName`,
`ifcProperty`, `propertySet`, `propertyName`, `valueType`, `lexicalValue`, `unit`. Each one carries `rdfs:isDefinedBy` pointing
at the ontology, which the [HERITALISE Catalog](bblocks://ogc.heritage.catalog) groups with the other
HERITALISE ontologies.

`ifcClass` keeps the exported string (`IFCSLAB`). Resolving it to an ifcOWL or buildingSMART ontology
class is possible but depends on the IFC schema version of each export, so it is left out for now.
