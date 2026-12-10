
# HERITALISE Catalog (Model)

`ogc.heritage.catalog` *v0.1*

A DCAT catalog that groups the ontologies defined by HERITALISE, so that a linked data viewer can show Catalog, Ontology, Class and Property.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

# HERITALISE Catalog

`data.ttl` declares the `dcat:Catalog` `https://w3id.org/ogc/hosted/heritalise` and lists every
ontology HERITALISE defines through `dct:hasPart`. The catalog is what gives a viewer such as Prez the
Catalog > Ontology > Class/Property hierarchy: each ontology block's `ontology.ttl` declares an
`owl:Ontology` and binds its terms to it with `rdfs:isDefinedBy`.

## Adding an ontology

1. Create a block under `ontologies/<ontology-id>/` with an `ontology.ttl` whose `owl:Ontology` IRI is
   `https://w3id.org/ogc/hosted/heritalise/<ontology-id>`, terms as slash IRIs below it, and
   `rdfs:isDefinedBy` on every class and property.
2. Add a `dct:hasPart` triple for it in `data.ttl`, and its block to `dependsOn` in `bblock.json`.

## Publishing

With `sparql.resources.ontologies` and `sparql.resources.data` enabled in `bblocks-config.yaml`, CI
uploads each ontology and this catalog data to the configured SPARQL Graph Store endpoint, one graph per
block.


# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/catalog`

