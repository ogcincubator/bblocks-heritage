# Venaria pilot exchange dataset -> bundle of heritage blocks
# (ogc.heritage.pilots.venaria.heritage-bundle).
#
# Placeholder namespace: replace with the namespace HERITALISE agrees for pilot records.
def base: "https://example.org/pilots/venaria/";

# "collection:local-id" -> <base>/collection/<percent-encoded local id>
def uri: base + .[:index(":")] + "/" + (.[index(":") + 1:] | @uri);

def present: select(. != null and . != "");

# Index a collection by id, and edges by predicate.
def by_id: INDEX(.[]; .id);

# Targets of one predicate from one subject; exactly one expected unless stated.
def targets($edges; $s; $p): [$edges[] | select(.subject_id == $s and .predicate == $p) | .object_id];
def sources_of($edges; $o; $p): [$edges[] | select(.object_id == $o and .predicate == $p) | .subject_id];
def only($what): if length > 1 then error("more than one \($what): \(.)") else .[0] end;

def media_type:
  {".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".png": "image/png",
   ".tif": "image/tiff", ".tiff": "image/tiff"}[. | ascii_downcase] // "application/octet-stream";

. as $d
| ($d.relationships) as $rel
| ($d.digital_representations | by_id) as $reps
| ($d.classifications | by_id) as $cls
| ($d.documents | by_id) as $docs
| {
    spaces: [
      $d.spaces[] | . as $s
      | ([.names[] | select(.name_kind == "guide")]) as $guide
      | ($guide | map(select(.language == "it")) | .[0] // $guide[0]) as $main
      | {
          type: "Feature",
          id: ($s.id | uri),
          geometry: null,
          properties: ({
            choType: "HumanMadeObject",
            hdtoType: "hdto:HC3_Tangible_Heritage_Entity",
            identifier: $s.formal_code,
            # heritage-object requires a title; with no recorded name the formal code is the label
            # (a real identifier, not an invented placeholder).
            title: ($main.value // $s.formal_code),
            alternativeIdentifiers: [$s.source_code, $s.spatial_entity_id],
            parentBuilding: (base + "building/" + ($s.building_code | @uri))
          }
          + (if ($guide | length) > 1 then
               {alternativeTitles: [$guide | to_entries[] | select(.value != $main)
                  | .value | {value, language} | with_entries(select(.value != null))]}
             else {} end)
          + (if $s.project_level then {floorLevel: $s.project_level} else {} end)
          + ([$s.names[] | select(.name_kind == "historical")] as $hist
             | if ($hist | length) > 0 then
                 {historicalNames: [$hist[] | {name: .value}
                    + (if .source_label then {source: .source_label} else {} end)]}
               else {} end))
        }
    ],

    historicalPlaces: [
      $d.historical_spaces[] | . as $h
      | (targets($rel; $h.id; "candidate_correspondence") | only("candidate bridge for \($h.id)")) as $cur
      | {
          type: "Feature",
          id: ($h.id | uri),
          geometry: null,
          properties: ({
            crmType: "crm:E53_Place",
            identifier: $h.historical_spec_id,
            name: $h.name_it,
            mappingConfidence: "unconfirmed"
          } + (if $cur then {currentEquivalent: ($cur | uri)} else {} end))
        }
    ],

    photographs: [
      $d.photographs[] | . as $p
      | (targets($rel; $p.id; "archived_under_historical_room") | only("archive membership for \($p.id)")) as $room
      | {
          provType: "Entity",
          id: ($p.id | uri),
          identifier: $p.inventory_id,
          mediaType: ($p.file_extension | media_type),
          crmdigType: "crmdig:D9_Data_Object",
          hdtoType: "hdto:HC7_Digital_Audiovisual_Object"
        } + (if $room then {archivalContext: ($room | uri)} else {} end)
    ],

    documents: [
      $d.documents[] | select(.record_kind == "DIGITAL_DOCUMENT_REFERENCE") | . as $x
      | (targets($rel; $x.id; "catalogued_in_historical_context") | only("context for \($x.id)")) as $room
      | {
          provType: "Entity",
          id: ($x.id | uri),
          identifier: ($x.original_record_id // $x.source_uid),
          crmdigType: "crmdig:D9_Data_Object",
          hdtoType: "hdto:HC5_Digital_Representation"
        } + (if $room then {archivalContext: ($room | uri)} else {} end)
    ],

    # Document-source records: kind of carrier unknown (carrierType left out), modelled as
    # source-carrier because that is what historical-statement.sourceRecord expects.
    sourceCarriers: [
      $d.documents[] | select(.record_kind == "DOCUMENT_SOURCE")
      | {
          type: "SourceCarrier",
          id: (.id | uri),
          crmType: "crm:E22_Human-Made_Object",
          # title is required; an untitled source is labelled by its UID, never by a borrowed title
          title: (.title // .source_uid)
        }
    ],

    statements: [
      $d.documentary_claims[] | . as $c
      | (sources_of($rel; $c.id; "indexes_claim") | only("source document for \($c.id)")) as $doc
      | (targets($rel; $c.id; "indexed_under_historical_room") | only("room for \($c.id)")) as $room
      | {
          type: "HistoricalStatement",
          id: ($c.id | uri),
          statementType: ($c.relation_kind // "documentary claim"),
          sourceRecord: ($doc | uri),
          # nobody has assessed these claims yet
          confidence: "unconfirmed"
        }
        + (if $room then {describedObject: ($room | uri)} else {} end)
        + (if $c.date_as_indexed then {datePeriod: $c.date_as_indexed} else {} end)
    ],

    hbimElements: [
      $d.hbim_elements[] | . as $e
      | (targets($rel; $e.id; "corroborated_in_ifc_export") | only("IFC representation for \($e.id)")) as $rid
      | if $rid == null then error("no IFC representation for \($e.id)") else . end
      | if $e.spatial_mapping_status == "MAPPED" or $e.classification_mapping_status == "MAPPED"
        then error("MAPPED spatial or classification assignments are not supported in v0.1: \($e.id)") else . end
      | $reps[$rid] as $r
      | {
          provType: "Entity",
          id: ("hbim_elements:" + $e.source_element_guid | uri),
          identifier: $e.source_element_guid,
          crmdigType: "crmdig:D9_Data_Object",
          hdtoType: "hdto:HC5_Digital_Representation",
          ifcGlobalId: $r.ifc_global_id,
          ifcClass: $r.ifc_class,
          ifcStepId: $r.step_entity_id,
          ifcTag: $r.ifc_tag,
          modelIdentifier: $r.model_identifier,
          modelSha256: $r.model_sha256,
          sourceCategory: $e.original_category,
          sourceFamilyName: $e.original_family_name,
          sourceTypeName: $e.original_type_name,
          ifcProperties: [$r.measured_properties[] | {
            propertySet: .property_set,
            propertyName: .name,
            valueType: .ifc_value_type,
            value: .value,
            lexicalValue: .source_lexical_value,
            unit: .unit
          }]
        }
        + (if $e.object_mapping_status == "MAPPED" then {isAbout: ($e.managed_object_uid | "managed_objects:" + . | uri)} else {} end)
    ],

    objects: [
      $d.managed_objects[] | . as $o
      | (targets($rel; $o.id; "registered_in_space") | only("space for \($o.id)")) as $sp
      | (targets($rel; $o.id; "registered_classification") | only("classification for \($o.id)")) as $c
      | {
          type: "HumanMadeObject",
          id: ($o.id | uri),
          identifier: $o.readable_code,
          alternativeIdentifiers: [$o.object_uid],
          # heritage-object requires a title; the readable code is the only human-oriented label.
          title: $o.readable_code,
          hdtoType: "hdto:HC3_Tangible_Heritage_Entity"
        }
        + (if $sp then {currentLocation: ($sp | uri)} else {} end)
        + (if $c then {objectType: ($c | uri)} else {} end)
    ],

    # HMD terms, registered Families and Types as SKOS concepts. Type -> Family is broader;
    # Family -> HMD term is only "related" (no evidence of a subsumption). The match properties are
    # used because ogc.skos.concept maps broaderConcepts/relatedConcepts to skos:broaderConcepts and
    # skos:relatedConcepts, which SKOS does not define (skos:broader, skos:related are the terms).
    # skos:broadMatch is a sub-property of skos:broader.
    concepts: (
      [$d.classifications[] | {
         id: (.id | uri), skosType: "Concept", prefLabel: {en: .name_en}, notation: .token,
         note: ["Source status: role \(.role); individual approval \(.individual_approval); production active \(.production_active)."]
       }]
      + [$d.families[] | . as $f | {
         id: ($f.id | uri), skosType: "Concept", prefLabel: $f.source_name, notation: $f.family_uid,
         note: ["Source status: \($f.role); \($f.source_status // "no status")."]
       } + (targets($rel; $f.id; "registered_classification") as $t
            | if ($t | length) > 0 then {relatedMatch: [$t[] | uri]} else {} end)]
      + [$d.types[] | . as $t | {
         id: ($t.id | uri), skosType: "Concept", prefLabel: $t.source_name, notation: $t.type_uid,
         broadMatch: [targets($rel; $t.id; "type_of_registered_family")[] | uri],
         note: ["Source status: \($t.role); \($t.source_status // "no status")."]
       }]
    )
  }

# One JSON-LD graph: every member is an instance of its own block.
| {graph: [.[][]]}
