# PharmaFlow Use Case Specification

| Document field | Value |
|---|---|
| Document code | ISP392-IS2005-G3-REQ-UCS-v1.1 |
| Document title | PharmaFlow Use Case Specification |
| SDLC phase | Requirements analysis |
| Modeling method | UML Use Case Modeling |
| Version / status | 1.1 / Analysis baseline for stakeholder validation |
| Supersedes | Consolidated 32-use-case list in the project brief; retains its source traceability |
| Scope note | UC33 is derived from the supplied licensing/compliance reference and requires scope confirmation |

## 1. Purpose

This specification models PharmaFlow capabilities as actor-goal use cases, distinguishes user-visible goals from supporting system behavior, records key alternate paths and business-rule constraints, and provides traceability to the two supplied Word documents. It is intended to support requirements review, solution architecture, backlog decomposition, and acceptance-test design. It does not prescribe screens, database schema, APIs, or implementation technology.

## 2. Source documents and interpretation

1. `PharmaFlow_ A Smart Inventory & Sales Management System for Private Pharmacies.docx` supplies the consolidated 32 use cases, actors, business context, and third-party interfaces.
2. `5.Business Rules _6.References & Regulatory Compliance (1).docx` supplies Rx/OTC, FEFO, auditability, alert, RBAC, privacy, regulatory references, and licensing/compliance requirements.
3. Source trace markers below use **P** for the PharmaFlow project brief and **R** for the business-rules/regulatory document. Source UC numbers are the numbers printed in those documents; the normalized UC01–UC33 identifiers in this specification are stable identifiers for this baseline.
4. The regulatory source names authorities, certificates, conditions, and thresholds. They are reproduced as requirements to validate with the pharmacy owner/compliance stakeholder; this specification is not a legal interpretation.
5. The supplied business scope names Customer, Owner/Admin, Staff, Gemini API, and DAV as the five principal actors. Pharmacist-in-Charge responsibilities are modeled under Owner/Admin with the professional qualification/authorization condition stated where relevant. Supporting actors such as Firebase Authentication, barcode reader, payment provider, SendGrid, suppliers, Department of Health, and fire-safety authority appear only where they participate in a use case.

## 3. System boundary and actors

**System:** PharmaFlow Smart Inventory & Sales Management System for Private Pharmacies.

| Actor | Type | Goals and boundary |
|---|---|---|
| Customer | Primary human actor | Browse products, manage account/cart, order, pay, review and track own orders; provide consent for optional profile/loyalty/health-data processing. |
| Pharmacy Owner / Admin | Primary human actor | Register pharmacy, administer users and master data, manage inventory/procurement/compliance, configure promotions, and review business information. Professional actions require an appropriately authorized person. |
| Pharmacy Staff | Primary human actor | Operate the POS and assigned shift, look up routine stock, process permitted checkout/receipts/returns, and receive operational alerts. Cannot access overall financials, COGS, purchase prices, or user administration. |
| Gemini API | Supporting external system | Return demand forecasts and, if the integration is enabled and validated, drug-interaction analysis. Receives only the minimum permitted, de-identified data. The system remains responsible for applying policy and showing results. |
| National Pharmaceutical Database (DAV) | Supporting external system | Receive pharmacy synchronization records and return acknowledgement or rejection/status. |
| Supplier | Supporting external actor | Receive purchase orders and coordinate delivery/returns; supplier status may be entered by an authorized pharmacy user when no direct interface exists. |
| Identity, barcode, payment, and notification services | Supporting external systems | Firebase/OAuth authentication, client-side barcode decoding, payment authorization, and email/notification delivery as configured. |
| Department of Health / fire-safety authority | Supporting external authority | Issue or inspect applicable permits/certificates and provide compliance evidence/status outside the system. |

## 4. Use-case overview

The diagram set is appended to `02_Requirement/Diagram.drawio` as four pages: consolidated overview, customer commerce, POS and patient safety, and inventory/procurement/compliance. Ellipses identify use cases; solid associations identify participating actors; `<<include>>` marks required reused behavior; `<<extend>>` marks conditional behavior. Detailed specifications below are authoritative if a diagram label is shortened for legibility.

### 4.1 Normalized use-case catalogue

