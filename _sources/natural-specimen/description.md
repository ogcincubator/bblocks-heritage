## Heritage Natural Specimen

A `NaturalSpecimen` is a natural-history item held as heritage: a fossil, a taxidermy mount, a
herbarium sheet, a zoological specimen. It is a profile of [`heritage-object`](../heritage-object)
that fixes `type` to `NaturalSpecimen` (`crm:E20_Biological_Object`) and adds an optional
`scientificName` (`dwc:scientificName`, Darwin Core) and `geologicalAge` (`dct:temporal`).

CIDOC-CRM 7.1.3 defines E20 as items "which live, have lived, or are natural products of or from
living organisms", so fossils and preserved animal remains qualify. Mineral and other
non-biological geological specimens do not: type those with the generic `HeritageObject` base.
Taxidermy mounts are human-prepared but are treated here as natural specimens; CRM allows an item
to be both E20 and E22, but `type` selects one class, so the dominant nature wins.

Motivated by the Timespan Museum (HHAS, about 250 Jurassic fossils) and the West Highland Museum
(WHM, Natural World taxidermy collection) requirements.
