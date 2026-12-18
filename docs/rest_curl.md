# REST Updates for the `ApparelOperator` Entity with `curl` (NGSI-LD)

This guide shows how to send REST requests from a **POSIX shell** (using `curl`) to **create**, **update** individual attributes, and **delete** an `ApparelOperator` entity in the **FIWARE Orion Context Broker** via the **NGSI-LD** API within the **ITEA 4 ArtWork (22019)** project.

## Base Conventions

* **Broker base URL:** `http://localhost:1026/ngsi-ld/v1` (adjust to match your environment and port)
* **Entity ID (example):** `urn:ngsi-ld:ApparelOperator:OP-042`
* **Endpoint for creating an entity:**
  `POST /ngsi-ld/v1/entities`
* **Endpoint for updating a specific attribute:**
  `PATCH /ngsi-ld/v1/entities/{entityId}/attrs/{attrId}`
* **Endpoint for deleting an entity:**
  `DELETE /ngsi-ld/v1/entities/{entityId}`
* **Headers:**
  * `Content-Type: application/json` (or `application/ld+json` when `@context` is included in the request body)
  * `Link: <https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld>; rel="http://www.w3.org/ns/json-ld#context"; type="application/ld+json"`
* **Expected responses on success:** `201 Created` on entity creation; `204 No Content` on attribute updates and entity deletion.

```sh
BROKER_BASE_URL="http://localhost:1026/ngsi-ld/v1"
ENTITY_ID="urn:ngsi-ld:ApparelOperator:OP-042"
ENTITY_ID_ENCODED="urn%3Angsi-ld%3AApparelOperator%3AOP-042"
CORE_CONTEXT_LINK='[https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"'

utc_now_iso() {
  date -u +"%Y-%m-%dT%H:%M:%SZ"
}
```

---

## 1. CREATE

### 1.1 Create `ApparelOperator` entity (with all properties, even if empty)

Creates a new `ApparelOperator` entity containing all documented properties (`operationalState`, `productionOrderLot`, `operation`, `currentAction`, `lotOperatedPiecesCount`, and `ergonomicsMetrics`), initialised with empty/placeholder values where data is not yet available.

```sh
TIMESTAMP="$(utc_now_iso)"

curl -sS -X POST "${BROKER_BASE_URL}/entities" \
  -H "Content-Type: application/ld+json" \
  -d @- <<EOF
{
  "id": "${ENTITY_ID}",
  "type": "ApparelOperator",
  "@context": [
    "[https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld)"
  ],
  "operationalState": {
    "type": "Property",
    "value": "",
    "observedAt": "${TIMESTAMP}"
  },
  "productionOrderLot": {
    "type": "Property",
    "value": "",
    "observedAt": "${TIMESTAMP}"
  },
  "operation": {
    "type": "Property",
    "value": "",
    "observedAt": "${TIMESTAMP}"
  },
  "currentAction": {
    "type": "Property",
    "value": {
      "name": "",
      "sequenceNumber": null
    },
    "observedAt": "${TIMESTAMP}"
  },
  "lotOperatedPiecesCount": {
    "type": "Property",
    "value": null,
    "unitCode": "H87",
    "observedAt": "${TIMESTAMP}"
  },
  "ergonomicsMetrics": {
    "type": "Property",
    "value": {
      "inputs": {
        "upper_arm_angle": null,
        "lower_arm_angle": null,
        "wrist_elevation_angle": null,
        "wrist_deviation": null,
        "neck_angle": null,
        "trunk_angle": null
      },
      "steps": {
        "upper_arm": {
          "input": null,
          "base_score": null,
          "rule": "",
          "modifiers": {},
          "final_score": null
        },
        "lower_arm": {
          "input": null,
          "base_score": null,
          "rule": "",
          "modifiers": {},
          "final_score": null
        },
        "wrist_angle": {
          "input": null,
          "base_score": null,
          "rule": "",
          "modifiers": {},
          "final_score": null
        },
        "wrist_twist": {
          "input": null,
          "base_score": null,
          "rule": "",
          "modifiers": {},
          "final_score": null
        },
        "step6": null,
        "step7": null,
        "neck": {
          "input": null,
          "base_score": null,
          "rule": "",
          "modifiers": {},
          "final_score": null
        },
        "trunk": {
          "input": null,
          "base_score": null,
          "rule": "",
          "modifiers": {},
          "final_score": null
        },
        "legs": {
          "input": null,
          "base_score": null,
          "rule": "",
          "modifiers": {},
          "final_score": null
        },
        "step14": null
      },
      "finalScore": null
    },
    "observedAt": "${TIMESTAMP}"
  }
}
EOF
```

