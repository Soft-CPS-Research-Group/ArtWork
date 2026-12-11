# Entidade `ProductionLot` (Lot — Rascunho)

> **Estado:** Primeiro rascunho para discussão e validação com a equipa/empresa.

A entidade `ProductionLot` representa a **Digital Shadow** de um **Lot** (lote de produção) na indústria têxtil em formato **NGSI-LD**, permitindo acompanhar o estado do lote, o progresso quantitativo, os tempos associados e as ligações a ordens de fabrico, operações, postos e operadores.

## Identificação e Contexto

| Campo / Atributo | Tipo / Valor (Exemplo) | Descrição |
| :--- | :--- | :--- |
| `id` | `urn:ngsi-ld:ProductionLot:LOTE-03` | Identificador único URN da instância do Lot |
| `type` | `ProductionLot` | Tipo da entidade de contexto |
| `@context` | `["https://uri.etsi.org/ngsi-ld/v1/ngsi-ld-core-context.jsonld"]` | Contexto JSON-LD base NGSI-LD |

---

## Propriedades (`Property`)

### Estado do Lot

* **`lotStatus`**: Estado atual do Lot (`"IN_PROGRESS"`), com `observedAt` e subpropriedade `statusReason` (`"ACTIVE_PRODUCTION"`).

### Quantidades e Progresso

* **`plannedQuantity`**: Quantidade planeada para o Lot (`200`, `unitCode`: `"H87"`), com `observedAt`.
* **`completedQuantity`**: Quantidade concluída/produzida até ao momento (`48`, `unitCode`: `"H87"`), com `observedAt`.
* **`defectiveQuantity`**: Quantidade não conforme / com defeito detetada (`1`, `unitCode`: `"H87"`), com `observedAt`.
* **`lotProgress`**: Percentagem de conclusão do Lot (`24.0`, `unitCode`: `"P1"`), com `observedAt`.

### Tempos e Desvio

* **`lotElapsedTime`**: Tempo total decorrido no processamento do Lot (`3420.0`, `unitCode`: `"SEC"`), com `observedAt`.
* **`lotTimeDeviation`**: Desvio de tempo acumulado face ao tempo previsto (`120.0`, `unitCode`: `"SEC"`), com `observedAt` e as subpropriedades:
  * `expectedLotTime`: tempo previsto para o Lot (`3300.0`, `unitCode`: `"SEC"`)
  * `deviationPercentage`: desvio percentual (`3.64`, `unitCode`: `"P1"`)

---

## Relações (`Relationship`)

As relações ligam a `Digital Shadow` do Lot a outras entidades do contexto produtivo (cada uma com `object` e `observedAt`):

* **`productionOrder`**: Ordem de fabrico associada (`urn:ngsi-ld:ProductionOrder:OF-2026-884`).
* **`currentOperation`**: Operação em curso no Lot (`urn:ngsi-ld:Operation:OPR-COSTURA-CAVA`).
* **`activeWorkstations`**: Posto(s) de trabalho ativos associados ao Lot (`["urn:ngsi-ld:Workstation:POSTO-12"]`).
* **`assignedOperators`**: Operador(es) associados ao Lot (`["urn:ngsi-ld:ApparelOperator:OP-042"]`).

---

## Pontos em Aberto para Discussão

* **Nomenclatura e tipo:** Confirmar se o tipo deve ser `ApparelLot` ou `ProductionLot` e alinhar os nomes de atributos com eventuais modelos existentes na empresa.
* **Granularidade:** Decidir se as métricas de tempo e quantidade devem ser agregadas apenas ao nível do Lot ou também detalhadas por operação/posto dentro do próprio Lot.
* **Rastreabilidade:** Verificar se o Lot deve incluir atributos adicionais como referência de artigo/modelo, cor/tamanho ou identificador de *bundle*/pacote.

---

## Exemplo JSON (NGSI-LD)

```json
{
  "id": "urn:ngsi-ld:ProductionLot:LOTE-03",
  "type": "ProductionLot",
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
