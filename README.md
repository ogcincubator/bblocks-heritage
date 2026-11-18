# bblocks-heritage

Reusable [OGC Blocks](https://blocks.ogc.org) for modeling cultural heritage data. The register
covers heritage objects, places, actors and events, digital representations, provenance, sensor
observations and dataset metadata, with a JSON Schema, a JSON-LD context and SHACL shapes for each
block, so the same data can be validated as JSON and uplifted to RDF.

The blocks are aligned to [CIDOC-CRM](https://cidoc-crm.org/) and, where relevant, to the Heritage
Digital Twin Ontology (HDTO) defined in ECHOES D7.1 "The Digital Commons". Generic concepts are
reused from existing registers instead of being redefined: PROV-O, SKOS, SOSA/SSN, GeoDCAT/DCAT
and topo-feature.

The register originated in the standards profiling work of the [HERITALISE](https://heritalise.eu)
project (Horizon Europe grant 101158081, deliverables D8.1 and D8.2), but is intended to be usable
beyond that project. It is a work in progress and has not had a formal release yet.

- Identifier prefix: `ogc.heritage.`
- Browse the blocks (documentation, schemas, examples, test results):
  <https://ogcincubator.github.io/bblocks-heritage/>
- Machine-readable register: <https://ogcincubator.github.io/bblocks-heritage/build/register.json>

## Blocks

| Group | Blocks |
|---|---|
| Core | Heritage Actor, Aggregation, Digital Representation, Digital Representation Feature, Event, Object, Object Feature, Observation, Place |
| Heritage object profiles | Heritage Building, Architectural Space |
| Place profiles | Heritage Site, Historical Place, Heritage Route |
| Digital representation profiles | Heritage 3D Model, Archival Document, Fabrication Output |
| Survey & Documentation | Derived Survey Product, Heritage Survey Dataset |
| Archival & Documentation | Digital Surrogate, Historical Statement, Oral History, Source Carrier |
| Conservation | Condition Assessment, Heritage Surface |
| Monitoring | Heritage Monitoring Point, Heritage Monitoring Threshold |
| HDTO digital twin infrastructure | Heritage Digital Twin, Heritage Proposition Set |

Each block lives in its own directory under `_sources/`.

## Using the blocks

To consume the register from your own register, add it to the `imports` list in your
`bblocks-config.yaml`:

```yaml
imports:
  - default
  - https://ogcincubator.github.io/bblocks-heritage/build/register.json
```

Blocks can then be referenced from schemas with `bblocks://ogc.heritage.<block-id>`.
See the [OGC Blocks documentation](https://ogcincubator.github.io/bblocks-docs/) for validation,
semantic uplift and the client libraries.

## Building locally

Requires Docker. The post-processor regenerates the register from `_sources/`:

```bash
./build.sh
```

`build-devel.sh` builds with the development post-processor image, and `view.sh` serves the viewer on port 9090.

## Contributing

Issues and pull requests are welcome. Please read the
[OGC Blocks authoring documentation](https://ogcincubator.github.io/bblocks-docs/) first, and see
[SECURITY.md](SECURITY.md) for reporting vulnerabilities.