| ID | Use case | Primary actor | Supporting actors | Source trace |
|---|---|---|---|---|
| UC01 | Secure registration and login | Customer / Owner / Staff | Firebase Authentication | P UC3; U UseCase UC4 |
| UC02 | Manage customer information | Customer | — | U UC5 |
| UC03 | Search and browse products | Customer | — | U UC6 |
| UC04 | Manage shopping cart | Customer | — | U UC7 |
| UC05 | Place an online order | Customer | Payment service, notification service | U UC8 |
| UC06 | View order history | Customer | — | U UC9 |
| UC07 | Track an online order | Customer | Supplier/delivery status via authorized user | U UC10 |
| UC08 | Register pharmacy and create Admin | Owner/Admin | Firebase Authentication, email service | P UC1; U UC1 |
| UC09 | Manage staff accounts and roles | Owner/Admin | — | P UC2; U UC2 |
| UC10 | Maintain medication catalog | Owner/Admin | Barcode reader (optional) | P UC4; U UC11 |
| UC11 | Manage suppliers | Owner/Admin | — | P UC5; U UC12 |
| UC12 | Receive stock by batch | Owner/Admin (authorized receiver) | Supplier, barcode reader, DAV | P UC6; U UC13 |
| UC13 | Create, approve, and send purchase order | Owner/Admin | Gemini API (optional), supplier, SendGrid | P UC13; U UC20 |
| UC14 | Track purchase orders | Owner/Admin | Supplier | P UC14; U UC21 |
| UC15 | View management dashboard | Owner/Admin | — | P UC15; U UC22 |
| UC16 | View business reports | Owner/Admin | — | P UC16; U UC23 |
| UC17 | Review AI sales forecast | Owner/Admin | Gemini API | P UC17; U UC24 |
| UC18 | Manage patient profiles | Owner/Admin (authorized professional) | Customer, notification service | P UC20; U UC27 |
| UC19 | Return goods to supplier | Owner/Admin | Supplier, SendGrid (optional) | P UC22; U UC29 |
| UC20 | Configure promotions and loyalty | Owner/Admin | Customer | P UC26; U UC33 |
| UC21 | Sell at pharmacy POS | Staff | Barcode reader, Customer | P UC7; U UC14 |
| UC22 | Checkout and record payment | Staff | Customer, payment service | P UC8; U UC15 |
| UC23 | Issue sales receipt/invoice | Staff | DAV | P UC9; U UC16 |
| UC24 | Deduct inventory using FEFO | PharmaFlow (supporting behavior) | — | P UC10; U UC17 |
| UC25 | Receive low-stock alerts | Owner/Admin / Staff | Notification service | P UC11; U UC18 |
| UC26 | Receive near-expiry alerts | Owner/Admin / Staff | Notification service | P UC12; U UC19 |
| UC27 | Convert sales units | Staff | — | P UC18; U UC25 |
| UC28 | Record prescription information | Staff | Customer | P UC19; U UC26 |
| UC29 | Process customer return/refund | Staff | Owner/Admin (authorized professional), Customer, payment service | P UC21; U UC28 |
| UC30 | Manage shifts and handover | Staff | Owner/Admin (oversight) | P UC23; U UC30 |
| UC31 | Check drug interactions (DDI) | Staff | Gemini API (if enabled), Owner/Admin for authorized override | P UC24; U UC31 |
| UC32 | Synchronize pharmacy records with DAV | PharmaFlow (supporting behavior) | DAV, Owner/Admin for exception handling | P UC25; U UC32 |
| UC33 | Maintain licenses and compliance evidence | Owner/Admin | Department of Health, fire-safety authority | Derived from R sections 6–8; stakeholder validation required |

## 5. Use case specifications

### 5.1 Identity and customer commerce

#### UC01 — Secure registration and login

- **Goal / primary actors:** Establish an authenticated session for Customer, Owner/Admin, or Staff.
- **Trigger:** Actor chooses register, sign in, or an enabled federated sign-in option.
- **Preconditions:** The application is reachable; a registration email/identity is not already bound to a conflicting account.
- **Main flow:** 1) Actor submits credentials or selects an identity provider. 2) PharmaFlow validates the request with Firebase Authentication/OAuth. 3) For a new account, the actor verifies the contact channel and accepts applicable terms/privacy notices. 4) PharmaFlow establishes a session, resolves tenant and role, and presents only authorized functions.
- **Alternates / exceptions:** Invalid credentials, duplicate identity, expired verification, provider outage, locked/disabled account, or unassigned role causes a safe rejection and recovery guidance; no unauthorized session is created.
- **Postconditions:** Successful authentication is auditable; role/tenant context is active. Failed attempts do not expose account secrets.
- **Rules / trace:** RBAC applies to every request; collect consent when personal data is processed. P UC3; U UC4; R 5.5 and 6.3.

#### UC02 — Manage customer information

- **Goal / primary actor:** Customer maintains own contact and delivery details.
- **Trigger:** Customer opens account profile or checkout requests missing information.
- **Preconditions:** Customer is authenticated.
- **Main flow:** 1) PharmaFlow displays the Customer's own profile. 2) Customer adds or edits contact/address fields. 3) PharmaFlow validates required formats and consent/purpose. 4) PharmaFlow saves the update and confirms it.
- **Alternates / exceptions:** Invalid address/contact is highlighted; another customer's record is never disclosed; withdrawal/deletion requests follow applicable retention and privacy policy.
- **Postconditions:** Authorized profile data is current and access-controlled.
- **Rules / trace:** Minimize collection; encrypt and restrict personal data. U UC5; R 6.3.

#### UC03 — Search and browse products

- **Goal / primary actor:** Customer locates medicines/products offered by the pharmacy.
- **Trigger:** Customer enters a name, code, or category or opens the catalog.
- **Preconditions:** Product catalog is published for customer viewing.
- **Main flow:** 1) Customer submits a search/filter. 2) PharmaFlow returns matching active products and customer-visible information. 3) Customer opens a product detail.
- **Alternates / exceptions:** No match produces an empty state; unavailable or non-customer-visible items are not purchasable. Prescription items are clearly classified and are not represented as OTC.
- **Postconditions:** No inventory or order state changes.
- **Rules / trace:** Rx/OTC distinction and permitted product information. U UC6; R 5.1.

#### UC04 — Manage shopping cart

- **Goal / primary actor:** Customer maintains a proposed online order.
- **Trigger:** Customer adds a product or changes/removes a cart line.
- **Preconditions:** Catalog item is active; customer session or supported guest-cart context exists.
- **Main flow:** 1) Customer adds a product and quantity. 2) PharmaFlow validates sellable quantity and displays price/availability. 3) Customer edits quantity or removes lines. 4) PharmaFlow recalculates totals and retains the cart for checkout.
- **Alternates / exceptions:** Inventory/price changes invalidate stale cart details and require customer confirmation; Rx lines carry a prescription requirement to checkout.
- **Postconditions:** Cart reflects the latest accepted selection; no sale is committed.
- **Rules / trace:** No expired stock offered; unit/base quantity integrity. U UC7; P UC4/UC18; R 5.1–5.2.

