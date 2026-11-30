# SAP TM glossary (reference for the sap-tm-glossary skill)

Scope: S/4HANA TM. Items marked **(verify)** are from memory and should be checked in the system (SPRO, Fiori apps library) before being quoted to a customer.

Process flow for orientation:
`Order (SO/PO/STO or FWO) → Freight Unit → Planning (Freight Order / Freight Booking) → Execution (events, tendering) → Charges → Freight Settlement / Forwarding Settlement`

---

## Transportation Requirement / OTR / DTR
- **Definition:** Order-based transportation requirement (OTR) is created from an ERP document (sales order, purchase order, stock transfer order); delivery-based (DTR) from an outbound/inbound delivery.
- **Purpose:** Brings logistics demand from SD/MM into TM.
- **Settings:** Logistics integration profile, OTR/DTR types; in embedded S/4 TM the integration is via the *Logistics Integration* settings and order/delivery type assignment. **(verify exact paths for your release)**
- **Relations:** Source of freight units.
- **Example:** A sales order for 20 pallets creates an OTR, which builds 2 freight units.

## Forwarding Order (FWO)
- **Definition:** Customer order to a logistics service provider (LSP) to transport goods; the LSP's "sales" document.
- **Purpose:** Captures the shipper's request, its stages, and the price agreed with the customer.
- **Settings:** Forwarding order type (SPRO → TM → Forwarding Order Management → Forwarding Order). Fiori: *Create/Manage Forwarding Orders* **(verify app names)**; GUI transaction /SCMTMS/FWO **(verify)**.
- **Relations:** Builds freight units; charges come from a forwarding agreement; settled by forwarding settlement document (FWSD).
- **Example:** A retailer asks an LSP to move a container from Shanghai to Hamburg; the LSP creates an FWO with pre-carriage, main carriage and on-carriage stages.

## Freight Unit (FU)
- **Definition:** The smallest set of goods that TM transports together through the whole chain; the basic unit of planning.
- **Purpose:** Splits or consolidates order items into plannable units that are assigned to freight orders/bookings.
- **Settings:** Freight unit type (SPRO → TM → Planning → Freight Unit → Define Freight Unit Types) **(verify path)**; built by a freight unit building rule (FUBR). Fiori: *Freight Units* / planning cockpit (transportation cockpit).
- **Relations:** Created from OTR/DTR or FWO; planned onto freight orders or freight bookings; selected for planning by a selection profile.
- **Example:** A sales order for 30 pallets with a FUBR that splits at 12 pallets creates 3 FUs (12 + 12 + 6), which can go on different trucks.

## Freight Unit Building Rule (FUBR)
- **Definition:** Rule that controls how freight units are built from requirement documents.
- **Purpose:** Decides consolidation (one FU per order, per item, per delivery…) and split quantities (by weight, volume, pallets).
- **Settings:** Consolidation strategy, split quantity and unit, critical quantity, FU type. Assigned in the order type or through a condition. **(verify field names)**
- **Relations:** Input = OTR/DTR/FWO; output = freight units.
- **Example:** "Split by 24 t gross weight" so no FU exceeds one truck's capacity.

## Freight Order (FO)
- **Definition:** Document for executing a transport by road or rail (and other land transport), usually with one carrier.
- **Purpose:** Holds the vehicle/carrier, stages, dates, assigned freight units, and is the base for tendering, execution and freight settlement.
- **Settings:** Freight order type (SPRO → TM → Freight Order Management → Freight Order → Define Freight Order Types). Fiori: *Manage Freight Orders* **(verify)**; GUI /SCMTMS/TOR_EDIT **(verify)**.
- **Relations:** Contains FUs; carrier chosen by carrier selection or tendering; charges from freight agreement; settled through Freight Settlement Document (FSD).
- **Example:** Truck from Hamburg DC to Munich store carrying 3 FUs, assigned to carrier X.

## Freight Booking (FB)
- **Definition:** Booking of cargo space with a sea or air carrier.
- **Purpose:** Reserves capacity on a vessel/flight (often before freight is known) and links the main carriage to the schedule.
- **Settings:** Freight booking type (ocean / air), schedules, booking confirmation. **(verify)**
- **Relations:** FUs (or container units) assigned to it; often linked to an FO for pre- or on-carriage.
- **Example:** 2 × 40' containers booked on a vessel Rotterdam → New York.

## Planning Profile
- **Definition:** Collection of profiles and settings used for transportation planning in the transportation cockpit or in background planning.
- **Purpose:** Defines the planning horizon, which documents to show, and which optimizer/manual planning settings to use.
- **Settings:** In current releases it bundles a *selection profile*, *planning profile settings* (capacity, optimizer, VSR) and optionally layout. Also called "profile and layout set" in the cockpit. **(verify how your release names it)**
- **Relations:** Uses selection profiles; drives creation of FOs from FUs.
- **Example:** Profile "DE_ROAD_NEXT3DAYS" selects FUs from German plants for the next 3 days and plans them with the optimizer.

