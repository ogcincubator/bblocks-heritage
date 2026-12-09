## Heritage Software Agent

Records the software behind a capture, processing or publication step, so that "made with Agisoft
Metashape 2.1" can be stated as data rather than as a note. A profile of [`actor`](../actor): the
instance is a PROV-O `SoftwareAgent` and is co-typed `crmdig:D14_Software` (a CRMdig
subclass of D1 Digital Object). Link it from a [`event`](../event) with `wasAssociatedWith`.

This is **paradata** support: HDTO v1.1 has no software class (only the CRMdig D2 Digitization
Process link on HC3), so the typing comes from CRMdig, not from HDTO. Capturing the software is
**recommended, not required**, on 3D models, renders and reconstructions.

Motivated by the Timespan Museum (HHAS) paradata column of the media matrix: Artec Studio,
Agisoft Metashape, Unreal Engine 5, Insta360 Studio, Audacity, Kdenlive, Adobe Premiere Pro.