---

## 2. UPDATE

### 2.1 `operationalState`

Updates the operator's current operational state (for example: `WORKING`, `IDLE`, `PAUSED`, `WAITING`, `OFF_SHIFT`).

```sh
TIMESTAMP="$(utc_now_iso)"

curl -sS -X PATCH "${BROKER_BASE_URL}/entities/${ENTITY_ID_ENCODED}/attrs/operationalState" \
  -H "Content-Type: application/json" \
  -H "Link: ${CORE_CONTEXT_LINK}" \
  -d @- <<EOF
{
  "type": "Property",
  "value": "WORKING",
  "observedAt": "${TIMESTAMP}"
}
EOF
```

---

### 2.2 `productionOrderLot`

Updates the `Property` identifying the production order / lot reference currently being worked on.

```sh
TIMESTAMP="$(utc_now_iso)"

curl -sS -X PATCH "${BROKER_BASE_URL}/entities/${ENTITY_ID_ENCODED}/attrs/productionOrderLot" \
  -H "Content-Type: application/json" \
  -H "Link: ${CORE_CONTEXT_LINK}" \
  -d @- <<EOF
{
  "type": "Property",
  "value": "PO27035.1",
  "observedAt": "${TIMESTAMP}"
}
EOF
```

---

### 2.3 `operation`

Updates the `Property` identifying the operation code or name being performed (for example: `OPR-COSTURA-CAVA`).

```sh
TIMESTAMP="$(utc_now_iso)"

curl -sS -X PATCH "${BROKER_BASE_URL}/entities/${ENTITY_ID_ENCODED}/attrs/operation" \
  -H "Content-Type: application/json" \
  -H "Link: ${CORE_CONTEXT_LINK}" \
  -d @- <<EOF
{
  "type": "Property",
  "value": "OPR-COSTURA-CAVA",
  "observedAt": "${TIMESTAMP}"
}
EOF
```

---

### 2.4 `currentAction`

Updates the action currently in progress within the work cycle (`name` and `sequenceNumber`).

```sh
TIMESTAMP="$(utc_now_iso)"

curl -sS -X PATCH "${BROKER_BASE_URL}/entities/${ENTITY_ID_ENCODED}/attrs/currentAction" \
  -H "Content-Type: application/json" \
  -H "Link: ${CORE_CONTEXT_LINK}" \
  -d @- <<EOF
{
  "type": "Property",
  "value": {
    "name": "Posicionamento da manga na cava",
    "sequenceNumber": 2
  },
  "observedAt": "${TIMESTAMP}"
}
EOF
```

---

### 2.5 `lotOperatedPiecesCount`

Updates the cumulative number of pieces handled by the operator for the active lot (`value` and `unitCode`).

```sh
TIMESTAMP="$(utc_now_iso)"

curl -sS -X PATCH "${BROKER_BASE_URL}/entities/${ENTITY_ID_ENCODED}/attrs/lotOperatedPiecesCount" \
  -H "Content-Type: application/json" \
  -H "Link: ${CORE_CONTEXT_LINK}" \
  -d @- <<EOF
{
  "type": "Property",
  "value": 49,
  "unitCode": "H87",
  "observedAt": "${TIMESTAMP}"
}
EOF
```

---

### 2.6 `ergonomicsMetrics`

Updates the operator's ergonomics assessment data (`inputs`, `steps`, and `finalScore`).

```sh
TIMESTAMP="$(utc_now_iso)"

curl -sS -X PATCH "${BROKER_BASE_URL}/entities/${ENTITY_ID_ENCODED}/attrs/ergonomicsMetrics" \
  -H "Content-Type: application/json" \
  -H "Link: ${CORE_CONTEXT_LINK}" \
  -d @- <<EOF " "Property", "base_score": "input": "inputs": "lower_arm_angle": "neck_angle": "rule": "steps": "trunk_angle": "type": "upper_arm": "upper_arm_angle": "value": "wrist_deviation": "wrist_elevation_angle": 0 107.08356051916569, 153.05633543443207, 33.41130880967117, 4, 9.851139986572974, true, { },>= 90",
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
  "observedAt": "${TIMESTAMP}"
}
EOF
```

---

## 3. DELETE

Deletes an existing `ApparelOperator` entity from the Orion Context Broker (`DELETE /ngsi-ld/v1/entities/{entityId}`). Expected response on success: `204 No Content`.

```sh
curl -sS -X DELETE "${BROKER_BASE_URL}/entities/${ENTITY_ID_ENCODED}" \
  -H "Link: ${CORE_CONTEXT_LINK}"
```