## Selection Profile
- **Definition:** Filter that defines which documents (FUs, FOs, bookings) are loaded for planning.
- **Purpose:** Limits planning to a region, time window, order type, etc.
- **Settings:** Time-related selection (pick-up/delivery window), geographical selection (locations, zones), additional attributes.
- **Relations:** Used by planning profiles and the transportation cockpit.
- **Example:** All FUs with pickup in zone "NORTH_DE" in the next 48 hours.

## Vehicle Scheduling and Routing (VSR) Optimizer
- **Definition:** Optimizer that assigns FUs to vehicles and builds routes.
- **Purpose:** Minimizes cost/distance while respecting capacities, time windows and incompatibilities.
- **Settings:** Optimizer settings, cost settings, incompatibility settings in the planning profile.
- **Relations:** Takes FUs and resources; creates FOs.

## Transportation Lane
- **Definition:** Connection between two locations or zones that defines which means of transport can be used between them.
- **Purpose:** Basis for routing, carrier selection and planning; holds carriers and costs per lane.
- **Settings:** Master data (Fiori *Manage Transportation Lanes*, GUI /SCMTMS/TRANSLANE **(verify)**), means of transport, carriers, validity.
- **Relations:** Part of the transportation network with locations, zones and schedules; used by planning and carrier selection.
- **Example:** Lane Hamburg DC → zone "BAVARIA" by truck, carriers X and Y.

## Transportation Zone
- **Definition:** Group of locations (by postal code, region or direct assignment).
- **Purpose:** Simplifies lanes and rates: one lane to a zone instead of one per location.
- **Relations:** Used in lanes, selection profiles and rate tables.

## Means of Transport (MTr) / Resource
- **Definition:** MTr is a class of vehicle (e.g. 40 t truck); a resource is a concrete vehicle or capacity.
- **Purpose:** Capacity and speed for planning.
- **Relations:** Used in lanes, FOs and the optimizer.

## Carrier Selection
- **Definition:** Function that proposes or assigns a carrier to an FO based on lanes, costs, priorities, allocations and business shares.
- **Relations:** Runs on FOs; uses transportation lanes and freight agreements.

## Tendering
- **Definition:** Sending a freight request for quotation to one or more carriers and processing their responses.
- **Purpose:** Get the carrier to accept the FO at a price.
- **Relations:** Follows planning / carrier selection; carrier responds via collaboration portal or EDI.

## Charge Calculation
- **Definition:** Determining transportation charges for an order or freight document from agreements, calculation sheets and rate tables.
- **Purpose:** Calculate expected costs (purchase side: FO/FB) or revenue (sales side: FWO).
- **Settings:** Charge calculation profile, calculation sheet, charge types, rate tables, scales, calculation rules.
- **Relations:** Uses freight agreement (purchase) or forwarding agreement (sales); result feeds settlement documents.
- **Example:** FO Hamburg → Munich: base rate per km from a rate table + fuel surcharge 8 %.

## Freight Agreement (FA)
- **Definition:** Contract with a carrier that holds rates and terms for buying transport services.
- **Purpose:** Source of purchase prices for charge calculation on FOs/FBs.
- **Settings:** Agreement type, items with calculation sheets and rate tables, validity, carriers, purchasing org. Fiori: *Manage Freight Agreements* **(verify)**.
- **Relations:** Used by charge calculation on FO/FB; counterpart on sales side is the **Forwarding Agreement** (FWA) with the customer.

## Calculation Sheet / Rate Table
- **Definition:** Calculation sheet lists the charge types and how they are calculated; a rate table holds the actual prices by scale (distance, weight, zone…).
- **Relations:** Contained in freight/forwarding agreements; used in charge calculation.

## Freight Settlement Document (FSD)
- **Definition:** Document that transfers FO/FB charges to MM for invoice verification and to accounting.
- **Purpose:** Pay the carrier (purchase order / service entry sheet created in MM, invoice in MIRO or self-billing).
- **Relations:** Created from FO/FB after charge calculation; sales-side counterpart is the **Forwarding Settlement Document (FWSD)**, which goes to SD billing.

## Event Management / Execution
- **Definition:** Recording of events (loading begin, departure, arrival, proof of delivery) on FOs.
- **Purpose:** Track status and trigger follow-ups (e.g. settlement only after POD).
- **Relations:** On FOs/FBs; may integrate with SAP Event Management / Global Track and Trace **(verify product naming for your landscape)**.

## Transportation Cockpit
- **Definition:** Main planning UI to see FUs, FOs and resources, and plan manually or with the optimizer.
- **Relations:** Opened with a planning profile / profile set; Fiori tile *Transportation Cockpit* **(verify)**.
