## Heritage Virtual Reconstruction

A reconstruction is an interpretation, not a record: it shows how a place or object may have looked
at some period, on the strength of evidence. This is a profile of
[`digital-representation`](../digital-representation) with the HDTO co-type **HC7**, not
[`three-d-model`](../three-d-model) (HC8): D7.1 gives VR and AR products to HC7 because they may
contain information unrelated to the current state of the entity, whereas HC8 is a model produced
by digitization or acquisition of what exists. It reuses `three-d-model`'s media types and adds two
things:

- `depictedPeriod` (`dct:temporal`): the period it shows.
- `wasDerivedFrom` (inherited from PROV-O, at least one required): what it rests on. Point it at
  surveys, records, or a [`heritage-proposition-set`](../heritage-proposition-set) that documents
  the argument (HC16, with HC17 inference as the structure HDTO offers for this).

**Local extension.** HDTO v1.1 has no reconstruction or hypothesis class; HC9 Study mentions a 3D
reconstitution only as an example of a study. Revisit this block if a later HDTO adds one.

**Formats.** glTF, OBJ and 3D Tiles as in `three-d-model`, plus Unreal Engine packages as
`application/x-unreal-asset`, an unregistered placeholder type (IANA has none). Real or virtual
photosphere tours are an [`aggregation`](../aggregation) of photospheres, not a new block.

**Known gap.** Nothing in the RDF marks an instance as a reconstruction rather than any other HC7
object, apart from `depictedPeriod`; a marker concept URI would fix that.

Recording the software that produced the reconstruction ([`software-agent`](../software-agent)) and
the capture event is recommended, not required.

Motivated by the Timespan Museum (HHAS) requirements: Unreal Engine reconstructions of Kilphedir
Broch, Beatrice field, Auliston, Fort William and Helmsdale in 1890.
