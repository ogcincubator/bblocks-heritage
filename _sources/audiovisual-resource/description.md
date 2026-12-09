## Heritage Audiovisual Resource

An audio, video or image (photograph) resource about a heritage entity: a recorded story, a documentary, drone
footage, an art film, a narrated video loop. It is a profile of
[`digital-representation`](../digital-representation) that fixes the HDTO co-type to
**HC7 Digital Audiovisual Object** and requires an `audio/*`, `video/*` or `image/*` media type.

Optional properties: `title`, `language`, `duration`, `transcriptUri`, `creator`, `contributor`,
`rights`. Provenance (`wasAttributedTo`, `wasGeneratedBy`, `wasDerivedFrom`) is inherited from
PROV-O through `digital-representation`, so recording or editing events and the software or device
used can be attached without new properties here.

Interviews, where consent and an IIIF manifest matter, use the
[`oral-history`](../oral-history) profile of this block.

Motivated by the Timespan Museum (HHAS) and West Highland Museum (WHM) requirements: stories,
drone footage, documentaries, art films and narrated loops that are not interviews.
