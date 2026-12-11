# REST Updates for the `ApparelOperator` Entity in Python (NGSI-LD)

This guide shows how to send REST requests from a **Python** programme (using `requests`) to **update** individual attributes of an `ApparelOperator` entity in the **FIWARE Orion Context Broker** via the **NGSI-LD** API within the **ITEA 4 ArtWork (22019)** project.

## Base Conventions and Helper Function

* **Broker base URL:** `http://localhost:1026/ngsi-ld/v1` (adjust to match your environment and port)
* **Entity ID (example):** `urn:ngsi-ld:ApparelOperator:OP-042`
* **Endpoint for updating a specific attribute:**
  `PATCH /ngsi-ld/v1/entities/{entityId}/attrs/{attrId}`
* **Headers:**
  * `Content-Type: application/json`
  * `Link: <https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld>; rel="http://www.w3.org/ns/json-ld#context"; type="application/ld+json"`
* **Expected response on success:** `204 No Content`.


```python
from datetime import datetime, timezone
import requests

BROKER_BASE_URL = "http://localhost:1026/ngsi-ld/v1"
ENTITY_ID = "urn:ngsi-ld:ApparelOperator:OP-042"
CORE_CONTEXT_LINK = (
    '[https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld](https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld); '
    'rel="[http://www.w3.org/ns/json-ld#context](http://www.w3.org/ns/json-ld#context)"; type="application/ld+json"'
)


def utc_now_iso() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def update_operator_attr(attr_name: str, payload: dict, entity_id: str = ENTITY_ID) -> None:
    url = f"{BROKER_BASE_URL}/entities/{entity_id}/attrs/{attr_name}"
    headers = {
        "Content-Type": "application/json",
        "Link": CORE_CONTEXT_LINK,
    }
    response = requests.patch(url, headers=headers, json=payload, timeout=10)
    response.raise_for_status()
```

---

## 1. UPDATE

### 1.1 `operationalState`

Updates the operator's current operational state (for example: `WORKING`, `IDLE`, `PAUSED`, `BLOCKED`, `OFF_SHIFT`).

```python
payload = {
    "type": "Property",
    "value": "WORKING",
    "observedAt": utc_now_iso()
}

update_operator_attr("operationalState", payload)
```

---

### 1.2 `workstation`

Updates the `Relationship` linking the operator to the workstation where they are located.

```python
payload = {
    "type": "Relationship",
    "object": "urn:ngsi-ld:Workstation:POSTO-12",
    "observedAt": utc_now_iso(),
}

update_operator_attr("workstation", payload)
```

---

### 1.3 `productionOrder`

Updates the `Relationship` linking the operator to the active production order.

```python
payload = {
    "type": "Relationship",
    "object": "urn:ngsi-ld:ProductionOrder:OF-2026-884",
    "observedAt": utc_now_iso(),
}

update_operator_attr("productionOrder", payload)
```

---

### 1.4 `productionLot`

Updates the `Relationship` linking the operator to the Lot currently being processed.

```python
payload = {
    "type": "Relationship",
    "object": "urn:ngsi-ld:ProductionLot:LOTE-03",
    "observedAt": utc_now_iso(),
}

update_operator_attr("productionLot", payload)
```

---

### 1.5 `operation`

Updates the `Relationship` linking the operator to the operation being performed (for example, sewing, pressing, or packing).

```python
payload = {
    "type": "Relationship",
    "object": "urn:ngsi-ld:Operation:OPR-COSTURA-CAVA",
    "observedAt": utc_now_iso(),
}

update_operator_attr("operation", payload)
```

---

### 1.6 `currentAction`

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

### 1.7 `lotOperatedPiecesCount`

Updates the number of pieces worked by the operator on the current Lot, retaining the `lotId` relationship.

```python
payload = {
    "type": "Property",
    "value": 49,
    "observedAt": utc_now_iso(),
    "lotId": {
        "type": "Relationship",
        "object": "urn:ngsi-ld:ProductionLot:LOTE-03",
    },
}

update_operator_attr("lotOperatedPiecesCount", payload)
```

---

### 1.8 `ergonomicsMetrics`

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
