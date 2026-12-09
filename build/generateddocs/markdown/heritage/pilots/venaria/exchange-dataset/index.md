
# Venaria Pilot Exchange Dataset (Schema)

`ogc.heritage.pilots.venaria.exchange-dataset` *v0.1*

Partner-aligned JSON structure of the POLITO Venaria pilot extract: current and historical spaces, archival photograph and document metadata, selected HBIM elements with IFC representations, managed heritage objects, classification terms, typed relationships and source provenance. No semantics; transformed to heritage blocks by a jq transform.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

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

## Examples

### Synthetic Venaria-style dataset
A small, fully invented dataset with the same structure as the partner extract: three spaces (one with a leading-zero source code, one with a null level), two historical rooms with unapproved candidate bridges, three photograph memberships, one titled document pointer, two untitled document sources with their claims, two unmapped HBIM elements with IFC representations (a stair with typed properties, a floor), one managed object with a reference Family and Type, three classification terms and the source editions. All identifiers, names, numbers and digests are made up.
#### json
```json
{
  "dataset_id": "SYNTHETIC_VENARIA_STYLE_EXAMPLE",
  "version": "0.0",
  "date": "2026-12-09",
  "rights_status": "SYNTHETIC_NO_RIGHTS_ISSUES",
  "formal_commit": "0123456789abcdef0123456789abcdef01234567",
  "spaces": [
    {
      "id": "spaces:L1-SYN0001",
      "sources": [
        {
          "source_id": "FORMAL",
          "selector": "formal_spatial_register/Entity_ID=L1-SYN0001"
        }
      ],
      "spatial_entity_id": "L1-SYN0001",
      "formal_code": "SYN-ALP-L1-0001",
      "building_code": "ALP",
      "source_code": "R1",
      "project_level": "Example main level",
      "source_status": "Issued",
      "names": [
        {
          "value": "Sala di Prova",
          "language": "it",
          "name_kind": "historical",
          "source_label": "SYN-MAP-A"
        },
        {
          "value": "Test Hall",
          "language": "en",
          "name_kind": "guide",
          "source_label": "SYN-GUIDE"
        },
        {
          "value": "Sala di Prova",
          "language": "it",
          "name_kind": "guide",
          "source_label": "SYN-GUIDE"
        }
      ]
    },
    {
      "id": "spaces:L1-SYN0002",
      "sources": [
        {
          "source_id": "FORMAL",
          "selector": "formal_spatial_register/Entity_ID=L1-SYN0002"
        }
      ],
      "spatial_entity_id": "L1-SYN0002",
      "formal_code": "SYN-BET-L1-0002",
      "building_code": "BET",
      "source_code": "R2",
      "project_level": null,
      "source_status": "Issued",
      "names": []
    },
    {
      "id": "spaces:L1-SYN0003",
      "sources": [
        {
          "source_id": "FORMAL",
          "selector": "formal_spatial_register/Entity_ID=L1-SYN0003"
        }
      ],
      "spatial_entity_id": "L1-SYN0003",
      "formal_code": "SYN-GAM-L1-0003",
      "building_code": "GAM",
      "source_code": "007",
      "project_level": "Example ground level",
      "source_status": "Issued",
      "names": []
    }
  ],
  "historical_spaces": [
    {
      "id": "historical_spaces:9001",
      "sources": [
        {
          "source_id": "SPEC",
          "selector": "rooms/Historical_SPEC_ID=9001"
        }
      ],
      "historical_spec_id": "9001",
      "source_room_code": "R1",
      "name_it": "Sala di prova storica",
      "building_or_sector": "Palazzo Alpha",
      "level_it": "Piano di Prova",
      "identity_status": "SYN_IDENTITY_STATUS"
    },
    {
      "id": "historical_spaces:9002",
      "sources": [
        {
          "source_id": "SPEC",
          "selector": "rooms/Historical_SPEC_ID=9002"
        }
      ],
      "historical_spec_id": "9002",
      "source_room_code": "R2",
      "name_it": "Loggia di esempio",
      "building_or_sector": "Palazzo Beta",
      "level_it": "Piano di Prova",
      "identity_status": "SYN_IDENTITY_STATUS"
    }
  ],
  "historical_room_mappings": [
    {
      "id": "historical_room_mappings:REVIEW-synA",
      "sources": [
        {
          "source_id": "BRIDGE",
          "selector": "links/reviewLinkId=REVIEW-synA"
        }
      ],
      "review_link_id": "REVIEW-synA",
      "historical_space_id": "historical_spaces:9001",
      "current_space_id": "spaces:L1-SYN0001",
      "proposed_relation": "SYN_CANDIDATE_KIND",
      "cardinality": "SYN_CANDIDATE_KIND",
      "physical_change_event": "SYN_UNDETERMINED",
      "source_status": "SYN_REVIEW_STATUS",
      "approved": false,
      "decision": null
    },
    {
      "id": "historical_room_mappings:REVIEW-synB",
      "sources": [
        {
          "source_id": "BRIDGE",
          "selector": "links/reviewLinkId=REVIEW-synB"
        }
      ],
      "review_link_id": "REVIEW-synB",
      "historical_space_id": "historical_spaces:9002",
      "current_space_id": "spaces:L1-SYN0002",
      "proposed_relation": "SYN_CANDIDATE_KIND",
      "cardinality": "SYN_CANDIDATE_KIND",
      "physical_change_event": "SYN_UNDETERMINED",
      "source_status": "SYN_REVIEW_STATUS",
      "approved": false,
      "decision": null
    }
  ],
  "photographs": [
    {
      "id": "photographs:SYN-INV-000001",
      "sources": [
        {
          "source_id": "PHOTO",
          "selector": "files/inventoryId=SYN-INV-000001"
        }
      ],
      "inventory_id": "SYN-INV-000001",
      "file_extension": ".jpg",
      "source_reference_ids": "SYN-IMGREF-001",
      "legacy_source_object_ids": "101",
      "evidence_type": "SYN_EVIDENCE_TYPE",
      "archive_status": "SYN_ARCHIVE_STATUS",
      "conflict_hold": false,
      "current_space_approved": false
    },
    {
      "id": "photographs:SYN-INV-000002",
      "sources": [
        {
          "source_id": "PHOTO",
          "selector": "files/inventoryId=SYN-INV-000002"
        }
      ],
      "inventory_id": "SYN-INV-000002",
      "file_extension": ".jpg",
      "source_reference_ids": "SYN-IMGREF-002",
      "legacy_source_object_ids": "102",
      "evidence_type": "SYN_EVIDENCE_TYPE",
      "archive_status": "SYN_ARCHIVE_STATUS",
      "conflict_hold": false,
      "current_space_approved": false
    },
    {
      "id": "photographs:SYN-INV-000003",
      "sources": [
        {
          "source_id": "PHOTO",
          "selector": "files/inventoryId=SYN-INV-000003"
        }
      ],
      "inventory_id": "SYN-INV-000003",
      "file_extension": ".jpg",
      "source_reference_ids": "SYN-IMGREF-003",
      "legacy_source_object_ids": "103",
      "evidence_type": "SYN_EVIDENCE_TYPE",
      "archive_status": "SYN_ARCHIVE_STATUS",
      "conflict_hold": false,
      "current_space_approved": false
    }
  ],
  "documents": [
    {
      "id": "documents:syn-doc-0001",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "record/syn-doc-0001"
        }
      ],
      "source_uid": "syn-doc-0001",
      "original_record_id": "SYN-REC-0001",
      "record_kind": "DIGITAL_DOCUMENT_REFERENCE",
      "title": "Digital document pointer (synthetic)",
      "title_availability": "READABLE",
      "source_status": "SYN_SOURCE_STATUS",
      "spatial_approval": "SYN_UNAPPROVED"
    },
    {
      "id": "documents:syn-doc-0002",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "document/syn-doc-0002"
        }
      ],
      "source_uid": "syn-doc-0002",
      "original_record_id": null,
      "record_kind": "DOCUMENT_SOURCE",
      "title": null,
      "title_availability": "MISSING",
      "source_status": null,
      "spatial_approval": null
    },
    {
      "id": "documents:syn-doc-0003",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "document/syn-doc-0003"
        }
      ],
      "source_uid": "syn-doc-0003",
      "original_record_id": null,
      "record_kind": "DOCUMENT_SOURCE",
      "title": null,
      "title_availability": "MISSING",
      "source_status": null,
      "spatial_approval": null
    }
  ],
  "documentary_claims": [
    {
      "id": "documentary_claims:SYN-REL-0001",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "claim/SYN-REL-0001"
        }
      ],
      "claim_id": "SYN-REL-0001",
      "relation_kind": "synthetic index relation",
      "date_as_indexed": "1990-01-02",
      "native_status": "SYNTHETIC_DOCUMENTARY_ACCOUNT",
      "disposition": "SYN_DISPOSITION"
    },
    {
      "id": "documentary_claims:SYN-REL-0002",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "claim/SYN-REL-0002"
        }
      ],
      "claim_id": "SYN-REL-0002",
      "relation_kind": "synthetic index relation",
      "date_as_indexed": "1991-03-04",
      "native_status": "SYNTHETIC_DOCUMENTARY_ACCOUNT",
      "disposition": "SYN_DISPOSITION"
    }
  ],
  "hbim_elements": [
    {
      "id": "hbim_elements:SynGuid000000000000001",
      "sources": [
        {
          "source_id": "SCHEDULE",
          "selector": "logical row 2001"
        },
        {
          "source_id": "OBS",
          "selector": "elements/SynGuid000000000000001"
        }
      ],
      "source_element_guid": "SynGuid000000000000001",
      "schedule_row": "2001",
      "source_model_id": null,
      "source_edition_sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
      "native_revit_element_id": null,
      "revit_unique_id": null,
      "original_category": "Stairs",
      "original_family_name": "Stair",
      "original_type_name": "SYN_Stair_Type_A",
      "source_type_guid": "SynTypeGuid0000000001",
      "legacy_object_reference": null,
      "legacy_type_group_id": null,
      "legacy_import_status": null,
      "source_comparison": "SYN_COMPARISON",
      "spatial_entity_id": null,
      "spatial_mapping_status": "NOT_MAPPED",
      "managed_object_uid": null,
      "object_mapping_status": "NOT_MAPPED",
      "hmd_id": null,
      "classification_mapping_status": "NOT_MAPPED",
      "hmd_candidate_ids": [
        "HMD-902"
      ],
      "properties": [
        {
          "source_field": "Type Mark",
          "value": "",
          "unit": null,
          "unit_status": "NOT_SUPPLIED"
        },
        {
          "source_field": "Type IFC Predefined Type",
          "value": "",
          "unit": null,
          "unit_status": "NOT_SUPPLIED"
        },
        {
          "source_field": "Classification.Uniclass.Ss.Number",
          "value": "",
          "unit": null,
          "unit_status": "NOT_SUPPLIED"
        }
      ]
    },
    {
      "id": "hbim_elements:SynGuid000000000000002",
      "sources": [
        {
          "source_id": "SCHEDULE",
          "selector": "logical row 2002"
        },
        {
          "source_id": "OBS",
          "selector": "elements/SynGuid000000000000002"
        }
      ],
      "source_element_guid": "SynGuid000000000000002",
      "schedule_row": "2002",
      "source_model_id": null,
      "source_edition_sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
      "native_revit_element_id": null,
      "revit_unique_id": null,
      "original_category": "Floors",
      "original_family_name": "Floor",
      "original_type_name": "SYN_Floor_Type_B",
      "source_type_guid": "SynTypeGuid0000000002",
      "legacy_object_reference": null,
      "legacy_type_group_id": null,
      "legacy_import_status": null,
      "source_comparison": "SYN_COMPARISON",
      "spatial_entity_id": null,
      "spatial_mapping_status": "NOT_MAPPED",
      "managed_object_uid": null,
      "object_mapping_status": "NOT_MAPPED",
      "hmd_id": null,
      "classification_mapping_status": "NOT_MAPPED",
      "hmd_candidate_ids": [
        "HMD-903"
      ],
      "properties": [
        {
          "source_field": "Type Mark",
          "value": "",
          "unit": null,
          "unit_status": "NOT_SUPPLIED"
        },
        {
          "source_field": "Type IFC Predefined Type",
          "value": "",
          "unit": null,
          "unit_status": "NOT_SUPPLIED"
        },
        {
          "source_field": "Classification.Uniclass.Ss.Number",
          "value": "",
          "unit": null,
          "unit_status": "NOT_SUPPLIED"
        }
      ]
    }
  ],
  "source_families": [
    {
      "id": "source_families:[\"CURRENT\",\"Stairs\",\"Stair\"]",
      "sources": [
        {
          "source_id": "OBS",
          "selector": "currentFamilies/[\"CURRENT\",\"Stairs\",\"Stair\"]"
        }
      ],
      "source_group_key": "[\"CURRENT\", \"Stairs\", \"Stair\"]",
      "original_family_name": "Stair",
      "original_category": "Stairs",
      "native_identity_status": "OPEN"
    },
    {
      "id": "source_families:[\"CURRENT\",\"Floors\",\"Floor\"]",
      "sources": [
        {
          "source_id": "OBS",
          "selector": "currentFamilies/[\"CURRENT\",\"Floors\",\"Floor\"]"
        }
      ],
      "source_group_key": "[\"CURRENT\", \"Floors\", \"Floor\"]",
      "original_family_name": "Floor",
      "original_category": "Floors",
      "native_identity_status": "OPEN"
    }
  ],
  "source_types": [
    {
      "id": "source_types:SynTypeGuid0000000001",
      "sources": [
        {
          "source_id": "OBS",
          "selector": "currentTypes/SynTypeGuid0000000001"
        }
      ],
      "type_ifc_guid": "SynTypeGuid0000000001",
      "original_type_name": "SYN_Stair_Type_A",
      "source_family_id": "source_families:[\"CURRENT\",\"Stairs\",\"Stair\"]",
      "original_category": "Stairs",
      "review_status": "SYN_REVIEW_ONLY"
    },
    {
      "id": "source_types:SynTypeGuid0000000002",
      "sources": [
        {
          "source_id": "OBS",
          "selector": "currentTypes/SynTypeGuid0000000002"
        }
      ],
      "type_ifc_guid": "SynTypeGuid0000000002",
      "original_type_name": "SYN_Floor_Type_B",
      "source_family_id": "source_families:[\"CURRENT\",\"Floors\",\"Floor\"]",
      "original_category": "Floors",
      "review_status": "SYN_REVIEW_ONLY"
    }
  ],
  "digital_representations": [
    {
      "id": "digital_representations:SynGuid000000000000001",
      "sources": [
        {
          "source_id": "IFC",
          "selector": "#2011"
        }
      ],
      "model_identifier": "SYN-MODEL-EXAMPLE_Complete",
      "model_sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
      "ifc_global_id": "SynGuid000000000000001",
      "step_entity_id": "2011",
      "ifc_class": "IFCSTAIR",
      "ifc_tag": "902001",
      "match_basis": "SYN_MATCH_BASIS",
      "registered_representation_uid": null,
      "measured_properties": [
        {
          "property_set": "Pset_StairCommon",
          "name": "IsExternal",
          "ifc_value_type": "IFCBOOLEAN",
          "value": false,
          "source_lexical_value": ".F.",
          "unit": null,
          "relation_step": "2021",
          "property_set_step": "2018",
          "property_step": "501",
          "unit_step": null
        },
        {
          "property_set": "Pset_StairCommon",
          "name": "NumberOfRiser",
          "ifc_value_type": "IFCCOUNTMEASURE",
          "value": 4,
          "source_lexical_value": "4.",
          "unit": "1",
          "relation_step": "2021",
          "property_set_step": "2018",
          "property_step": "502",
          "unit_step": null
        },
        {
          "property_set": "Pset_StairCommon",
          "name": "RiserHeight",
          "ifc_value_type": "IFCPOSITIVELENGTHMEASURE",
          "value": 150.0,
          "source_lexical_value": "150.",
          "unit": "mm",
          "relation_step": "2021",
          "property_set_step": "2018",
          "property_step": "503",
          "unit_step": "9"
        }
      ]
    },
    {
      "id": "digital_representations:SynGuid000000000000002",
      "sources": [
        {
          "source_id": "IFC",
          "selector": "#2012"
        }
      ],
      "model_identifier": "SYN-MODEL-EXAMPLE_Complete",
      "model_sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
      "ifc_global_id": "SynGuid000000000000002",
      "step_entity_id": "2012",
      "ifc_class": "IFCSLAB",
      "ifc_tag": "902002",
      "match_basis": "SYN_MATCH_BASIS",
      "registered_representation_uid": null,
      "measured_properties": [
        {
          "property_set": "Pset_SlabCommon",
          "name": "IsExternal",
          "ifc_value_type": "IFCBOOLEAN",
          "value": false,
          "source_lexical_value": ".F.",
          "unit": null,
          "relation_step": "2022",
          "property_set_step": "2019",
          "property_step": "501",
          "unit_step": null
        }
      ]
    }
  ],
  "managed_objects": [
    {
      "id": "managed_objects:SYN-OBJECT-0001",
      "sources": [
        {
          "source_id": "DAILY",
          "selector": "objects/SYN-OBJECT-0001"
        }
      ],
      "object_uid": "SYN-OBJECT-0001",
      "readable_code": "SYN_GAM_EXT_Wall_X1",
      "spatial_entity_id": "L1-SYN0003",
      "building_code": "GAM",
      "side": "SIDE_A",
      "hmd_id": "HMD-901",
      "carrier": "SYN_CARRIER",
      "source_status": "SYN_DRAFT_STATUS_A"
    }
  ],
  "families": [
    {
      "id": "families:SYN-FAMILY-0001",
      "sources": [
        {
          "source_id": "DAILY",
          "selector": "families/SYN-FAMILY-0001"
        }
      ],
      "family_uid": "SYN-FAMILY-0001",
      "source_name": "SYN_GAM_EXT_Wall_01",
      "building_code": "GAM",
      "side": "SIDE_A",
      "hmd_id": "HMD-901",
      "role": "REFERENCE",
      "source_status": "SYN_DRAFT_STATUS_A"
    }
  ],
  "types": [
    {
      "id": "types:SYN-TYPE-0001",
      "sources": [
        {
          "source_id": "DAILY",
          "selector": "types/SYN-TYPE-0001"
        }
      ],
      "type_uid": "SYN-TYPE-0001",
      "family_uid": "SYN-FAMILY-0001",
      "source_name": "SYN_REF_TYPE",
      "role": "SYN_TYPE_ROLE",
      "source_status": "SYN_DRAFT_STATUS_B"
    }
  ],
  "classifications": [
    {
      "id": "classifications:HMD-901",
      "sources": [
        {
          "source_id": "HMD",
          "selector": "HMD-901"
        }
      ],
      "hmd_id": "HMD-901",
      "name_en": "Synthetic partition",
      "token": "SynPartition",
      "role": "SYN_TERM_ROLE",
      "individual_approval": "NO",
      "production_active": "NO"
    },
    {
      "id": "classifications:HMD-902",
      "sources": [
        {
          "source_id": "HMD",
          "selector": "HMD-902"
        }
      ],
      "hmd_id": "HMD-902",
      "name_en": "Synthetic stair",
      "token": "SynStair",
      "role": "SYN_TERM_ROLE",
      "individual_approval": "NO",
      "production_active": "NO"
    },
    {
      "id": "classifications:HMD-903",
      "sources": [
        {
          "source_id": "HMD",
          "selector": "HMD-903"
        }
      ],
      "hmd_id": "HMD-903",
      "name_en": "Synthetic floor",
      "token": "SynFloor",
      "role": "SYN_TERM_ROLE",
      "individual_approval": "NO",
      "production_active": "NO"
    }
  ],
  "relationships": [
    {
      "id": "relationships:3e5dd43ddacb4e73e4f85423",
      "sources": [
        {
          "source_id": "BRIDGE",
          "selector": "links/reviewLinkId=REVIEW-synA"
        }
      ],
      "subject_id": "historical_spaces:9001",
      "predicate": "candidate_correspondence",
      "object_id": "spaces:L1-SYN0001",
      "status": "CANDIDATE",
      "source_status": "SYN_REVIEW_STATUS"
    },
    {
      "id": "relationships:0ab2df1e50cf6002ae105cdd",
      "sources": [
        {
          "source_id": "BRIDGE",
          "selector": "links/reviewLinkId=REVIEW-synB"
        }
      ],
      "subject_id": "historical_spaces:9002",
      "predicate": "candidate_correspondence",
      "object_id": "spaces:L1-SYN0002",
      "status": "CANDIDATE",
      "source_status": "SYN_REVIEW_STATUS"
    },
    {
      "id": "relationships:c7688d241d9496987d574253",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/archived_under_historical_room"
        }
      ],
      "subject_id": "photographs:SYN-INV-000001",
      "predicate": "archived_under_historical_room",
      "object_id": "historical_spaces:9001",
      "status": "ARCHIVAL_MEMBERSHIP",
      "source_status": "SYN_ARCHIVE_STATUS"
    },
    {
      "id": "relationships:95e5089de82c8b7b5f2d7561",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/archived_under_historical_room"
        }
      ],
      "subject_id": "photographs:SYN-INV-000002",
      "predicate": "archived_under_historical_room",
      "object_id": "historical_spaces:9001",
      "status": "ARCHIVAL_MEMBERSHIP",
      "source_status": "SYN_ARCHIVE_STATUS"
    },
    {
      "id": "relationships:498574bd13575f50bb8fb9d2",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/archived_under_historical_room"
        }
      ],
      "subject_id": "photographs:SYN-INV-000003",
      "predicate": "archived_under_historical_room",
      "object_id": "historical_spaces:9002",
      "status": "ARCHIVAL_MEMBERSHIP",
      "source_status": "SYN_ARCHIVE_STATUS"
    },
    {
      "id": "relationships:ce60f68e086f5a9b69255383",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/indexes_claim"
        }
      ],
      "subject_id": "documents:syn-doc-0002",
      "predicate": "indexes_claim",
      "object_id": "documentary_claims:SYN-REL-0001",
      "status": "SOURCE_INDEX",
      "source_status": null
    },
    {
      "id": "relationships:6b265f756b451d59d5a700f4",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/indexed_under_historical_room"
        }
      ],
      "subject_id": "documentary_claims:SYN-REL-0001",
      "predicate": "indexed_under_historical_room",
      "object_id": "historical_spaces:9002",
      "status": "ARCHIVAL_CONTEXT",
      "source_status": null
    },
    {
      "id": "relationships:4cf80780f2a46eac24b1509d",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/indexes_claim"
        }
      ],
      "subject_id": "documents:syn-doc-0003",
      "predicate": "indexes_claim",
      "object_id": "documentary_claims:SYN-REL-0002",
      "status": "SOURCE_INDEX",
      "source_status": null
    },
    {
      "id": "relationships:c0c1f1134316258ff25da2a8",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/indexed_under_historical_room"
        }
      ],
      "subject_id": "documentary_claims:SYN-REL-0002",
      "predicate": "indexed_under_historical_room",
      "object_id": "historical_spaces:9002",
      "status": "ARCHIVAL_CONTEXT",
      "source_status": null
    },
    {
      "id": "relationships:e4021828feb002fcf9c015a6",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/catalogued_in_historical_context"
        }
      ],
      "subject_id": "documents:syn-doc-0001",
      "predicate": "catalogued_in_historical_context",
      "object_id": "historical_spaces:9001",
      "status": "ARCHIVAL_CONTEXT",
      "source_status": null
    },
    {
      "id": "relationships:cc9d46475f3993b5d8dbf6ab",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/type_in_source_family_group"
        }
      ],
      "subject_id": "source_types:SynTypeGuid0000000001",
      "predicate": "type_in_source_family_group",
      "object_id": "source_families:[\"CURRENT\",\"Stairs\",\"Stair\"]",
      "status": "EXPORT_GROUP",
      "source_status": null
    },
    {
      "id": "relationships:8974a02e2c8a91746a51288d",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/has_exported_type"
        }
      ],
      "subject_id": "hbim_elements:SynGuid000000000000001",
      "predicate": "has_exported_type",
      "object_id": "source_types:SynTypeGuid0000000001",
      "status": "EXPORT_MEMBERSHIP",
      "source_status": null
    },
    {
      "id": "relationships:83f16e49e58620c7259c6f7a",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/corroborated_in_ifc_export"
        }
      ],
      "subject_id": "hbim_elements:SynGuid000000000000001",
      "predicate": "corroborated_in_ifc_export",
      "object_id": "digital_representations:SynGuid000000000000001",
      "status": "EXACT_IDENTIFIER_MATCH",
      "source_status": null
    },
    {
      "id": "relationships:d7ca0c2ecd44d2b48de2b81d",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/classification_review_hint"
        }
      ],
      "subject_id": "hbim_elements:SynGuid000000000000001",
      "predicate": "classification_review_hint",
      "object_id": "classifications:HMD-902",
      "status": "CANDIDATE",
      "source_status": null
    },
    {
      "id": "relationships:8c6e524de3bdfe27c8187911",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/type_in_source_family_group"
        }
      ],
      "subject_id": "source_types:SynTypeGuid0000000002",
      "predicate": "type_in_source_family_group",
      "object_id": "source_families:[\"CURRENT\",\"Floors\",\"Floor\"]",
      "status": "EXPORT_GROUP",
      "source_status": null
    },
    {
      "id": "relationships:d056a9d1fbf0001054df293c",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/has_exported_type"
        }
      ],
      "subject_id": "hbim_elements:SynGuid000000000000002",
      "predicate": "has_exported_type",
      "object_id": "source_types:SynTypeGuid0000000002",
      "status": "EXPORT_MEMBERSHIP",
      "source_status": null
    },
    {
      "id": "relationships:635d6878dc0f4405da3b8118",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/corroborated_in_ifc_export"
        }
      ],
      "subject_id": "hbim_elements:SynGuid000000000000002",
      "predicate": "corroborated_in_ifc_export",
      "object_id": "digital_representations:SynGuid000000000000002",
      "status": "EXACT_IDENTIFIER_MATCH",
      "source_status": null
    },
    {
      "id": "relationships:8fd264020dac5bb57607d6d0",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/classification_review_hint"
        }
      ],
      "subject_id": "hbim_elements:SynGuid000000000000002",
      "predicate": "classification_review_hint",
      "object_id": "classifications:HMD-903",
      "status": "CANDIDATE",
      "source_status": null
    },
    {
      "id": "relationships:599c817f45c6e907201501a8",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/registered_in_space"
        }
      ],
      "subject_id": "managed_objects:SYN-OBJECT-0001",
      "predicate": "registered_in_space",
      "object_id": "spaces:L1-SYN0003",
      "status": "RESEARCH_DRAFT",
      "source_status": "SYN_DRAFT_STATUS_A"
    },
    {
      "id": "relationships:a05a9364e7407ca1d32152b7",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/registered_classification"
        }
      ],
      "subject_id": "managed_objects:SYN-OBJECT-0001",
      "predicate": "registered_classification",
      "object_id": "classifications:HMD-901",
      "status": "RESEARCH_DRAFT",
      "source_status": "SYN_DRAFT_STATUS_A"
    },
    {
      "id": "relationships:b7a4d1ddda87cd6e3647d70a",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/registered_classification"
        }
      ],
      "subject_id": "families:SYN-FAMILY-0001",
      "predicate": "registered_classification",
      "object_id": "classifications:HMD-901",
      "status": "RESEARCH_DRAFT",
      "source_status": "SYN_DRAFT_STATUS_A"
    },
    {
      "id": "relationships:a6c3f403f3b7dc0f0bbc2248",
      "sources": [
        {
          "source_id": "RESEARCH",
          "selector": "edge/type_of_registered_family"
        }
      ],
      "subject_id": "types:SYN-TYPE-0001",
      "predicate": "type_of_registered_family",
      "object_id": "families:SYN-FAMILY-0001",
      "status": "RESEARCH_DRAFT",
      "source_status": "SYN_DRAFT_STATUS_B"
    }
  ],
  "provenance": [
    {
      "id": "FORMAL",
      "title": "Synthetic spatial register",
      "version": "1.0",
      "sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
    },
    {
      "id": "SPEC",
      "title": "Synthetic historical index",
      "version": "1.0",
      "sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
    },
    {
      "id": "SCHEDULE",
      "title": "Synthetic schedule export",
      "version": "1",
      "sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
    },
    {
      "id": "IFC",
      "title": "Synthetic IFC export",
      "version": "1",
      "sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
    },
    {
      "id": "DAILY",
      "title": "Synthetic research register",
      "version": "0.1",
      "sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
    },
    {
      "id": "HMD",
      "title": null,
      "version": "0.1",
      "sha256": "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
    }
  ]
}

```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Venaria pilot exchange dataset
description: 'Partner-aligned exchange structure for the POLITO Venaria pilot extract:
  current and historical spaces, archival photograph/document metadata, selected HBIM
  elements with IFC representations, managed heritage objects, classification terms,
  typed relationships and source provenance. Derived from the partner''s own JSON
  Schema; carries no semantics. Graph-wide key uniqueness and reference resolution
  are not expressible in JSON Schema.'
