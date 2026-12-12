#!/usr/bin/env bash
set -euo pipefail

curl -iX POST 'http://localhost:1026/ngsi-ld/v1/entities' \
  -H 'Content-Type: application/ld+json' \
  -d '{
    "id": "urn:ngsi-ld:ApparelOperator:OP-042",
    "type": "ApparelOperator",
    "@context": [
      "https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld"
    ],
    "operationalState": {
      "type": "Property",
      "value": "WORKING",
      "observedAt": "2026-12-03T16:59:10Z",
      "stateReason": {
        "type": "Property",
        "value": "ACTIVE_CYCLE"
      }
    },
    "workstation": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:Workstation:POSTO-12",
      "observedAt": "2026-12-03T16:59:10Z"
    },
    "productionOrder": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:ProductionOrder:OF-2026-884",
      "observedAt": "2026-12-03T16:59:10Z"
    },
    "productionLot": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:ProductionLot:LOTE-03",
      "observedAt": "2026-12-03T16:59:10Z"
    },
    "operation": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:Operation:OPR-COSTURA-CAVA",
      "observedAt": "2026-12-03T16:59:10Z"
    },
    "currentAction": {
      "type": "Property",
      "value": {
        "name": "Posicionamento da manga na cava",
        "sequenceNumber": 2
      },
      "observedAt": "2026-12-03T17:15:10Z"
    },
    "lotOperatedPiecesCount": {
      "type": "Property",
      "value": 48,
      "unitCode": "H87",
      "observedAt": "2026-12-03T17:15:10Z",
      "lotId": {
        "type": "Relationship",
        "object": "urn:ngsi-ld:ProductionLot:LOTE-03"
      }
    },
    "ergonomicsMetrics": {
      "type": "Property",
      "value": {
        "inputs": {
          "upper_arm_angle": 153.05633543443207,
          "lower_arm_angle": 107.08356051916569,
          "wrist_elevation_angle": 33.41130880967117,
          "wrist_deviation": true,
          "neck_angle": 9.851139986572974,
          "trunk_angle": 0
        },
        "steps": {
          "upper_arm": {
            "input": 153.05633543443207,
            "base_score": 4,
            "rule": ">= 90",
            "modifiers": {
              "shoulder_raised": 0,
              "abducted": 0,
              "supported": -1
            },
            "final_score": 3
          },
          "lower_arm": {
            "input": 107.08356051916569,
            "base_score": 2,
            "rule": "0-60 or > 100",
            "modifiers": {
              "arms_across_midline_or_outside_body": 1
            },
            "final_score": 3
          },
          "wrist_angle": {
            "input": 33.41130880967117,
            "base_score": 3,
            "rule": ">= 15",
            "modifiers": {
              "wrist_deviation": 1
            },
            "final_score": 4
          },
          "wrist_twist": {
            "input": false,
            "base_score": 2,
            "rule": "neutral => 1, non-neutral => 2",
            "modifiers": {},
            "final_score": 2
          },
          "step6": 0,
          "step7": 0,
          "neck": {
            "input": 9.851139986572974,
            "base_score": 1,
            "rule": "< 10",
            "modifiers": {
              "twist": 0,
              "side_bend": 0
            },
            "final_score": 1
          },
          "trunk": {
            "input": 0,
            "base_score": 1,
            "rule": "< 5",
            "modifiers": {
              "twist": 0,
              "side_bend": 0
            },
            "final_score": 1
          },
          "legs": {
            "input": true,
            "base_score": 1,
            "rule": "balanced/supported => 1, otherwise 2",
            "modifiers": {},
            "final_score": 1
          },
          "step14": 0
        },
        "finalScore": 4
      },
      "observedAt": "2026-12-03T17:15:12Z"
    }
  }'
  