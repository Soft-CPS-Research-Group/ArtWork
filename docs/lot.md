# `ProductionOrderLot` Entity — Digital Shadow (ITEA 4 ArtWork)

> **Status:** Deprecated / Out of Scope — Following requirements analysis, the need to maintain a `ProductionOrderLot` entity in the context managed by the context broker has been dropped. This entity will not be included in the final product.

Documentation for the **NGSI-LD** `ProductionOrderLot` entity, representing the **Digital Shadow** of a **Lot** (production lot of apparel items moving across the production chain) managed via the **Orion Context Broker** from the **FIWARE** framework within the **ITEA 4 ArtWork (22019)** project.

## Identification and Context

| Field / Attribute | Role | Conceptual Description |
| :--- | :--- | :--- |
| `id` | Identifier | Unique URN identifying a specific Lot instance |
| `type` | Entity Type | Declares the entity as a production lot |
| `@context` | JSON-LD Context | Defines the vocabulary and resolution rules used to interpret the NGSI-LD payload |

---

## Properties (`Property`)

* **Lot Status (`lotStatus`)**
  * Captures the current lifecycle state of the Lot along the production chain, timestamped with `observedAt`, along with an optional `statusReason` sub-property explaining the current state.
  * Suggested possible states for the Lot:
    * `PLANNED`: registered in the production plan, awaiting release to the shop floor.
    * `RELEASED`: released for execution and queued at the initial workstation or operation.
    * `IN_PROGRESS`: actively moving through production operations.
    * `ON_HOLD`: temporarily stopped due to line balancing, material shortage, quality review, or scheduling hold.
    * `COMPLETED`: all planned operations finished and ready for dispatch or next-stage handover.
    * `CANCELLED`: terminated before completion.
* **Quantities and Progress**
  * `plannedQuantity`: total target number of pieces scheduled for the Lot (`unitCode` in pieces), timestamped with `observedAt`.
  * `completedQuantity`: cumulative number of pieces completed so far (`unitCode` in pieces), timestamped with `observedAt`.
  * `defectiveQuantity`: cumulative number of non-conforming or defective pieces identified within the Lot (`unitCode` in pieces), timestamped with `observedAt`.
  * `lotProgress`: overall completion percentage of the Lot (`unitCode` in percentage), timestamped with `observedAt`.
* **Times and Deviation**
  * `lotElapsedTime`: total elapsed processing time accumulated by the Lot (`unitCode` in seconds), timestamped with `observedAt`.
  * `lotTimeDeviation`: difference between elapsed processing time and expected time (`unitCode` in seconds), timestamped with `observedAt`, enriched with sub-properties:
    * `expectedLotTime`: benchmark or planned processing duration for the Lot (`unitCode` in seconds).
    * `deviationPercentage`: relative time variance expressed as a percentage (`unitCode` in percentage).

---

## Relationships (`Relationship`)

Relationships link the `ProductionOrderLot` Digital Shadow to related entities in the production environment, each with an `object` reference (or list of references) and an `observedAt` timestamp:

* `productionOrder`: links the Lot to its parent production order.
* `currentOperation`: links the Lot to the operation currently being executed.
* `activeWorkstations`: links the Lot to the workstation(s) where it is currently being processed.
* `assignedOperators`: links the Lot to the operator(s) currently assigned to or working on it.

---

## Open Points for Discussion (Superseded)

* **Naming and type:** Confirm whether `ProductionOrderLot` or `ApparelLot` is preferred to align with `ApparelOperator` and existing company data models.
* **Granularity:** Decide whether time and quantity metrics should be maintained strictly as Lot-level aggregates or broken down per operation/workstation within the entity.
* **Traceability:** Determine whether additional domain attributes (such as garment style/article reference, colour/size breakdown, or bundle identifiers) should be included.

---

## JSON Example (NGSI-LD)

```json
{
  "id": "urn:ngsi-ld:ProductionOrderLot:PO270345.3",
  "type": "ProductionOrderLot",
  "@context": [
    "[https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld)"
  ],
  "lotStatus": {
    "type": "Property",
    "value": "IN_PROGRESS",
    "observedAt": "2026-12-03T16:59:10Z",
    "statusReason": {
      "type": "Property",
      "value": "ACTIVE_PRODUCTION"
    }
  },
  "productionOrder": {
    "type": "Relationship",
    "object": "urn:ngsi-ld:ProductionOrder:OF-2026-884",
    "observedAt": "2026-12-03T16:59:10Z"
  },
  "currentOperation": {
    "type": "Relationship",
    "object": "urn:ngsi-ld:Operation:OPR-COSTURA-CAVA",
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "activeWorkstations": {
    "type": "Relationship",
    "object": [
      "urn:ngsi-ld:Workstation:POSTO-12"
    ],
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "assignedOperators": {
    "type": "Relationship",
    "object": [
      "urn:ngsi-ld:ApparelOperator:OP-042"
    ],
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "plannedQuantity": {
    "type": "Property",
    "value": 200,
    "unitCode": "H87",
    "observedAt": "2026-12-03T16:00:00Z"
  },
  "completedQuantity": {
    "type": "Property",
    "value": 48,
    "unitCode": "H87",
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "defectiveQuantity": {
    "type": "Property",
    "value": 1,
    "unitCode": "H87",
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "lotProgress": {
    "type": "Property",
    "value": 24.0,
    "unitCode": "P1",
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "lotElapsedTime": {
    "type": "Property",
    "value": 3420.0,
    "unitCode": "SEC",
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "lotTimeDeviation": {
    "type": "Property",
    "value": 120.0,
    "unitCode": "SEC",
    "observedAt": "2026-12-03T17:15:10Z",
    "expectedLotTime": {
      "type": "Property",
      "value": 3300.0,
      "unitCode": "SEC"
    },
    "deviationPercentage": {
      "type": "Property",
      "value": 3.64,
      "unitCode": "P1"
    }
  }
}
```
