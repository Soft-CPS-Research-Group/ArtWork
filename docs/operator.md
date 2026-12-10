# Entidade `ApparelOperator` (Operador)

A entidade `ApparelOperator` representa a **Digital Shadow** de um operador na linha de produção têxtil em formato **NGSI-LD**, agregando o estado operacional atual, contexto produtivo (posto, ordem de fabrico, lote e operação), indicadores de ritmo/tempo e métricas ergonómicas[cite: 1].

## Identificação e Contexto

| Campo / Atributo | Tipo / Valor | Descrição |
| :--- | :--- | :--- |
| `id` | `urn:ngsi-ld:ApparelOperator:OP-042` | Identificador único URN da instância do operador |
| `type` | `ApparelOperator` | Tipo da entidade de contexto |
| `@context` | `["https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld"]` | Contexto JSON-LD base NGSI-LD |[cite: 1]

---

## Propriedades (`Property`)

### Estado e Ação Atual

* **`operationalState`**: Estado atual do operador (`"WORKING"`), acompanhado pelo `observedAt` e pela subpropriedade `stateReason` (`"ACTIVE_CYCLE"`)[cite: 1].
* **`currentAction`**: Objeto com a ação em curso no ciclo de trabalho, contendo[cite: 1]:
  * `code`: código da ação (`"POSICIONAR_PECA"`)
  * `name`: descrição legível (`"Posicionamento da manga na cava"`)
  * `sequenceNumber`: ordem da ação na sequência (`2`)
  * `observedAt`: instante de observação da ação

### Produção, Tempos e Desempenho

* **`operatedPiecesCount`**: Quantidade de peças trabalhadas (`48`, `unitCode`: `"H87"`), com `observedAt` e a relação `lotId` (`urn:ngsi-ld:ProductionLot:LOTE-03`)[cite: 1].
* **`lotOperationElapsedTime`**: Tempo decorrido na operação do lote (`960.5`, `unitCode`: `"SEC"`), com `observedAt` e `lotId` (`urn:ngsi-ld:ProductionLot:LOTE-03`)[cite: 1].
* **`operationTimeDeviation`**: Desvio de tempo face ao esperado (`48.5`, `unitCode`: `"SEC"`), com `observedAt` e as subpropriedades[cite: 1]:
  * `expectedOperationTime`: tempo esperado (`912.0`, `unitCode`: `"SEC"`)
  * `deviationPercentage`: desvio percentual (`5.32`, `unitCode`: `"P1"`)
* **`bestOperationCycleTime`**: Melhor tempo de ciclo registado para a operação (`18.4`, `unitCode`: `"SEC"`), com `observedAt` e `operationId` (`urn:ngsi-ld:Operation:OPR-COSTURA-CAVA`)[cite: 1].

### Ergonomia

* **`ergonomicsMetrics`**: Indicadores ergonómicos recolhidos para o operador (`observedAt`), estruturados no objeto `value`[cite: 1]:
  * `source`: origem da medição (`"computer_vision"`)
  * `riskLevel`: nível de risco ergonómico (`"medium"`)
  * `rulaScore`: pontuação RULA (`4`)
  * `neckAngleDeg`: ângulo do pescoço em graus (`22.5`)
  * `trunkAngleDeg`: ângulo do tronco em graus (`16.0`)
  * `leftShoulderAngleDeg`: ângulo do ombro esquerdo em graus (`38.0`)
  * `rightShoulderAngleDeg`: ângulo do ombro direito em graus (`31.0`)
  * `repetitiveMotionIndex`: índice de movimento repetitivo (`0.74`)

---

## Relações (`Relationship`)

As relações ligam a `Digital Shadow` do operador a outras entidades do domínio produtivo (cada uma com o respetivo `object` URN e `observedAt`)[cite: 1]:

* **`workstation`**: Posto de trabalho associado (`urn:ngsi-ld:Workstation:POSTO-12`)[cite: 1].
* **`productionOrder`**: Ordem de fabrico ativa (`urn:ngsi-ld:ProductionOrder:OF-2026-884`)[cite: 1].
* **`productionLot`**: Lote de produção em curso (`urn:ngsi-ld:ProductionLot:LOTE-03`)[cite: 1].
* **`operation`**: Operação executada (`urn:ngsi-ld:Operation:OPR-COSTURA-CAVA`)[cite: 1].

---

## Exemplo JSON (NGSI-LD)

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
      "code": "POSICIONAR_PECA",
      "name": "Posicionamento da manga na cava",
      "sequenceNumber": 2
    },
    "observedAt": "2026-12-03T17:15:10Z"
  },
  "operatedPiecesCount": {
    "type": "Property",
    "value": 48,
    "unitCode": "H87",
    "observedAt": "2026-12-03T17:15:10Z",
    "lotId": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:ProductionLot:LOTE-03"
    }
  },
  "lotOperationElapsedTime": {
    "type": "Property",
    "value": 960.5,
    "unitCode": "SEC",
    "observedAt": "2026-12-03T17:15:10Z",
    "lotId": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:ProductionLot:LOTE-03"
    }
  },
  "operationTimeDeviation": {
    "type": "Property",
    "value": 48.5,
    "unitCode": "SEC",
    "observedAt": "2026-12-03T17:15:10Z",
    "expectedOperationTime": {
      "type": "Property",
      "value": 912.0,
      "unitCode": "SEC"
    },
    "deviationPercentage": {
      "type": "Property",
      "value": 5.32,
      "unitCode": "P1"
    }
  },
  "bestOperationCycleTime": {
    "type": "Property",
    "value": 18.4,
    "unitCode": "SEC",
    "observedAt": "2026-12-03T17:14:52Z",
    "operationId": {
      "type": "Relationship",
      "object": "urn:ngsi-ld:Operation:OPR-COSTURA-CAVA"
    }
  },
  "ergonomicsMetrics": {
    "type": "Property",
    "value": {
      "source": "computer_vision",
      "riskLevel": "medium",
      "rulaScore": 4,
      "neckAngleDeg": 22.5,
      "trunkAngleDeg": 16.0,
      "leftShoulderAngleDeg": 38.0,
      "rightShoulderAngleDeg": 31.0,
      "repetitiveMotionIndex": 0.74
    },
    "observedAt": "2026-12-03T17:15:12Z"
  }
}
```[cite: 1]