#### UC05 — Place an online order

- **Goal / primary actor:** Customer submits an online order.
- **Trigger:** Customer selects Place Order.
- **Preconditions:** Cart is non-empty; customer provides valid delivery/contact details and a supported payment method; required Rx evidence is captured if online Rx dispensing is in scope.
- **Main flow:** 1) PharmaFlow revalidates products, price and available stock. 2) Customer confirms quantities, address and payment method. 3) PharmaFlow requests payment authorization where required. 4) PharmaFlow creates an order with a unique reference and current status. 5) Customer receives confirmation.
- **Alternates / exceptions:** Stock/price changed—request confirmation; payment declined—do not mark paid and allow retry/cancel; Rx legality/evidence cannot be satisfied—block the affected line/order pending authorized review; duplicate submit is idempotently handled.
- **Postconditions:** Order and payment state are recorded consistently; inventory reservation/deduction follows the agreed fulfillment policy.
- **Rules / trace:** Online ordering is present in UseCase.docx but differs from counter POS. P UC8 may cover the analogous payment capability; U UC8.

#### UC06 — View order history

- **Goal / primary actor:** Customer reviews own previous orders.
- **Trigger:** Customer opens Order History.
- **Preconditions:** Customer is authenticated.
- **Main flow:** 1) PharmaFlow retrieves orders belonging to the current customer. 2) Customer filters or selects an order. 3) PharmaFlow displays order lines, payment/status and relevant receipt details.
- **Alternates / exceptions:** No orders yields an empty state; access to another customer's order is denied.
- **Postconditions:** Read-only interaction; access is recorded as required by privacy policy.
- **Rules / trace:** Tenant/customer data segregation. U UC9; R 6.3.

#### UC07 — Track an online order

- **Goal / primary actor:** Customer sees the progress of an online order.
- **Trigger:** Customer opens an order or selects Track Order.
- **Preconditions:** Order belongs to the authenticated customer.
- **Main flow:** 1) PharmaFlow retrieves the latest order and fulfillment status. 2) Customer sees accepted, preparing, dispatched, delivered, or exception state as supported. 3) Status changes are shown with timestamps where available.
- **Alternates / exceptions:** External delivery/supplier update is unavailable—the last known status is shown as stale; cancelled/failed orders show next steps.
- **Postconditions:** No order state change by viewing.
- **Rules / trace:** Status history must not reveal other customers' data. U UC10.

### 5.2 Pharmacy administration and management

#### UC08 — Register pharmacy and create Admin

- **Goal / primary actor:** Owner establishes a pharmacy tenant and its first administrator.
- **Trigger:** Owner selects Register Pharmacy.
- **Preconditions:** Owner has authority to register the pharmacy; unique email/tenant identifiers are available.
- **Main flow:** 1) Owner enters pharmacy and account details. 2) PharmaFlow validates required fields and uniqueness. 3) Identity service verifies the account. 4) PharmaFlow creates tenant and Admin relationship. 5) Owner confirms registration and enters initial setup.
- **Alternates / exceptions:** Duplicate tax/business identifier, invalid data, or identity-service failure prevents tenant activation and returns actionable errors.
- **Postconditions:** Tenant and verified initial Admin exist, or no active tenant is created.
- **Rules / trace:** Tenant isolation and authenticated owner identity. P UC1; U UC1.

#### UC09 — Manage staff accounts and roles

- **Goal / primary actor:** Owner/Admin grants and revokes least-privilege access.
- **Trigger:** Admin opens User Management.
- **Preconditions:** Admin is authenticated and authorized for the tenant.
- **Main flow:** 1) Admin creates or selects a staff account. 2) Admin assigns role and allowed scope. 3) PharmaFlow validates authorization and persists the change. 4) Affected user is notified where configured; audit event is recorded.
- **Alternates / exceptions:** Non-admin attempt is denied; last active administrator cannot be removed without an approved recovery route; inactive account is disabled rather than erasing required audit history.
- **Postconditions:** Role is effective for subsequent access checks.
- **Rules / trace:** Staff cannot manage users, financial reports, COGS, or purchase prices. P UC2; U UC2; R 5.5.

#### UC10 — Maintain medication catalog

- **Goal / primary actor:** Owner/Admin maintains product master data used in sale, inventory and compliance.
- **Trigger:** Admin adds, edits, views, activates, or deactivates a medication.
- **Preconditions:** Admin has catalog permission; unique product identifier is available for a new record.
- **Main flow:** 1) Admin enters name, active ingredient, strength, SKU, Rx/OTC classification, units/conversion and permitted price/threshold fields. 2) PharmaFlow validates completeness and uniqueness. 3) PharmaFlow saves and exposes the item to authorized workflows.
- **Alternates / exceptions:** Missing Rx/OTC classification or invalid conversion is rejected; a product with transaction history is deactivated/soft-deleted rather than physically erased; duplicate SKU is rejected.
- **Postconditions:** Current catalog is available to search, stock and POS functions; changes are attributable.
- **Rules / trace:** Rx/OTC must be distinguished; staff cannot edit purchase price. P UC4; U UC11; R 5.1, 5.5.

#### UC11 — Manage suppliers

