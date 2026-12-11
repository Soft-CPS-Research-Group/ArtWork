# REST Updates for the `ApparelOperator` Entity (NGSI-LD)

This guide explains how to send REST requests to **update** individual attributes of an `ApparelOperator` entity in the **FIWARE Orion Context Broker** using the **NGSI-LD** API within the **ITEA 4 ArtWork (22019)** project.

## Base Conventions

* **Broker base URL:** `http://localhost:1026/ngsi-ld/v1` (adjust according to your environment and port)
* **Entity ID (example):** `urn:ngsi-ld:ApparelOperator:OP-042`
* **Endpoint for updating a specific attribute:**
  `PATCH /ngsi-ld/v1/entities/{entityId}/attrs/{attrId}`
* **Common headers:**
  * `Content-Type: application/json` (or `application/ld+json` when `@context` is included in the request body)
  * `Link: <https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld>; rel="http://www.w3.org/ns/json-ld#context"; type="application/ld+json"` (when `@context` is not included in the payload)
* **Expected response on success:** `204 No Content`.


---

## 1. UPDATE

### 1.1 `operationalState`

Updates the operator's current operational state (for example: `WORKING`, `IDLE`, `PAUSED`, `BLOCKED`, `OFF_SHIFT`).

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/operationalState' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
    "type": "Property",
    "value": "WORKING",
    "observedAt": "2026-12-11T12:00:00Z"
  }'
```

---

### 1.2 `workstation`

Updates the `Relationship` linking the operator to the workstation where they are located.

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/workstation' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
    "type": "Relationship",
    "object": "urn:ngsi-ld:Workstation:POSTO-12",
    "observedAt": "2026-12-11T12:00:00Z"
  }'
```

---

### 1.3 `productionOrder`

Updates the `Relationship` linking the operator to the active production order.

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/productionOrder' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
    "type": "Relationship",
    "object": "urn:ngsi-ld:ProductionOrder:OF-2026-884",
    "observedAt": "2026-12-11T12:00:00Z"
  }'
```

---

### 1.4 `productionLot`

Updates the `Relationship` linking the operator to the Lot currently being processed.

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/productionLot' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
    "type": "Relationship",
    "object": "urn:ngsi-ld:ProductionLot:LOTE-03",
    "observedAt": "2026-12-11T12:00:00Z"
  }'
```

---

### 1.5 `operation`

Updates the `Relationship` linking the operator to the operation being performed (for example, sewing, pressing, or packing).

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/operation' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
    "type": "Relationship",
    "object": "urn:ngsi-ld:Operation:OPR-COSTURA-CAVA",
    "observedAt": "2026-12-11T12:00:00Z"
  }'
```

---

### 1.6 `currentAction`

Updates the action currently in progress within the work cycle (`name` and `sequenceNumber`).

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/currentAction' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
    "type": "Property",
    "value": {
      "name": "Posicionamento da manga na cava",
      "sequenceNumber": 2
    },
    "observedAt": "2026-12-11T12:05:00Z"
  }'
```

---

### 1.7 `lotOperatedPiecesCount`

Updates the number of pieces worked by the operator on the current Lot, retaining the `lotId` relationship.

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/lotOperatedPiecesCount' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
    "type": "Property",
    "value": 49,
    "observedAt": "2026-12-11T12:05:00Z",
    "lotId": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:ProductionLot:LOTE-03"
    }
  }'
```

---

### 1.8 `ergonomicsMetrics`

Updates the operator's ergonomics assessment data (`inputs`, `steps`, and `finalScore`).

```bash
curl -iX PATCH 'http://localhost:1026/ngsi-ld/v1/entities/urn:ngsi-ld:ApparelOperator:OP-042/attrs/ergonomicsMetrics' \
  -H 'Content-Type: application/json' \
  -H 'Link: [https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"' \
  -d '{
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
    "observedAt": "2026-12-11T12:05:02Z"
  }'
```
