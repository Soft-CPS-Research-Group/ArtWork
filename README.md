# ITEA 4 ArtWork (22019) — Software & Demonstrators

Repositório dedicado ao software, algoritmos, serviços e protótipos desenvolvidos no âmbito do projeto europeu **ARTWORK (22019)**, financiado no quadro **EUREKA / ITEA 4** na área de *Smart Industry* (*The Smart and Connected Worker*).

---

## Sobre o Projeto ArtWork

O projeto **ArtWork** foca-se no desenvolvimento de ferramentas inteligentes e algoritmos baseados em Inteligência Artificial para apoiar trabalhadores industriais, melhorar as condições de trabalho e aumentar a sustentabilidade e flexibilidade da indústria face a novos produtos e materiais.

* **Programa:** EUREKA / ITEA 4 (Projeto `22019 ARTWORK`, ITEA Call 2022)
* **Período:** 2024 - 2027
* **Website oficial:** [artworkproject.org](https://artworkproject.org) | [Ficha ITEA 4](https://itea4.org/project/artwork.html)

### Áreas Técnicas (Work Packages)

O trabalho do projeto organiza-se em torno de vários *work packages* (WPs), incluindo:
* **WP1 — Industrial Use Cases:** Casos de uso industriais, requisitos e arquitetura de referência.
* **WP2 — Digital Twin and Simulation:** *Digital twins* de ambientes fabris e simulação para análise de processos.
* **WP3 — AI-Based Worker Assistance:** Instruções de trabalho digitais sensíveis ao contexto e planeamento/escalonamento automatizado.
* **WP4 — Context-Based Worker Support:** IA e visão computacional para avaliação ergonómica e apoio ao trabalhador em tempo real.
* **WP5 — Demonstrators:** Integração e validação de soluções de hardware e software em cenários industriais reais.
* **WP6 & WP7 — Disseminação, Exploração, Padronização e Gestão:** Transferência de conhecimento, adoção industrial, normas e gestão do projeto.

### Consórcio Europeu

O projeto reúne parceiros industriais, tecnológicos e académicos da **Suécia**, **Alemanha** e **Portugal** (coordenado pela Volvo Group), incluindo entidades como Volvo Group, Atlas Copco Industrial Technique, Chalmers University of Technology, Luleå University of Technology, DFKI, ISEP, entre outros parceiros do consórcio.

---

## Sobre o Repositório

Este repositório reúne os módulos de software desenvolvidos para construir e manter **digital shadows** de **Operador** (*Operator*) e de **Lote** (*Lot*) aplicadas à indústria têxtil, utilizando o **Orion Context Broker** da *framework* **FIWARE** para gestão de contexto em tempo real no âmbito do projeto europeu **ITEA 4 ArtWork (22019)**.

* **Digital Shadow de Operador:** Representação digital sincronizada do estado, contexto e atividade do trabalhador na linha têxtil para apoiar assistência inteligente e monitorização operacional.
* **Digital Shadow de Lote:** Acompanhamento em tempo real do estado, progresso, parâmetros de processo e rastreabilidade dos lotes de produção têxtil.
* **Integração FIWARE (Orion Context Broker):** Publicação, consulta, subscrição e atualização de entidades e atributos de contexto segundo o modelo de dados e interfaces NGSI / FIWARE.


## Conteúdo Deste Repositório

```text
.
├── docs/            # Documentação técnica, diagramas e notas de arquitetura
├── docker/          # Configuração dos contentores da aplicação (inclui dockercompose.yml)
├── examples/        # [Planeado] Exemplos de entidades JSON para "Operator" e "Lot"
└── README.md        # Documentação do repositório
