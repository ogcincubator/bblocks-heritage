# HBIM Element

A **HBIM Element** is the digital representation of one element of a heritage BIM model, as exported
to IFC and read from the model: its IFC identity, the original naming of its category, family and type,
and selected IFC properties. It profiles [`digital-representation`](bblocks://ogc.heritage.digital-representation)
and is typed HDTO HC5 (HDTO has no HBIM element class; HC8 3D Model is reserved for whole outputs with
their own identity).

## What it does not assert

An exported element is often not yet mapped to a space, a managed heritage object or a classification
(modelling can predate the information architecture). This block does not infer such links from a label,
a model storey or an IFC containment edge. `isAbout` is optional and stays absent until an assignment is
established; candidate classifications belong in a separate, status-bearing record.

## Properties

| Property | Required | Notes |
|---|---|---|
| `ifcGlobalId` | yes | 22-character IFC GlobalId |
| `ifcClass` | yes | IFC entity class as exported (`IFCSLAB`) |
| `ifcStepId`, `ifcTag` | no | STEP line number; IFC `Tag` attribute (not a native Revit id) |
| `modelIdentifier`, `modelSha256` | no | The IFC export the element comes from |
| `sourceCategory`, `sourceFamilyName`, `sourceTypeName` | no | Original labels in the source model |
| `ifcProperties[]` | no | Property set, name, IFC value type, value, original lexical value, unit |

Lengths and counts keep the unit of the model's unit definition; Booleans have no unit. The original
lexical value (`.F.`, `150.`) is kept next to the typed value so a consumer can recover exactly what the
model said.

## Vocabulary

The `hbim:` terms use a provisional namespace under the register's own base URL; they do not resolve yet.
No published vocabulary covers an IFC element together with its original category/family/type labels and
property occurrences in this shape. Replace with ifcOWL or a published term set if one fits.
