# REST Updates for the `ApparelOperator` Entity in Python (NGSI-LD)

This guide shows how to send REST requests from a **Python** programme (using `requests`) to **create**, **update** individual attributes, and **delete** an `ApparelOperator` entity in the **FIWARE Orion Context Broker** via the **NGSI-LD** API within the **ITEA 4 ArtWork (22019)** project.

## Base Conventions and Helper Functions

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

```python
from datetime import datetime, timezone
from urllib.parse import quote
import requests

BROKER_BASE_URL = "http://localhost:1026/ngsi-ld/v1"
ENTITY_ID = "urn:ngsi-ld:ApparelOperator:OP-042"
CORE_CONTEXT_LINK = (
    '[https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); '
    'rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"'
)


def utc_now_iso() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def create_operator_entity(payload: dict) -> None:
    url = f"{BROKER_BASE_URL}/entities"
    headers = {
        "Content-Type": "application/ld+json",
    }
    response = requests.post(url, headers=headers, json=payload, timeout=10)
    response.raise_for_status()


def update_operator_attr(attr_name: str, payload: dict, entity_id: str = ENTITY_ID) -> None:
    encoded_entity_id = quote(entity_id, safe="")
    encoded_attr_name = quote(attr_name, safe="")
    url = f"{BROKER_BASE_URL}/entities/{encoded_entity_id}/attrs/{encoded_attr_name}"
    headers = {
        "Content-Type": "application/json",
        "Link": CORE_CONTEXT_LINK,
    }
    response = requests.patch(url, headers=headers, json=payload, timeout=10)
    response.raise_for_status()


def delete_operator_entity(entity_id: str = ENTITY_ID) -> None:
    encoded_entity_id = quote(entity_id, safe="")
    url = f"{BROKER_BASE_URL}/entities/{encoded_entity_id}"
    headers = {
        "Link": CORE_CONTEXT_LINK,
    }
    response = requests.delete(url, headers=headers, timeout=10)
    response.raise_for_status()
```

---

## 1. CREATE

### 1.1 Create `ApparelOperator` entity (with all properties, even if empty)

Creates a new `ApparelOperator` entity containing all documented properties (`operationalState`, `productionOrderLot`, `operation`, `currentAction`, `lotOperatedPiecesCount`, and `ergonomicsMetrics`), initialised with empty/placeholder values where data is not yet available.

```python
timestamp = utc_now_iso()

entity_payload = {
    "id": ENTITY_ID,
    "type": "ApparelOperator",
    "@context": [
        "[https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld)"
    ],
    "operationalState": {
        "type": "Property",
        "value": "",
        "observedAt": timestamp,
    },
    "productionOrderLot": {
        "type": "Property",
        "value": "",
        "observedAt": timestamp,
    },
    "operation": {
        "type": "Property",
        "value": "",
        "observedAt": timestamp,
    },
    "currentAction": {
        "type": "Property",
        "value": {
            "name": "",
            "sequenceNumber": None,
        },
        "observedAt": timestamp,
    },
    "lotOperatedPiecesCount": {
        "type": "Property",
        "value": None,
        "unitCode": "H87",
        "observedAt": timestamp,
    },
    "ergonomicsMetrics": {
        "type": "Property",
        "value": {
            "inputs": {
                "upper_arm_angle": None,
                "lower_arm_angle": None,
                "wrist_elevation_angle": None,
                "wrist_deviation": None,
                "neck_angle": None,
                "trunk_angle": None,
            },
            "steps": {
                "upper_arm": {
                    "input": None,
                    "base_score": None,
                    "rule": "",
                    "modifiers": {},
                    "final_score": None,
                },
                "lower_arm": {
                    "input": None,
                    "base_score": None,
                    "rule": "",
                    "modifiers": {},
                    "final_score": None,
                },
                "wrist_angle": {
                    "input": None,
                    "base_score": None,
                    "rule": "",
                    "modifiers": {},
                    "final_score": None,
                },
                "wrist_twist": {
                    "input": None,
                    "base_score": None,
                    "rule": "",
                    "modifiers": {},
                    "final_score": None,
                },
                "step6": None,
                "step7": None,
                "neck": {
                    "input": None,
                    "base_score": None,
                    "rule": "",
                    "modifiers": {},
                    "final_score": None,
                },
                "trunk": {
                    "input": None,
                    "base_score": None,
                    "rule": "",
                    "modifiers": {},
                    "final_score": None,
                },
                "legs": {
                    "input": None,
                    "base_score": None,
                    "rule": "",
                    "modifiers": {},
                    "final_score": None,
                },
                "step14": None,
            },
            "finalScore": None,
        },
        "observedAt": timestamp,
    },
}

create_operator_entity(entity_payload)
```

