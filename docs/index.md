# Documentação — Digital Shadows (ITEA 4 ArtWork)

Documentação técnica dos módulos de **Digital Shadow** desenvolvidos no âmbito do projeto **ITEA 4 ArtWork (22019)** para a indústria têxtil, suportados pelo **Orion Context Broker** da *framework* **FIWARE** e modelo de dados **NGSI-LD**.

## Páginas Disponíveis

* **[Entidade Operator (`ApparelOperator`)](./operator.md):** Especificação completa do modelo NGSI-LD, propriedades, relações, métricas de desempenho e indicadores ergonómicos da operadora (com foco em costura e expansível a outras operações de vestuário).
* **[Entidade Lot (`ProductionLot`)](./lot.md):** Rascunho de especificação do modelo NGSI-LD para acompanhamento do lote de peças de vestuário ao longo da cadeia produtiva.
* **Arquitetura e Ambiente Docker *(em preparação)*:** Visão geral do fluxo de dados com o FIWARE Orion Context Broker e execução dos contentores.


## Convenções do Modelo de Dados

* As entidades seguem o formato **NGSI-LD** (`id`, `type`, `@context`, `Property` e `Relationship`)[cite: 1].
* Os campos temporais utilizam o atributo `observedAt` em formato ISO 8601 UTC[cite: 1].
* As grandezas numéricas utilizam `unitCode` padronizado (por exemplo, `H87` para unidade/peça, `SEC` para segundos e `P1` para percentagem)[cite: 1].