- **Goal / primary actor:** Owner/Admin maintains supplier contacts and supplied products.
- **Trigger:** Admin adds or updates a supplier.
- **Preconditions:** Admin has supplier-management permission.
- **Main flow:** 1) Admin enters supplier identity, contact, email and product associations. 2) PharmaFlow validates required fields. 3) PharmaFlow saves supplier details for PO and return workflows.
- **Alternates / exceptions:** Invalid/missing email prevents automated PO delivery; historical supplier records are deactivated rather than erased when referenced by transactions.
- **Postconditions:** Supplier can be selected for procurement/returns.
- **Rules / trace:** Retain traceability of supplier-related transactions. P UC5; U UC12.

#### UC12 — Receive stock by batch

- **Goal / primary actor:** Owner/Admin or authorized receiver records an inbound delivery accurately.
- **Trigger:** A supplier delivery or authorized stock receipt is ready for inspection.
- **Preconditions:** Product and supplier exist; receiver is authorized; source PO/reference is identified when applicable.
- **Main flow:** 1) Receiver selects or scans product. 2) Receiver enters batch, quantity, cost and expiration data. 3) PharmaFlow validates product, required batch/expiry and quantity. 4) Receiver confirms physical receipt. 5) PharmaFlow records batch-level stock, audit data and DAV sync work item.
- **Alternates / exceptions:** PO mismatch, damaged/short shipment, expired or invalid batch is held/rejected or recorded as discrepancy; duplicate submission is prevented; manual adjustment follows UC24? No: it is recorded through an authorized adjustment with reason and immutable audit trail.
- **Postconditions:** Accepted stock is available by batch and expiry; exceptions remain traceable.
- **Rules / trace:** Every inbound transaction is recorded; FEFO order is available; scan is optional. P UC6; U UC13; R 5.2–5.3 and 6.2.

#### UC13 — Create, approve, and send purchase order

- **Goal / primary actor:** Owner/Admin converts replenishment need into an authorized PO.
- **Trigger:** Low-stock/reorder recommendation or Admin-initiated procurement.
- **Preconditions:** Supplier and candidate products exist; Admin is available for final approval.
- **Main flow:** 1) Admin selects items and proposed quantities, optionally considering Gemini forecast. 2) PharmaFlow prepares a Draft PO. 3) Admin reviews supplier, quantities and commercial details. 4) Admin approves. 5) PharmaFlow records approval, creates the PO document and sends it through the configured email channel. 6) Status becomes Ordered and is available in UC14.
- **Alternates / exceptions:** Admin edits/rejects draft; supplier email is missing; send fails and remains retryable; AI is unavailable and manual quantities may be used. No AI output can approve or send an order autonomously.
- **Postconditions:** Approved order has a traceable status and delivery request; rejected draft is not sent.
- **Rules / trace:** Owner-only approval; staff cannot see cost/purchase price. P UC13; U UC20; R 5.4–5.5.

#### UC14 — Track purchase orders

- **Goal / primary actor:** Owner/Admin monitors PO from draft to receipt or exception.
- **Trigger:** Admin opens purchase-order tracking or records supplier update.
- **Preconditions:** PO exists in the current tenant.
- **Main flow:** 1) PharmaFlow lists POs and current status. 2) Admin opens a PO. 3) Admin records/receives supplier acknowledgement, delivery progress, partial delivery or receipt. 4) PharmaFlow timestamps and audits status changes; receipt starts UC12.
- **Alternates / exceptions:** Supplier response missing, partial shipment, cancellation or discrepancy is recorded as an exception; status cannot skip required authorization states.
- **Postconditions:** PO status/history reflects known events.
- **Rules / trace:** Keep supplier and receipt traceability. P UC14; U UC21.

#### UC15 — View management dashboard

- **Goal / primary actor:** Owner/Admin reviews current operational and business indicators.
- **Trigger:** Admin opens Dashboard.
- **Preconditions:** Authenticated Admin; relevant records are available.
- **Main flow:** 1) PharmaFlow aggregates today's sales, low stock, near-expiry items and configured summary metrics. 2) Admin selects a metric and navigates to its detail/workflow.
- **Alternates / exceptions:** Partial/stale data is labeled; unauthorized staff receives only permitted shift/operational information, not overall financial totals.
- **Postconditions:** Read-only decision support.
- **Rules / trace:** RBAC and data freshness must be respected. P UC15; U UC22; R 5.5.

#### UC16 — View business reports

- **Goal / primary actor:** Owner/Admin evaluates sales and inventory performance.
- **Trigger:** Admin selects report type and date range.
- **Preconditions:** Authenticated Admin with reporting permission.
- **Main flow:** 1) Admin selects products, time period and measures. 2) PharmaFlow aggregates sales, margin, COGS and inventory value. 3) Admin views or exports results.
- **Alternates / exceptions:** Invalid range is rejected; incomplete source data is disclosed; staff access to overall reports/COGS is denied.
- **Postconditions:** Report output is available under tenant permissions.
- **Rules / trace:** COGS/reporting data remains restricted. P UC16; U UC23; R 5.3, 5.5.

#### UC17 — Review AI sales forecast