type: object
$defs:
  source_pointer:
    type: object
    properties:
      source_id:
        enum:
        - FORMAL
        - HMD
        - INDEX
        - SPEC
        - BRIDGE
        - APPROVAL
        - MEMBER
        - PHOTO
        - LEGACY_STATE
        - SCHEDULE
        - OBS
        - LEGACY
        - BOUND
        - MODEL
        - IFC
        - RESEARCH
        - DAILY
      selector:
        type: string
        minLength: 1
    required:
    - source_id
    - selector
    additionalProperties: false
  space_name:
    type: object
    properties:
      value:
        type: string
        minLength: 1
      language:
        type:
        - string
        - 'null'
        minLength: 1
      name_kind:
        type: string
        minLength: 1
      source_label:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - value
    - language
    - name_kind
    - source_label
    additionalProperties: false
  schedule_cell:
    type: object
    properties:
      source_field:
        type: string
        minLength: 1
      value:
        type: string
      unit:
        type:
        - string
        - 'null'
        minLength: 1
      unit_status:
        const: NOT_SUPPLIED
    required:
    - source_field
    - value
    - unit
    - unit_status
    additionalProperties: false
  ifc_property:
    type: object
    properties:
      property_set:
        type: string
        minLength: 1
      name:
        type: string
        minLength: 1
      ifc_value_type:
        type: string
        minLength: 1
      value:
        type:
        - number
        - boolean
      source_lexical_value:
        type: string
        minLength: 1
      unit:
        enum:
        - mm
        - '1'
        - null
      relation_step:
        type: string
        minLength: 1
      property_set_step:
        type: string
        minLength: 1
      property_step:
        type: string
        minLength: 1
      unit_step:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - property_set
    - name
    - ifc_value_type
    - value
    - source_lexical_value
    - unit
    - relation_step
    - property_set_step
    - property_step
    - unit_step
    additionalProperties: false
    allOf:
    - if:
        properties:
          ifc_value_type:
            const: IFCBOOLEAN
      then:
        properties:
          value:
            type: boolean
          unit:
            const: null
    - if:
        properties:
          ifc_value_type:
            const: IFCCOUNTMEASURE
      then:
        properties:
          value:
            type: integer
          unit:
            const: '1'
    - if:
        properties:
          ifc_value_type:
            const: IFCPOSITIVELENGTHMEASURE
      then:
        properties:
          value:
            type: number
          unit:
            const: mm
    - if:
        properties:
          ifc_value_type:
            const: IFCLENGTHMEASURE
      then:
        properties:
          value:
            type: number
          unit:
            const: mm
  spaces:
    type: object
    properties:
      id:
        type: string
        pattern: ^spaces:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      spatial_entity_id:
        type: string
        minLength: 1
      formal_code:
        type: string
        minLength: 1
      building_code:
        type: string
        minLength: 1
      source_code:
        type: string
        minLength: 1
      project_level:
        type:
        - string
        - 'null'
        minLength: 1
      source_status:
        type:
        - string
        - 'null'
        minLength: 1
      names:
        type: array
        items:
          $ref: '#/$defs/space_name'
    required:
    - id
    - sources
    - spatial_entity_id
    - formal_code
    - building_code
    - source_code
    - project_level
    - source_status
    - names
    additionalProperties: false
  historical_spaces:
    type: object
    properties:
      id:
        type: string
        pattern: ^historical_spaces:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      historical_spec_id:
        type: string
        minLength: 1
      source_room_code:
        type: string
        minLength: 1
      name_it:
        type: string
        minLength: 1
      building_or_sector:
        type: string
        minLength: 1
      level_it:
        type: string
        minLength: 1
      identity_status:
        type: string
        minLength: 1
    required:
    - id
    - sources
    - historical_spec_id
    - source_room_code
    - name_it
    - building_or_sector
    - level_it
    - identity_status
    additionalProperties: false
  historical_room_mappings:
    type: object
    properties:
      id:
        type: string
        pattern: ^historical_room_mappings:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      review_link_id:
        type: string
        minLength: 1
      historical_space_id:
        type: string
        minLength: 1
      current_space_id:
        type: string
        minLength: 1
      proposed_relation:
        type: string
        minLength: 1
      cardinality:
        type: string
        minLength: 1
      physical_change_event:
        type: string
        minLength: 1
      source_status:
        type:
        - string
        - 'null'
        minLength: 1
      approved:
        const: false
      decision:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - id
    - sources
    - review_link_id
    - historical_space_id
    - current_space_id
    - proposed_relation
    - cardinality
    - physical_change_event
    - source_status
    - approved
    - decision
    additionalProperties: false
  photographs:
    type: object
    properties:
      id:
        type: string
        pattern: ^photographs:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      inventory_id:
        type: string
        minLength: 1
      file_extension:
        type: string
        minLength: 1
      source_reference_ids:
        type: string
        minLength: 1
      legacy_source_object_ids:
        type: string
        minLength: 1
      evidence_type:
        type: string
        minLength: 1
      archive_status:
        type: string
        minLength: 1
      conflict_hold:
        type: boolean
      current_space_approved:
        const: false
    required:
    - id
    - sources
    - inventory_id
    - file_extension
    - source_reference_ids
    - legacy_source_object_ids
    - evidence_type
    - archive_status
    - conflict_hold
    - current_space_approved
    additionalProperties: false
  documents:
    type: object
    properties:
      id:
        type: string
        pattern: ^documents:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      source_uid:
        type: string
        minLength: 1
      original_record_id:
        type:
        - string
        - 'null'
        minLength: 1
      record_kind:
        type: string
        minLength: 1
      title:
        type:
        - string
        - 'null'
        minLength: 1
      title_availability:
        type: string
        minLength: 1
      source_status:
        type:
        - string
        - 'null'
        minLength: 1
      spatial_approval:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - id
    - sources
    - source_uid
    - original_record_id
    - record_kind
    - title
    - title_availability
    - source_status
    - spatial_approval
    additionalProperties: false
  documentary_claims:
    type: object
    properties:
      id:
        type: string
        pattern: ^documentary_claims:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      claim_id:
        type: string
        minLength: 1
      relation_kind:
        type:
        - string
        - 'null'
        minLength: 1
      date_as_indexed:
        type:
        - string
        - 'null'
        minLength: 1
      native_status:
        type:
        - string
        - 'null'
        minLength: 1
      disposition:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - id
    - sources
    - claim_id
    - relation_kind
    - date_as_indexed
    - native_status
    - disposition
    additionalProperties: false
  hbim_elements:
    type: object
    properties:
      id:
        type: string
        pattern: ^hbim_elements:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      source_element_guid:
        type: string
        minLength: 1
      schedule_row:
        type: string
        minLength: 1
      source_model_id:
        type:
        - string
        - 'null'
        minLength: 1
      source_edition_sha256:
        type: string
        pattern: ^[0-9a-f]{64}$
      native_revit_element_id:
        type:
        - string
        - 'null'
        minLength: 1
      revit_unique_id:
        type:
        - string
        - 'null'
        minLength: 1
      original_category:
        type: string
        minLength: 1
      original_family_name:
        type: string
        minLength: 1
      original_type_name:
        type: string
        minLength: 1
      source_type_guid:
        type: string
        minLength: 1
      legacy_object_reference:
        type:
        - string
        - 'null'
        minLength: 1
      legacy_type_group_id:
        type:
        - string
        - 'null'
        minLength: 1
      legacy_import_status:
        type:
        - string
        - 'null'
        minLength: 1
      source_comparison:
        type: string
        minLength: 1
      spatial_entity_id:
        type:
        - string
        - 'null'
        minLength: 1
      spatial_mapping_status:
        enum:
        - NOT_MAPPED
        - MAPPED
      managed_object_uid:
        type:
        - string
        - 'null'
        minLength: 1
      object_mapping_status:
        enum:
        - NOT_MAPPED
        - MAPPED
      hmd_id:
        type:
        - string
        - 'null'
        minLength: 1
      classification_mapping_status:
        enum:
        - NOT_MAPPED
        - MAPPED
      hmd_candidate_ids:
        type: array
        items:
          type: string
          pattern: ^HMD-[0-9]{3}$
        uniqueItems: true
      properties:
        type: array
        items:
          $ref: '#/$defs/schedule_cell'
    required:
    - id
    - sources
    - source_element_guid
    - schedule_row
    - source_model_id
    - source_edition_sha256
    - native_revit_element_id
    - revit_unique_id
    - original_category
    - original_family_name
    - original_type_name
    - source_type_guid
    - legacy_object_reference
    - legacy_type_group_id
    - legacy_import_status
    - source_comparison
    - spatial_entity_id
    - spatial_mapping_status
    - managed_object_uid
    - object_mapping_status
    - hmd_id
    - classification_mapping_status
    - hmd_candidate_ids
    - properties
    additionalProperties: false
    allOf:
    - if:
        properties:
          object_mapping_status:
            const: NOT_MAPPED
      then:
        properties:
          managed_object_uid:
            type: 'null'
      else:
        properties:
          managed_object_uid:
            type: string
            minLength: 1
    - if:
        properties:
          spatial_mapping_status:
            const: NOT_MAPPED
      then:
        properties:
          spatial_entity_id:
            type: 'null'
      else:
        properties:
          spatial_entity_id:
            type: string
            minLength: 1
    - if:
        properties:
          classification_mapping_status:
            const: NOT_MAPPED
      then:
        properties:
          hmd_id:
            type: 'null'
      else:
        properties:
          hmd_id:
            type: string
            minLength: 1
  source_families:
    type: object
    properties:
      id:
        type: string
        pattern: ^source_families:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      source_group_key:
        type: string
        minLength: 1
      original_family_name:
        type: string
        minLength: 1
      original_category:
        type: string
        minLength: 1
      native_identity_status:
        type: string
        minLength: 1
    required:
    - id
    - sources
    - source_group_key
    - original_family_name
    - original_category
    - native_identity_status
    additionalProperties: false
  source_types:
    type: object
    properties:
      id:
        type: string
        pattern: ^source_types:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      type_ifc_guid:
        type: string
        minLength: 1
      original_type_name:
        type: string
        minLength: 1
      source_family_id:
        type: string
        minLength: 1
      original_category:
        type: string
        minLength: 1
      review_status:
        type: string
        minLength: 1
    required:
    - id
    - sources
    - type_ifc_guid
    - original_type_name
    - source_family_id
    - original_category
    - review_status
    additionalProperties: false
  digital_representations:
    type: object
    properties:
      id:
        type: string
        pattern: ^digital_representations:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      model_identifier:
        type: string
        minLength: 1
      model_sha256:
        type: string
        pattern: ^[0-9a-f]{64}$
      ifc_global_id:
        type: string
        minLength: 1
      step_entity_id:
        type: string
        minLength: 1
      ifc_class:
        type: string
        minLength: 1
      ifc_tag:
        type: string
        minLength: 1
      match_basis:
        type: string
        minLength: 1
      registered_representation_uid:
        type:
        - string
        - 'null'
        minLength: 1
      measured_properties:
        type: array
        items:
          $ref: '#/$defs/ifc_property'
    required:
    - id
    - sources
    - model_identifier
    - model_sha256
    - ifc_global_id
    - step_entity_id
    - ifc_class
    - ifc_tag
    - match_basis
    - registered_representation_uid
    - measured_properties
    additionalProperties: false
  managed_objects:
    type: object
    properties:
      id:
        type: string
        pattern: ^managed_objects:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      object_uid:
        type: string
        minLength: 1
      readable_code:
        type: string
        minLength: 1
      spatial_entity_id:
        type: string
        minLength: 1
      building_code:
        type: string
        minLength: 1
      side:
        type: string
        minLength: 1
      hmd_id:
        type: string
        minLength: 1
      carrier:
        type: string
        minLength: 1
      source_status:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - id
    - sources
    - object_uid
    - readable_code
    - spatial_entity_id
    - building_code
    - side
    - hmd_id
    - carrier
    - source_status
    additionalProperties: false
  families:
    type: object
    properties:
      id:
        type: string
        pattern: ^families:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      family_uid:
        type: string
        minLength: 1
      source_name:
        type: string
        minLength: 1
      building_code:
        type: string
        minLength: 1
      side:
        type: string
        minLength: 1
      hmd_id:
        type: string
        minLength: 1
      role:
        type: string
        minLength: 1
      source_status:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - id
    - sources
    - family_uid
    - source_name
    - building_code
    - side
    - hmd_id
    - role
    - source_status
    additionalProperties: false
  types:
    type: object
    properties:
      id:
        type: string
        pattern: ^types:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      type_uid:
        type: string
        minLength: 1
      family_uid:
        type: string
        minLength: 1
      source_name:
        type: string
        minLength: 1
      role:
        type: string
        minLength: 1
      source_status:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - id
    - sources
    - type_uid
    - family_uid
    - source_name
    - role
    - source_status
    additionalProperties: false
  classifications:
    type: object
    properties:
      id:
        type: string
        pattern: ^classifications:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      hmd_id:
        type: string
        minLength: 1
      name_en:
        type: string
        minLength: 1
      token:
        type: string
        minLength: 1
      role:
        type: string
        minLength: 1
      individual_approval:
        type: string
        minLength: 1
      production_active:
        type: string
        minLength: 1
    required:
    - id
    - sources
    - hmd_id
    - name_en
    - token
    - role
    - individual_approval
    - production_active
    additionalProperties: false
  relationships:
    type: object
    properties:
      id:
        type: string
        pattern: ^relationships:.+
      sources:
        type: array
        items:
          $ref: '#/$defs/source_pointer'
        minItems: 1
        uniqueItems: true
      subject_id:
        type: string
        minLength: 1
      predicate:
        type: string
        minLength: 1
      object_id:
        type: string
        minLength: 1
      status:
        type: string
        minLength: 1
      source_status:
        type:
        - string
        - 'null'
        minLength: 1
    required:
    - id
    - sources
    - subject_id
    - predicate
    - object_id
    - status
    - source_status
    additionalProperties: false
    oneOf:
    - properties:
        predicate:
          const: candidate_correspondence
        subject_id:
          pattern: '^historical_spaces:'
        object_id:
          pattern: '^spaces:'
        status:
          const: CANDIDATE
    - properties:
        predicate:
          const: archived_under_historical_room
        subject_id:
          pattern: '^photographs:'
        object_id:
          pattern: '^historical_spaces:'
        status:
          const: ARCHIVAL_MEMBERSHIP
    - properties:
        predicate:
          const: catalogued_in_historical_context
        subject_id:
          pattern: '^documents:'
        object_id:
          pattern: '^historical_spaces:'
        status:
          const: ARCHIVAL_CONTEXT
    - properties:
        predicate:
          const: indexes_claim
        subject_id:
          pattern: '^documents:'
        object_id:
          pattern: '^documentary_claims:'
        status:
          const: SOURCE_INDEX
    - properties:
        predicate:
          const: indexed_under_historical_room
        subject_id:
          pattern: '^documentary_claims:'
        object_id:
          pattern: '^historical_spaces:'
        status:
          const: ARCHIVAL_CONTEXT
    - properties:
        predicate:
          const: registered_in_space
        subject_id:
          pattern: '^managed_objects:'
        object_id:
          pattern: '^spaces:'
        status:
          const: RESEARCH_DRAFT
    - properties:
        predicate:
          const: registered_classification
        subject_id:
          pattern: '^families:'
        object_id:
          pattern: '^classifications:'
        status:
          const: RESEARCH_DRAFT
    - properties:
        predicate:
          const: registered_classification
        subject_id:
          pattern: '^managed_objects:'
        object_id:
          pattern: '^classifications:'
        status:
          const: RESEARCH_DRAFT
    - properties:
        predicate:
          const: type_of_registered_family
        subject_id:
          pattern: '^types:'
        object_id:
          pattern: '^families:'
        status:
          const: RESEARCH_DRAFT
    - properties:
        predicate:
          const: type_in_source_family_group
        subject_id:
          pattern: '^source_types:'
        object_id:
          pattern: '^source_families:'
        status:
          const: EXPORT_GROUP
    - properties:
        predicate:
          const: has_exported_type
        subject_id:
          pattern: '^hbim_elements:'
        object_id:
          pattern: '^source_types:'
        status:
          const: EXPORT_MEMBERSHIP
    - properties:
        predicate:
          const: classification_review_hint
        subject_id:
          pattern: '^hbim_elements:'
        object_id:
          pattern: '^classifications:'
        status:
          const: CANDIDATE
    - properties:
        predicate:
          const: corroborated_in_ifc_export
        subject_id:
          pattern: '^hbim_elements:'
        object_id:
          pattern: '^digital_representations:'
        status:
          const: EXACT_IDENTIFIER_MATCH
  provenance:
    type: object
    properties:
      id:
        type: string
        minLength: 1
      title:
        type:
        - string
        - 'null'
        minLength: 1
      version:
        type: string
        minLength: 1
      sha256:
        type: string
        pattern: ^[0-9a-f]{64}$
    required:
    - id
    - title
    - version
    - sha256
    additionalProperties: false
