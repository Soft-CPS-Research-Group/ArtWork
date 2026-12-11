# Documentation - Digital Shadows (ITEA 4 ArtWork)

Technical documentation for the **Digital Shadow** modules developed within the **ITEA 4 ArtWork (22019)** project for the apparel industry, supported by the **FIWARE** **Orion Context Broker** and the **NGSI-LD** data model.

## Available Pages

* **[Operator Entity (`ApparelOperator`)](./operator.md):** Specification of the NGSI-LD model, properties, relationships, Lot production metrics, and ergonomics indicators for the operator (with a primary focus on sewing and expandable to other apparel operations such as pressing or packing).
* **[Lot Entity (`ProductionLot`)](./lot.md):** Draft specification of the NGSI-LD model for tracking a Lot of apparel items across the production chain.
* **[REST Updates (`curl`)](./rest_curl.md):** Instructions and `curl` examples for updating `ApparelOperator` attributes via REST requests in NGSI-LD.
* **[REST Updates (Python)](./rest_python.md):** Instructions and Python examples (`requests`) for updating `ApparelOperator` attributes via REST requests in NGSI-LD.
* **Architecture and Docker Environment *(in preparation)*:** Overview of data flow with the FIWARE Orion Context Broker and container execution.

## Data Model Conventions

* Entities follow the **NGSI-LD** format (`id`, `type`, `@context`, `Property`, and `Relationship`).
* Timestamp fields use the `observedAt` attribute in ISO 8601 UTC format.
* Numeric quantities use standardised `unitCode` values where applicable (for example, `H87` for pieces/units, `SEC` for seconds, and `P1` for percentage).