- **Goal / primary actor:** Owner/Admin reviews next-period demand estimates for planning.
- **Trigger:** Admin requests a forecast or opens available forecast results.
- **Preconditions:** Sufficient historical aggregate sales data and Gemini configuration are available.
- **Main flow:** 1) PharmaFlow prepares aggregated, de-identified time-series data. 2) Gemini returns forecasts for selected products/period. 3) PharmaFlow validates response shape and labels the result as a recommendation. 4) Admin reviews and may start UC13.
- **Alternates / exceptions:** Insufficient history, API failure, or invalid response yields no forecast and a clear retry/manual-planning path. No patient identifiers or health profile are sent.
- **Postconditions:** Forecast is stored/displayed with its period/source and does not itself change stock or create an approved PO.
- **Rules / trace:** No PII to cloud AI; human approval remains required. P UC17; U UC24; R 6.3.

#### UC18 — Manage patient profiles

- **Goal / primary actor:** Authorized Owner/Admin professional maintains patient support information and reminders.
- **Trigger:** Customer requests profile/history support and gives applicable consent, or authorized user updates the profile.
- **Preconditions:** User has the required professional authorization and tenant scope; purpose/consent is recorded.
- **Main flow:** 1) Authorized user creates/opens a patient profile. 2) User records minimum required contact, allergy/chronic-condition and purchase-history data. 3) PharmaFlow applies access restrictions and links relevant sales/prescription records. 4) Authorized user configures a medication reminder; notification is sent through an approved channel.
- **Alternates / exceptions:** Missing consent/purpose blocks optional processing; staff cannot view health history; patient requests are handled under retention/privacy policy; no patient data is sent to Gemini.
- **Postconditions:** Profile/history/reminder is available only to authorized users.
- **Rules / trace:** Explicit consent, encryption, purpose limitation and strict access. P UC20; U UC27; R 6.3.

#### UC19 — Return goods to supplier

- **Goal / primary actor:** Owner/Admin records goods sent back to supplier.
- **Trigger:** Near-expiry, defective or damaged batch is selected for supplier return.
- **Preconditions:** Batch and supplier are identifiable; Admin or authorized person confirms disposition.
- **Main flow:** 1) User selects batch, quantity and reason. 2) PharmaFlow checks available quantity and creates return record. 3) User confirms dispatch and sends/prints return document. 4) PharmaFlow updates stock and audit trail when the return leaves the pharmacy.
- **Alternates / exceptions:** Quantity exceeds available stock, batch is not identified, or supplier rejects return—the operation is blocked or recorded as pending/disputed; no silent adjustment.
- **Postconditions:** Returned quantity is removed from sellable stock and remains traceable.
- **Rules / trace:** Inventory movements recorded in real time with reason/user/time. P UC22; U UC29; R 5.3.

#### UC20 — Configure promotions and loyalty

- **Goal / primary actor:** Owner/Admin defines offers and customer loyalty rules.
- **Trigger:** Admin creates, changes, activates or ends a program.
- **Preconditions:** Admin has promotion permission; program dates and qualifying conditions are supplied.
- **Main flow:** 1) Admin defines eligibility, discount/points, period and exclusions. 2) PharmaFlow validates configuration. 3) Admin activates the program. 4) POS/online checkout evaluates eligible transactions and records earned/redeemed points.
- **Alternates / exceptions:** Invalid/conflicting rule is rejected; Rx products are excluded from prohibited price discounts; customer identity/consent is required for account-linked points.
- **Postconditions:** Active program is available to eligible sales channels; changes are auditable.
- **Rules / trace:** Rx discount restriction as specified by the project rules; privacy consent applies. P UC26; U UC33; R 6.3.

### 5.3 POS, inventory operations, and patient safety

#### UC21 — Sell at pharmacy POS

- **Goal / primary actor:** Staff builds a counter-sale basket.
- **Trigger:** Customer requests products at the pharmacy counter.
- **Preconditions:** Staff is authenticated and has an open shift; POS is available.
- **Main flow:** 1) Staff searches by name or scans barcode. 2) PharmaFlow returns sellable products and available batches, highlighting near-expiry items. 3) Staff selects items, quantity and unit. 4) PharmaFlow validates availability and calculates the basket. 5) Staff proceeds to UC22.
- **Alternates / exceptions:** No open shift, expired-only stock, unavailable product, or insufficient stock blocks the affected sale; user receives a clear message.
- **Postconditions:** An uncommitted sale basket is ready for checkout.
- **Rules / trace:** Expired batches cannot be sold; FEFO and Rx/OTC checks apply. P UC7; U UC14; R 5.1–5.2.

#### UC22 — Checkout and record payment

- **Goal / primary actor:** Staff completes payment for a POS basket.
- **Trigger:** Staff selects Checkout.
- **Preconditions:** Basket is valid; open shift exists; Rx evidence/required DDI handling is complete.
- **Main flow:** 1) PharmaFlow recalculates totals and eligible offers. 2) Staff/customer confirms amount. 3) Staff records cash, bank transfer/QR, card, e-wallet or supported split tender. 4) Payment service authorizes electronic payment if used. 5) PharmaFlow records payment and finalizes sale, invoking UC24 and UC23 receipt behavior.
- **Alternates / exceptions:** Payment decline/timeout leaves order unpaid and retryable; a changed basket requires reconfirmation; missing prescription or unresolved prohibited DDI blocks checkout.
- **Postconditions:** Successful sale/payment is recorded once; failure does not deduct stock as a completed sale.
- **Rules / trace:** A payment method is mandatory; staff cannot change list/purchase price. P UC8; U UC15; R 5.1, 5.5.

#### UC23 — Issue sales receipt/invoice

