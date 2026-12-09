# Venaria Pilot Exchange Dataset

The structure in which POLITO sends the Venaria pilot data to the HERITALISE interoperability work
(`dataset.json`; the CSV files are alternate serializations of the same records). The schema is the
partner's own, with the dataset-specific constants (dataset id, version, date, rights status, commit)
relaxed so that it describes the structure rather than one package.

This block deliberately carries no semantics. It exists so that the partner format can be validated as
sent, and so that a transform can map it onto the register's heritage blocks.

## What the format preserves

- **Identity and source.** Every record has an opaque `collection:id` exchange id, the original source
  identifiers in named fields, and one or more `sources` selectors.
- **Status.** Relationships name a predicate and a status; the two must be read together (an archival
  membership or a candidate correspondence is not a depiction or a confirmed identity).
- **Absence.** `null`, an empty string, `false` and a `NOT_MAPPED` state mean different things.
- **Unmapped HBIM elements.** Elements carry null spatial, object and classification assignments;
  candidate classifications are kept apart.

## Limits

Graph-wide key uniqueness and reference resolution cannot be expressed in JSON Schema; the examples are
checked for structure only.

## Examples

The examples are synthetic. No identifier, name, number or digest comes from the partner's data.