properties:
  dataset_id:
    type: string
    minLength: 1
  version:
    type: string
    minLength: 1
  date:
    type: string
    format: date
  rights_status:
    type: string
    minLength: 1
    description: Distribution status of the package, as declared by the data owner.
  formal_commit:
    type: string
    pattern: ^[0-9a-f]{40}$
  spaces:
    type: array
    items:
      $ref: '#/$defs/spaces'
    uniqueItems: true
  historical_spaces:
    type: array
    items:
      $ref: '#/$defs/historical_spaces'
    uniqueItems: true
  historical_room_mappings:
    type: array
    items:
      $ref: '#/$defs/historical_room_mappings'
    uniqueItems: true
  photographs:
    type: array
    items:
      $ref: '#/$defs/photographs'
    uniqueItems: true
  documents:
    type: array
    items:
      $ref: '#/$defs/documents'
    uniqueItems: true
  documentary_claims:
    type: array
    items:
      $ref: '#/$defs/documentary_claims'
    uniqueItems: true
  hbim_elements:
    type: array
    items:
      $ref: '#/$defs/hbim_elements'
    uniqueItems: true
  source_families:
    type: array
    items:
      $ref: '#/$defs/source_families'
    uniqueItems: true
  source_types:
    type: array
    items:
      $ref: '#/$defs/source_types'
    uniqueItems: true
  digital_representations:
    type: array
    items:
      $ref: '#/$defs/digital_representations'
    uniqueItems: true
  managed_objects:
    type: array
    items:
      $ref: '#/$defs/managed_objects'
    uniqueItems: true
  families:
    type: array
    items:
      $ref: '#/$defs/families'
    uniqueItems: true
  types:
    type: array
    items:
      $ref: '#/$defs/types'
    uniqueItems: true
  classifications:
    type: array
    items:
      $ref: '#/$defs/classifications'
    uniqueItems: true
  relationships:
    type: array
    items:
      $ref: '#/$defs/relationships'
    uniqueItems: true
  provenance:
    type: array
    items:
      $ref: '#/$defs/provenance'
    uniqueItems: true
required:
- dataset_id
- version
- date
- rights_status
- formal_commit
- spaces
- historical_spaces
- historical_room_mappings
- photographs
- documents
- documentary_claims
- hbim_elements
- source_families
- source_types
- digital_representations
- managed_objects
- families
- types
- classifications
- relationships
- provenance
additionalProperties: false
x-bblocks-metadata:
  itemIdentifier: ogc.heritage.pilots.venaria.exchange-dataset
  register: https://ogcincubator.github.io/bblocks-heritage/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-09'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/pilots/venaria/exchange-dataset/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-heritage/build/annotated/heritage/pilots/venaria/exchange-dataset/schema.yaml)

## Sources

* [HERITALISE Venaria pilot dataset v0.1 (POLITO), JSON Schema](https://heritalise.eu)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-heritage](https://github.com/ogcincubator/bblocks-heritage)
* Path: `_sources/pilots/venaria/exchange-dataset`