- **Goal / primary actor:** Staff gives the customer a transaction document.
- **Trigger:** Sale is successfully finalized.
- **Preconditions:** Sale and payment have a committed reference.
- **Main flow:** 1) PharmaFlow composes receipt/invoice from committed lines and actual batch movements. 2) Receipt includes required product, quantity, price and traceability fields. 3) Staff prints or sends it. 4) PharmaFlow queues eligible records for UC32 synchronization.
- **Alternates / exceptions:** Printer unavailable—allow reprint/digital delivery without duplicating sale; DAV sync failure does not erase the local receipt and is monitored by UC32.
- **Postconditions:** Receipt is linked to the sale and is reproducible from its audit record.
- **Rules / trace:** Batch/expiry traceability where required by pharmacy policy and compliance mapping. P UC9; U UC16; R 6.2.

#### UC24 — Deduct inventory using FEFO

- **Goal / primary actor:** PharmaFlow applies inventory movement for a finalized sale or authorized fulfillment.
- **Trigger:** UC22 commits a sale or UC05 fulfillment reaches the configured deduction point.
- **Preconditions:** Sale is valid and available batch quantities are known.
- **Main flow:** 1) PharmaFlow orders eligible non-expired batches by earliest expiry. 2) It allocates quantities across batches in FEFO order. 3) It atomically records actual batch movements and cost basis. 4) It updates stock and triggers applicable alerts/receipt trace.
- **Alternates / exceptions:** Insufficient aggregate sellable quantity rejects/rolls back the transaction; concurrent stock change causes revalidation; expired batches are excluded.
- **Postconditions:** Stock is synchronized with the completed sale; no batch becomes negative; movement is attributable.
- **Rules / trace:** FEFO across movement; real-time transaction recording and immutable audit for adjustments. P UC10; U UC17; R 5.2–5.3.

#### UC25 — Receive low-stock alerts

- **Goal / primary actors:** Owner/Admin and assigned Staff notice stock below configured safety level.
- **Trigger:** Stock is changed or a scheduled rule evaluates a SKU/category.
- **Preconditions:** Authorized user has configured a threshold and alert recipients.
- **Main flow:** 1) PharmaFlow compares sellable stock to threshold. 2) It creates an alert/reorder recommendation. 3) It displays the alert and sends configured notifications. 4) Authorized user may open UC13.
- **Alternates / exceptions:** Duplicate alerts are consolidated; missing contact route leaves an in-app alert; users without permission cannot alter thresholds.
- **Postconditions:** Alert state and acknowledgement are traceable.
- **Rules / trace:** Per-SKU/category thresholds and role-based configuration. P UC11; U UC18; R 5.4–5.5.

#### UC26 — Receive near-expiry alerts

- **Goal / primary actors:** Owner/Admin and assigned Staff identify aging batches before expiry.
- **Trigger:** Batch receipt/stock change or scheduled expiry evaluation.
- **Preconditions:** Batch has a valid expiry date; authorized personnel configure alert intervals.
- **Main flow:** 1) PharmaFlow evaluates configured intervals (e.g., 30/60/90/180 days). 2) It highlights qualifying batches on inventory and POS surfaces. 3) It notifies authorized recipients. 4) User prioritizes lawful sale or starts UC19.
- **Alternates / exceptions:** Already-expired batch is excluded from sale and raised as an urgent disposition; duplicate alerts are consolidated.
- **Postconditions:** Aging stock has a visible, traceable alert state.
- **Rules / trace:** Expiry intervals configurable; expired drug cannot be sold. P UC12; U UC19; R 5.2, 5.4.

#### UC27 — Convert sales units

- **Goal / primary actor:** Staff sells a product in a supported package unit while preserving base-unit inventory accuracy.
- **Trigger:** Staff selects box, blister, pill, or another configured unit in POS.
- **Preconditions:** Product has valid conversion factors and price policy.
- **Main flow:** 1) Staff selects display unit and amount. 2) PharmaFlow converts requested quantity to the smallest stock unit and derives price. 3) Staff confirms. 4) UC24 deducts exact base units.
- **Alternates / exceptions:** Missing/inconsistent factor or fractional unsupported quantity blocks the line; not enough stock is reported.
- **Postconditions:** Sale and inventory quantities use consistent units.
- **Rules / trace:** Inventory is stored in smallest base unit; only authorized roles can change price/conversion master data. P UC18; U UC25; R 5.2, 5.5.

#### UC28 — Record prescription information

- **Goal / primary actor:** Staff captures required prescription evidence for Rx dispensing.
- **Trigger:** Rx product is added to a POS/online basket.
- **Preconditions:** Item is classified Rx; privacy and prescription-handling policies are configured.
- **Main flow:** 1) PharmaFlow identifies Rx line(s). 2) Staff records prescription code or attaches image and prescriber/facility metadata (or authorized national e-prescription identifier). 3) PharmaFlow validates required fields/linkage and stores protected evidence. 4) Checkout is enabled only when evidence requirements are satisfied.
- **Alternates / exceptions:** Missing/invalid prescription blocks dispensing; upload/validation failure permits retry but not bypass; OTC lines do not require Rx metadata.
- **Postconditions:** Rx sale has traceable prescription evidence and restricted access.
- **Rules / trace:** Strict Rx/OTC distinction; mandatory prescription metadata for Rx. P UC19; U UC26; R 5.1, 6.2–6.3.

#### UC29 — Process customer return/refund