---

## 2. UPDATE

### 2.1 `operationalState`

Updates the operator's current operational state (for example: `WORKING`, `IDLE`, `PAUSED`, `WAITING`, `OFF_SHIFT`).

```python
payload = {
    "type": "Property",
    "value": "WORKING",
    "observedAt": utc_now_iso(),
}

update_operator_attr("operationalState", payload)
```

---

### 2.2 `productionOrderLot`

Updates the `Property` identifying the production order / lot reference currently being worked on.

```python
payload = {
    "type": "Property",
    "value": "PO27035.1",
    "observedAt": utc_now_iso(),
}

update_operator_attr("productionOrderLot", payload)
```

---

### 2.3 `operation`

Updates the `Property` identifying the operation code or name being performed (for example: `OPR-COSTURA-CAVA`).

```python
payload = {
    "type": "Property",
    "value": "OPR-COSTURA-CAVA",
    "observedAt": utc_now_iso(),
}

update_operator_attr("operation", payload)
```

---

### 2.4 `currentAction`

Updates the action currently in progress within the work cycle (`name` and `sequenceNumber`).

```python
payload = {
    "type": "Property",
    "value": {
        "name": "Posicionamento da manga na cava",
        "sequenceNumber": 2,
    },
    "observedAt": utc_now_iso(),
}

update_operator_attr("currentAction", payload)
```

---

### 2.5 `lotOperatedPiecesCount`

Updates the cumulative number of pieces handled by the operator for the active lot (`value` and `unitCode`).

```python
payload = {
    "type": "Property",
    "value": 49,
    "unitCode": "H87",
    "observedAt": utc_now_iso(),
}

update_operator_attr("lotOperatedPiecesCount", payload)
```

---

### 2.6 `ergonomicsMetrics`

Updates the operator's ergonomics assessment data (`inputs`, `steps`, and `finalScore`).

```python
payload = {
    "type": "Property",
    "value": {
        "inputs": {
            "upper_arm_angle": 153.05633543443207,
            "lower_arm_angle": 107.08356051916569,
            "wrist_elevation_angle": 33.41130880967117,
            "wrist_deviation": True,
            "neck_angle": 9.851139986572974,
            "trunk_angle": 0,
        },
        "steps": {
            "upper_arm": {
                "input": 153.05633543443207,
                "base_score": 4,
                "rule": ">= 90",
                "modifiers": {
                    "shoulder_raised": 0,
                    "abducted": 0,
                    "supported": -1,
                },
                "final_score": 3,
            },
            "lower_arm": {
                "input": 107.08356051916569,
                "base_score": 2,
                "rule": "0-60 or > 100",
                "modifiers": {
                    "arms_across_midline_or_outside_body": 1,
                },
                "final_score": 3,
            },
            "wrist_angle": {
                "input": 33.41130880967117,
                "base_score": 3,
                "rule": ">= 15",
                "modifiers": {
                    "wrist_deviation": 1,
                },
                "final_score": 4,
            },
            "wrist_twist": {
                "input": False,
                "base_score": 2,
                "rule": "neutral => 1, non-neutral => 2",
                "modifiers": {},
                "final_score": 2,
            },
            "step6": 0,
            "step7": 0,
            "neck": {
                "input": 9.851139986572974,
                "base_score": 1,
                "rule": "< 10",
                "modifiers": {
                    "twist": 0,
                    "side_bend": 0,
                },
                "final_score": 1,
            },
            "trunk": {
                "input": 0,
                "base_score": 1,
                "rule": "< 5",
                "modifiers": {
                    "twist": 0,
                    "side_bend": 0,
                },
                "final_score": 1,
            },
            "legs": {
                "input": True,
                "base_score": 1,
                "rule": "balanced/supported => 1, otherwise 2",
                "modifiers": {},
                "final_score": 1,
            },
            "step14": 0,
        },
        "finalScore": 4,
    },
    "observedAt": utc_now_iso(),
}

update_operator_attr("ergonomicsMetrics", payload)
```

---

## 3. DELETE

Deletes an existing `ApparelOperator` entity from the Orion Context Broker (`DELETE /ngsi-ld/v1/entities/{entityId}`). Expected response on success: `204 No Content`.

```python
delete_operator_entity()
```
