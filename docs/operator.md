# `ApparelOperator` Entity — Digital Shadow (ITEA 4 ArtWork)

Documentation for the **NGSI-LD** `ApparelOperator` entity, representing the **Digital Shadow** of an operator (with a primary focus on sewing and extensible to other apparel operations such as pressing or packing) managed via the **Orion Context Broker** from the **FIWARE** framework within the **ITEA 4 ArtWork (22019)** project.

## Identification and Context

| Field / Attribute | Role | Conceptual Description |
| :--- | :--- | :--- |
| `id` | Identifier | Unique URN identifying a specific operator instance |
| `type` | Entity Type | Declares the entity as an apparel operator |
| `@context` | JSON-LD Context | Defines the vocabulary and resolution rules used to interpret the NGSI-LD payload |

---

## Properties (`Property`)

* **Operational State (`operationalState`)**
  * Captures whether the operator is actively performing work or paused, timestamped with `observedAt`.
  * Suggested possible states for the operator:
    * `WORKING`: actively executing tasks on the shop floor.
    * `IDLE`: present and available, but not currently executing an active task.
    * `PAUSED`: temporarily stopped for a scheduled break, rest, or short interruption.
    * `WAITING`: unable to proceed due to upstream/downstream dependencies (such as waiting for a Lot, materials, or machine availability).
    * `OFF_SHIFT`: shift ended, away from the station, or not actively reporting status.
* **Current Action (`currentAction`)**
  * Describes the step currently being executed within the operator's work cycle (`name` and `sequenceNumber`), timestamped with `observedAt`.
* **Lot Production (`lotOperatedPiecesCount`)**
  * Tracks the cumulative number of pieces handled by the operator for a specific Lot (`observedAt`), linked to that Lot via `lotId`.
* **Ergonomics Metrics (`ergonomicsMetrics`)**
  * Captures postural and biomechanical evaluation data for the operator (`observedAt`), structured into:
    * `inputs`: raw posture and joint/segment angles or deviation indicators (`upper_arm_angle`, `lower_arm_angle`, `wrist_elevation_angle`, `wrist_deviation`, `neck_angle`, `trunk_angle`).
    * `steps`: intermediate scoring breakdown across body segments and assessment steps (`upper_arm`, `lower_arm`, `wrist_angle`, `wrist_twist`, `step6`, `step7`, `neck`, `trunk`, `legs`, `step14`), recording inputs, base scores, evaluation rules, modifiers, and resulting scores where applicable.
    * `finalScore`: overall aggregated ergonomics score derived from the assessment.

---

## Relationships (`Relationship`)

Relationships connect the `ApparelOperator` Digital Shadow to related entities in the production environment, each with an `object` reference and an `observedAt` timestamp:

* `workstation`: links the operator to the assigned workstation.
* `productionOrder`: links the operator to the active production order.
* `productionLot`: links the operator to the Lot currently being processed.
* `operation`: links the operator to the operation being performed.

---

## JSON Example (NGSI-LD)

```json
{
  "id": "urn:ngsi-ld:ApparelOperator:OP-042",
  "type": "ApparelOperator",
  "@context": [
    "[https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld)"
  ],
  "operationalState": {
    "type": "Property",
    "value": "WORKING",
    "observedAt": "2026-12-03T16:59:10Z"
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
}
```