- **Goal / primary actor:** Staff receives an eligible return; an authorized professional validates returned medicine; customer receives an eligible refund.
- **Trigger:** Customer presents a sales receipt and requests return/refund.
- **Preconditions:** Original sale and batch can be identified; return is within configured policy; professional inspector is available where medicine restocking is proposed.
- **Main flow:** 1) Staff retrieves original sale/receipt. 2) PharmaFlow checks item, quantity and return rules. 3) Authorized professional inspects physical condition and cold-chain status. 4) If eligible, Staff records disposition and refund. 5) PharmaFlow credits the exact original batch only if approved for resale; otherwise records quarantine/write-off. 6) Audit trail and receipt are issued.
- **Alternates / exceptions:** No receipt, ineligible period, damaged/unverifiable product, cold-chain medicine, or failed refund blocks or routes to non-restock disposition with reason.
- **Postconditions:** Refund and inventory movement reconcile to the original sale and batch.
- **Rules / trace:** Returns and movements are audited; never restock to a different batch; required professional approval. P UC21; U UC28; R 5.3.

#### UC30 — Manage shifts and handover

- **Goal / primary actor:** Staff opens, closes and reconciles a work shift.
- **Trigger:** Staff starts or finishes a shift.
- **Preconditions:** Staff is authenticated; no conflicting open shift exists for the terminal/user according to pharmacy policy.
- **Main flow:** 1) Staff opens shift and records opening cash. 2) PharmaFlow associates POS sales/payments with the shift. 3) Staff closes shift and enters counted cash/notes. 4) PharmaFlow compares expected and counted amounts, displays variance and captures handover acknowledgement.
- **Alternates / exceptions:** Variance requires explanation; unresolved transactions or authorization failures prevent final closure or mark an exception; next shift cannot be silently merged.
- **Postconditions:** Shift totals, variance, users, and handover are auditable.
- **Rules / trace:** POS requires an open shift; payment method supports reconciliation. P UC23; U UC30.

#### UC31 — Check drug interactions (DDI)

- **Goal / primary actor:** Staff receives an interaction warning for a combination in a sale; authorized professional decides whether a permitted override applies.
- **Trigger:** A medicine is added/changed in a basket containing other medicines.
- **Preconditions:** Interaction data/service is configured; product active ingredients can be identified.
- **Main flow:** 1) PharmaFlow submits the minimum medicine/ingredient set to the configured checker (Gemini API only if approved for this use). 2) Checker returns interaction severity and explanation. 3) PharmaFlow displays a warning before checkout. 4) Staff removes/changes an item or requests authorized review. 5) Authorized professional records decision/reason where override is allowed.
- **Alternates / exceptions:** Checker unavailable/uncertain—show that the check could not be completed and follow configured professional review policy; no silent “safe” result. Unauthorized override is denied.
- **Postconditions:** Warning, response, user decision and rationale are traceable.
- **Rules / trace:** Do not send patient PII; high-severity override is role-restricted and reasoned. P UC24; U UC31; R 5.1, 6.3. Gemini DDI capability is a proposed integration requiring technical/clinical validation.

### 5.4 Synchronization and regulatory compliance

#### UC32 — Synchronize pharmacy records with DAV

- **Goal / primary actor:** PharmaFlow transmits configured pharmacy records; Admin monitors exceptions.
- **Trigger:** Sale, inbound receipt, prescription, stock movement, or scheduled sync event occurs.
- **Preconditions:** Pharmacy has applicable DAV credentials/configuration and a supported payload mapping.
- **Main flow:** 1) PharmaFlow creates a durable outbound work item. 2) It validates and transmits the permitted record to DAV. 3) DAV returns acknowledgement/rejection. 4) PharmaFlow stores status/reference and retries transient failures. 5) Admin reviews actionable failures.
- **Alternates / exceptions:** Credential/payload rejection is surfaced for correction; network failure remains queued; duplicate retry is idempotent; unresolved sync does not erase local transaction evidence.
- **Postconditions:** Each record has a traceable synchronized, pending, or failed status.
- **Rules / trace:** Integration with national drug database and GPP-related record traceability. P UC25; U UC32; R 6.1–6.2 and 8.

#### UC33 — Maintain licenses and compliance evidence (derived; validate scope)

- **Goal / primary actor:** Owner/Admin maintains evidence that the pharmacy has applicable business/professional permissions and operational compliance records.
- **Trigger:** Initial pharmacy setup, renewal/expiry approaching, change of responsible person/premises, or a compliance review.
- **Preconditions:** Owner/Admin is authorized; the pharmacy determines which licenses/permits apply to its legal form, product scope and premises.
- **Main flow:** 1) Admin records certificate/permit type, holder, issuing authority, identifier, effective/expiry dates and evidence location. 2) PharmaFlow evaluates completeness and upcoming expiry against configured policy. 3) Admin uploads or updates evidence for Business Registration Certificate, GPP certificate, Certificate of Eligibility for Pharmaceutical Business, and Pharmacy Practice Certificate as applicable. 4) If specially controlled drugs are in scope, Admin records the separate permit; if required by the premises, records fire-safety inspection/plan. 5) Admin reviews missing/expired evidence and assigns corrective action. 6) PharmaFlow preserves an audit history.
- **Alternates / exceptions:** Permit applicability is unknown—mark “Needs compliance review”, not “compliant”; expired/missing evidence triggers warning and escalation; external authority decision remains outside PharmaFlow unless a validated integration is specified.
- **Postconditions:** Pharmacy compliance evidence is organized and status is visible to authorized Owner/Admin; no certificate is represented as issued by PharmaFlow.
- **Rules / trace:** Derived from R sections 7–8, including PPC, BRC, GPP, Certificate of Eligibility, controlled-drug permit, DAV integration prerequisite, and conditional fire-safety records. Stakeholder/legal review is required before making this a committed product capability.

## 6. Cross-cutting business rules

| ID | Rule | Applies to | Trace |
|---|---|---|---|
| BR-01 | Product is explicitly classified Rx/ETC or OTC; Rx dispensing captures required prescription metadata; OTC does not require prescription fields. | UC10, UC21–UC22, UC28, UC31 | P UC4/UC7/UC19; R 5.1 |
| BR-02 | FEFO prioritizes the earliest-expiry sellable batch; expired inventory is excluded from sale; near-expiry batches are highlighted. | UC12, UC21, UC24, UC26–UC27 | P UC6/UC10/UC12; R 5.2 |
| BR-03 | Sales, returns and stock movements are recorded in real time; manual adjustment requires standard reason, explanatory notes, user ID and timestamp in immutable audit trail. | UC12, UC19, UC23–UC24, UC29–UC32 | R 5.3 |
| BR-04 | Authorized personnel configure SKU/category low-stock thresholds and expiry intervals; threshold breach creates a reorder recommendation/alert. | UC09, UC25–UC26 | P UC11–UC12; R 5.4 |
| BR-05 | Staff is restricted to operational POS/routine lookup and cannot view overall financial reports/COGS, edit purchase prices, or manage accounts/permissions. | UC09–UC10, UC15–UC16, UC21–UC23 | P Access Control; R 5.5 |
| BR-06 | Customer PII and health data are purpose-limited, consented, encrypted and access-controlled; do not send patient identifiers/health profiles to Gemini. | UC02, UC05–UC06, UC18, UC20, UC28, UC31 | P References; R 6.3 |
| BR-07 | DAV and licensing evidence requirements depend on confirmed pharmacy scope and applicable authority rules; external regulatory decisions are not generated by PharmaFlow. | UC12, UC23, UC32–UC33 | P UC25; R 6–8 |

## 7. Use-case relationships

- UC05 `<<include>>` UC01 when checkout requires an authenticated account; guest checkout is a stakeholder decision.
- UC21 `<<include>>` UC27 for products sold in a non-base unit.
- UC22 `<<include>>` UC24 after successful sale commit and `<<include>>` UC23 to issue the transaction document.
- UC22 `<<extend>>` UC28 when at least one basket item is Rx.
- UC22 `<<extend>>` UC31 when the basket contains multiple interaction-checkable medicines and the checker is enabled.
- UC22 `<<extend>>` UC20 when a loyalty/promotion rule qualifies and is enabled.
- UC12 `<<include>>` UC32 for applicable inbound records; UC23 `<<include>>` UC32 for applicable sale records. Sync can be asynchronous after local commit.
- UC25 and UC26 are triggered by inventory events/scheduled evaluation; they may lead to UC13 or UC19 respectively.
- UC17 `<<extend>>` UC13 as optional forecast input; it never bypasses Admin approval.
- UC29 includes original-sale/batch lookup and authorized inspection before any returned medicine is restocked.

## 8. Non-functional and architecture implications for later SDLC phases

1. Enforce tenant isolation and RBAC at the authorization boundary, not only by hiding interface controls.
2. Use a durable audit/event record for stock, sale, return, payment, role and sync transitions; define retention and correction policy with compliance stakeholders.
3. Design sale finalization and FEFO allocation as an atomic, concurrency-safe business transaction; define reservation behavior for online orders separately.
4. Isolate external service failure: authentication, payment, SendGrid, Gemini and DAV failure must not corrupt local inventory/order state; define retry, idempotency, timeout and operator-recovery behavior.
5. Apply data minimization and consent/access controls to profile, prescription and health data; separate aggregate AI input from identifiable records.
6. Validate accessibility, performance, availability, backup/recovery, security, and audit-retention targets as explicit NFRs before design sign-off; numerical SLOs are not specified by the supplied sources.

## 9. Open questions for requirements validation

1. Is customer online checkout/fulfillment in the committed product scope, including payment, delivery, order cancellation and refund rules, or are these use cases future scope?
2. Who may perform professional approval/override activities: is a distinct Pharmacist role required in the product RBAC, even though the five-actor request groups it under Owner/Admin?
3. Is Gemini approved and technically capable for DDI evaluation, or is it limited to forecasting while DDI uses a validated drug-interaction source?
4. What exact product records, prescription records and events must be synchronized to DAV, at what cadence, and with what retention/retry service level?
5. Which certificate/permit types and fire-safety evidence apply to target pharmacy legal forms and premises? Who validates applicability and expiry status?
6. What are refund eligibility periods, return-condition rules, cold-chain scope, quarantine/disposal paths and payment-provider reversal behavior?
7. For online Rx sales, what verification, pharmacist review, delivery and jurisdiction constraints apply? Until confirmed, online Rx fulfillment must not be assumed enabled.

## 10. Acceptance checklist for this requirements baseline

- [ ] All 32 consolidated project use cases remain traceable to their source identifiers.
- [ ] UC33 is explicitly identified as derived and is approved or removed after stakeholder/legal review.
- [ ] Every use case has an actor goal, trigger, preconditions, main flow, alternate/error paths, postconditions and relevant rules.
- [ ] Diagram actor associations and `include`/`extend` semantics agree with this document.
- [ ] Owner/Admin, Staff and Customer data boundaries are reviewed and approved.
- [ ] External interfaces, asynchronous failures, idempotency and data minimization are allocated to architecture/design requirements.
- [ ] Open questions affecting scope and legal/professional authorization are resolved before implementation commitment.

