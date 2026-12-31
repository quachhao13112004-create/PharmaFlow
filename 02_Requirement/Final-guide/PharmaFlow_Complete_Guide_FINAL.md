# PharmaFlow — Complete Project Guide (Final)

> Bản tổng hợp hoàn chỉnh gồm **3 phần trong cùng một file**:
>
> 1. **Detailed Implementation Prompts** — các prompt triển khai theo từng luồng đã yêu cầu trước đó, giữ mức chi tiết cao để có thể copy/paste cho coding agent.
> 2. **Use Case Specification** — bám đúng danh sách **UC01 → UC33** trong SRS, không tự thêm ID use case ngoài tài liệu.
> 3. **Business Explanation** — giải thích nghiệp vụ bằng từ ngữ dễ hiểu, liên kết các luồng với nhau.
>
> **Quy tắc đọc tài liệu:** Phần Use Case lấy SRS làm nguồn chính. Phần Prompt phản ánh flow/code hiện tại của project, vì vậy có thể chi tiết hơn SRS ở mức triển khai (ví dụ Delivery/Shipper và VNPAY Sandbox).

---

# PHẦN 1 — DETAILED IMPLEMENTATION PROMPTS

> Tài liệu này tổng hợp lại các prompt triển khai theo từng luồng của PharmaFlow.
>
> Lưu ý: các prompt gần đây như Delivery, Dashboard/Reports, Staff Account Management và VNPAY được giữ rất sát nội dung đã gửi trước đó. Một số prompt cũ hơn được dựng lại từ yêu cầu và flow đã chốt, nhưng vẫn giữ cùng kiến trúc, business rules, transaction rules và acceptance criteria đã dùng trong project.
>
> Các prompt được viết bằng tiếng Anh để có thể copy/paste trực tiếp cho Claude hoặc coding agent.

---

# 0. Shared project context

Use this context for every implementation task unless the task explicitly overrides it.

```text
Project: PharmaFlow

Current stack:
- Java 17
- Jakarta EE / jakarta.*
- JSP + JSTL
- Servlet/JSP/JDBC
- MySQL 8
- Tomcat 10
- NetBeans Ant Web project

Architecture:
JSP
→ Servlet Controller
→ DAO
→ DBContext/JDBC
→ MySQL

Do NOT introduce:
- Spring
- JPA
- Hibernate
- React
- ORM
- Repository layer
- DTO architecture
- unnecessary Service layer
- unrelated enterprise abstractions
- fake data
- hidden fallbacks
- schema changes unless explicitly required

General rules:
1. Read rule.md completely before coding.
2. Inspect the latest repository HEAD first.
3. Read db_vi_full.sql before relying on tables, columns, enums, FKs or status values.
4. Follow the current project architecture and naming style.
5. Every DAO extends DBContext.
6. Use PreparedStatement for SQL.
7. Multi-write business operations belong inside one DAO JDBC transaction.
8. Use SELECT ... FOR UPDATE when a write flow depends on current row state.
9. Backend validation is authoritative.
10. Never trust browser-supplied:
   - user/customer/staff identity
   - price
   - stock
   - batch
   - role
   - payment status
   - target status
11. Finite-state transitions must validate exact current status.
12. JSP uses JSTL/EL only, no scriptlets.
13. JSP pages stay under WEB-INF.
14. Use PRG after successful POST.
15. Visible UI text should be Vietnamese.
16. Use java.sql.Date / java.sql.Timestamp in entity fields.
17. Do not embed related entities inside entities.
18. Do not claim Clean & Build passed unless it actually ran.
19. Do not commit secrets outside the DBContext project exception.
20. Keep changes focused and do not regress completed modules.
```

Current role codes:

```text
CHU_QUAN_QUAN_TRI
NHAN_VIEN
NHAN_VIEN_GIAO_HANG
KHACH_HANG
```

Current product types:

```text
KHONG_KE_DON
KE_DON
HAN_CHE
```

Canonical allocatable inventory rule:

```text
b.status IN ('CO_SAN','SAP_HET_HAN')
AND b.expiry_date > CURDATE()
```

Saleable quantity on an allocatable batch:

```text
on_hand_quantity - reserved_quantity
```

---

# 1. Purchase Order Flow

```text
Implement the PURCHASE ORDER flow for the current PharmaFlow project.

==================================================
0. READ FIRST
==================================================

Before changing code:

1. Read rule.md completely.
2. Inspect the latest repository HEAD.
3. Read db_vi_full.sql.
4. Inspect current:
   - SupplierDAO / Supplier model
   - ProductDAO / Product model
   - Admin navigation/sidebar
   - existing admin JSP patterns
   - docs/feature-ownership.md

Do not create a new architecture.

==================================================
1. ROLE
==================================================

Purchase Order management is for:

CHU_QUAN_QUAN_TRI

Do not grant PO management to:
- NHAN_VIEN
- NHAN_VIEN_GIAO_HANG
- KHACH_HANG

Backend authorization must enforce this.

==================================================
2. GOAL
==================================================

Implement the owner/admin flow:

Purchase Order List
→ Create Purchase Order
→ Choose Supplier
→ Add Products
→ Enter Ordered Quantity
→ Save
→ View Detail
→ Later receive goods through Goods Receipt

Creating a PO is a purchasing plan.

It must NOT increase inventory.

==================================================
3. DATABASE
==================================================

Use the exact current schema from db_vi_full.sql.

Do not invent columns or statuses.

Use the current tables related to:
- purchase_orders
- purchase_order_items
- suppliers
- products

If PO status values are enums, use only those exact values.

Do not accept arbitrary target status from request input.

==================================================
4. FILES
==================================================

Create or complete:

src/java/controller/PurchaseOrderServlet.java

src/java/dao/PurchaseOrderDAO.java

src/java/model/PurchaseOrder.java

src/java/model/PurchaseOrderItem.java

Views under:

web/WEB-INF/views/admin/

Likely:
- purchase-order-list.jsp
- purchase-order-form.jsp
- purchase-order-detail.jsp

Use current shared admin JSP fragments.

==================================================
5. LIST PAGE
==================================================

Route should follow current project style, for example:

/purchase-orders

or the existing route already used in the repo.

Support:
- pagination
- optional supplier/status filter if supported by current UI scope
- newest first or another deterministic order

Do not load all rows into Java and paginate manually.

==================================================
6. CREATE FORM
==================================================

Form should allow:

- supplier
- multiple product lines
- ordered quantity per line

Use active suppliers/products only where the current catalog rules require it.

Do not let the browser define:
- supplier identity without DB validation
- product existence
- server-calculated values
- invalid quantities

Ordered quantity:
> 0

Avoid duplicate product rows in one PO unless current DB explicitly allows and the existing business rule expects it.

==================================================
7. CREATE TRANSACTION
==================================================

PO header + PO items must be created atomically.

Suggested sequence:

1. begin transaction
2. validate supplier exists
3. validate product IDs
4. validate quantities
5. insert purchase_orders
6. obtain generated PO id
7. insert purchase_order_items
8. commit

If any item insert fails:
rollback the PO header too.

Do not leave an empty/partial PO.

==================================================
8. INVENTORY
==================================================

Creating or editing a PO must NOT:

- create inventory_batches
- change on_hand_quantity
- change reserved_quantity
- write inventory_movements

Inventory changes belong to Goods Receipt.

==================================================
9. DETAIL PAGE
==================================================

Display:
- PO id/code
- supplier
- status
- created date
- item list
- product name
- SKU
- ordered quantity
- received quantity if current schema has it
- remaining quantity where useful

No N+1 query pattern.

==================================================
10. SECURITY
==================================================

Do not take owner/admin identity from request.

Do not accept arbitrary role/status.

Use PreparedStatement.

Do not expose SQL error details in UI.

==================================================
11. DOCUMENTATION
==================================================

Update docs/feature-ownership.md.

Document:
- route
- servlet
- DAO
- models
- views
- owner-only access
- PO does not change inventory
- Goods Receipt is the stock-in point

==================================================
12. ACCEPTANCE TESTS
==================================================

A. owner can create PO

B. unauthorized role is denied

C. invalid supplier is rejected

D. invalid product is rejected

E. zero/negative quantity is rejected

F. multi-item create is atomic

G. PO creation causes no inventory change

H. detail page shows correct ordered/received quantities

I. repeated submit should not accidentally create partial duplicate data if current form already has anti-double-submit support

J. Clean & Build must actually be run before claiming success
```

---

# 2. Goods Receipt / Stock Receiving

```text
Implement the GOODS RECEIPT / STOCK RECEIVING flow for PharmaFlow.

==================================================
0. READ FIRST
==================================================

Read:
- rule.md
- db_vi_full.sql
- PurchaseOrderDAO / PurchaseOrderServlet
- InventoryDAO
- InventoryBatch
- InventoryMovement
- Goods Receipt related schema
- docs/feature-ownership.md

Use exact DB columns/statuses.

==================================================
1. GOAL
==================================================

Receive real goods against an existing Purchase Order.

This is the point where physical inventory increases.

PO creation does not increase stock.
Goods Receipt confirmation does.

==================================================
2. ACCESS
==================================================

Use the exact role already intended by current requirements/code.

Do not widen authorization.

==================================================
3. FLOW
==================================================

Purchase Order Detail
→ Start/Enter Goods Receipt
→ Enter received quantities
→ Enter batch number
→ Enter expiry date
→ Confirm Receipt
→ Update PO received quantity
→ Create/Update Inventory Batch
→ Write NHAP_KHO movement

==================================================
4. VALIDATION
==================================================

For every receipt line validate:

- PO exists
- product belongs to the PO
- received quantity > 0
- received quantity does not exceed remaining ordered quantity
- batch number is valid according to schema
- expiry date is valid
- accepted expiry date must be later than receipt date/current receiving rule

Never trust browser values for:
- remaining PO quantity
- product relation
- batch status

Re-read from DB.

==================================================
5. TRANSACTION
==================================================

Confirm receipt must be ONE JDBC transaction.

Suggested sequence:

1. begin
2. lock Purchase Order
3. validate PO status
4. load/lock PO items being received
5. validate quantities
6. for each receipt line:
   - find existing matching batch or create new batch
   - update on_hand_quantity
   - keep reserved_quantity unchanged
   - determine batch status
   - insert goods_receipt_item
   - update PO item received_quantity
   - write NHAP_KHO movement
7. insert/update goods receipt header as required by schema
8. update PO status according to current received quantities
9. commit

Any failure:
rollback all.

==================================================
6. BATCH STATUS
==================================================

Use the project's current expiry logic.

Current shared rule:

expiry <= today:
HET_HAN

expiry within near-expiry warning range:
SAP_HET_HAN

otherwise:
CO_SAN

If current InventoryDAO.statusForExpiry exists, reuse it.

Do not silently clear BI_KHOA on an existing blocked batch.

If quantity becomes zero for any legitimate case:
follow existing HET_HANG logic.

==================================================
7. INVENTORY MOVEMENT
==================================================

Each affected batch receives:

movement_type = NHAP_KHO

on_hand_change = +acceptedQuantity

reserved_change = 0

on_hand_before / after:
must be correct

reserved_before / after:
same value

performed_by:
current logged-in user id if current schema/business flow uses it

reference_type / reference_id:
follow current project conventions for Goods Receipt

==================================================
8. DO NOT
==================================================

Do NOT:
- increase reserved_quantity
- write BAN_TAI_QUAY/BAN_ONLINE
- invent cost logic unrelated to current schema
- update inventory outside the receipt transaction
- allow receiving more than remaining PO quantity

==================================================
9. UI
==================================================

Use Vietnamese labels.

Show:
- PO information
- ordered quantity
- already received
- remaining
- quantity receiving now
- batch number
- expiry date

After successful POST:
PRG to receipt detail or PO detail.

==================================================
10. ACCEPTANCE TESTS
==================================================

Example:

PO Product A:
ordered = 100
already received = 40

Receive:
60

Expected:
received = 100
inventory on_hand increases 60
reserved unchanged
NHAP_KHO movement +60
PO reaches correct fully-received status

Reject:
61 remaining only 60
→ no writes

Invalid expiry:
→ no writes

Any failure halfway:
→ rollback everything
```

---

# 3. Inventory Visibility / Batch Management

```text
Implement or complete INVENTORY VISIBILITY / BATCH MANAGEMENT for PharmaFlow.

==================================================
1. GOAL
==================================================

Provide a clear view of:
- physical stock
- reserved stock
- saleable stock
- batch status
- expiry
- inventory history

Support controlled:
- block batch
- unblock batch

Do not allow direct quantity editing from the normal batch detail page.

==================================================
2. INVENTORY DEFINITIONS
==================================================

Physical stock:

SUM(on_hand_quantity)

Reserved:

SUM(reserved_quantity)

Saleable:

SUM(on_hand_quantity - reserved_quantity)

only when:

b.status IN ('CO_SAN','SAP_HET_HAN')
AND b.expiry_date > CURDATE()

Never count:
- BI_KHOA
- HET_HAN
- HET_HANG
- expired-by-date batches

as saleable.

==================================================
3. PAGES
==================================================

Implement/maintain:

Inventory List
→ one row per product with stock summary

Product Inventory Detail
→ list batches

Batch Detail
→ quantities/status/expiry/storage/history

Inventory History
→ movement records

==================================================
4. BLOCK BATCH
==================================================

Only authorized management roles.

Transaction:

1. lock batch
2. validate it exists
3. validate current state permits blocking
4. update status = BI_KHOA
5. quantities unchanged
6. write movement KHOA
7. commit

==================================================
5. UNBLOCK BATCH
==================================================

Do not simply set CO_SAN.

After unblocking calculate the correct status from:

- on_hand quantity
- expiry date

Rules:
- expired → HET_HAN
- on_hand <= 0 → HET_HANG where applicable
- near expiry → SAP_HET_HAN
- otherwise → CO_SAN

Movement:
MO_KHOA

No quantity change.

==================================================
6. EXPIRY
==================================================

expiry_date is authoritative.

Do not trust stale cached status alone.

A batch with status CO_SAN but expiry_date <= today is still not saleable.

==================================================
7. INVENTORY HISTORY
==================================================

Show:
- movement type
- product/batch
- before/after on_hand
- before/after reserved
- actor if present
- reference
- reason
- timestamp

Use links to referenced modules when current project already supports them.

==================================================
8. QUANTITY CHANGE RULE
==================================================

Inventory quantities may change only through proper business flows:

- Goods Receipt
- POS
- Online reservation
- Online reservation release
- Delivery stock-out
- Inventory Adjustment
- Stocktake

Do not create a generic "edit quantity" button.

==================================================
9. ACCEPTANCE TESTS
==================================================

Blocked batch:
→ not saleable

Expired batch:
→ not saleable

Near-expiry valid batch:
→ saleable

Block/unblock:
→ no quantity change
→ movement written

Summary totals:
physical/reserved/saleable are correct
```

---

# 4. Inventory Adjustment

```text
Implement INVENTORY ADJUSTMENT for PharmaFlow.

==================================================
1. PURPOSE
==================================================

Allow authorized management users to correct one batch quantity for real-world reasons such as:

- damaged goods
- loss
- found extra stock
- manual correction

Every correction must leave an audit movement.

==================================================
2. FLOW
==================================================

Inventory / Batch Detail
→ New Adjustment
→ Show current quantities
→ Enter adjustment delta
→ Enter reason
→ Confirm
→ Update batch
→ Write movement

==================================================
3. TRANSACTION
==================================================

1. begin
2. lock batch FOR UPDATE
3. read authoritative on_hand / reserved / status / expiry
4. validate delta
5. newOnHand = currentOnHand + delta
6. reject if newOnHand < 0
7. reject if newOnHand < reserved_quantity
8. update on_hand only
9. reserved unchanged
10. refresh status
11. insert movement DIEU_CHINH
12. commit

==================================================
4. STATUS REFRESH
==================================================

Preserve BI_KHOA.

Otherwise:
- expired date wins
- if zero quantity → HET_HANG when current business rule uses it
- else use InventoryDAO.statusForExpiry

==================================================
5. MOVEMENT
==================================================

movement_type:
DIEU_CHINH

on_hand_change:
delta

reserved_change:
0

before/after values:
must match exact batch values

reference:
follow current adjustment table/reference convention

reason:
required or validated according to current UI/business rule

==================================================
6. SECURITY
==================================================

Never trust current quantities submitted by browser.

Only batch id + requested delta/reason should come from request.

The DAO re-reads everything.

==================================================
7. ACCEPTANCE
==================================================

20 on_hand / 5 reserved / delta -3
→ 17 / 5

delta -16
→ would become 4 while 5 reserved
→ reject

Any error:
→ no partial write
```

---

# 5. Stocktake / Reconciliation

```text
Implement STOCKTAKE / INVENTORY RECONCILIATION for PharmaFlow.

==================================================
1. PURPOSE
==================================================

Allow the owner/admin to compare physical counted stock with the system quantity and reconcile differences.

Draft stocktake data does NOT change inventory.

Only completing the stocktake changes inventory.

==================================================
2. FLOW
==================================================

Stocktake List
→ Create Stocktake
→ Show system quantities
→ Enter counted quantities
→ Review differences
→ Complete Stocktake
→ Update affected batches
→ Write audit movements

==================================================
3. COMPLETION TRANSACTION
==================================================

1. begin
2. lock stocktake
3. ensure not already completed
4. load stocktake items
5. collect target batch ids
6. sort batch ids
7. lock batches in deterministic order
8. for each item:
   difference = countedQuantity - currentOnHand
9. reject if countedQuantity < 0
10. reject if countedQuantity < current reserved quantity
11. update batch on_hand = countedQuantity
12. reserved unchanged
13. refresh batch status
14. insert DIEU_CHINH_KIEM_KE movement for non-zero difference
15. mark stocktake completed
16. commit

Repeated complete:
must not apply twice.

==================================================
4. MOVEMENT
==================================================

movement_type:
DIEU_CHINH_KIEM_KE

on_hand_change:
difference

reserved_change:
0

reference:
stocktake id

reason:
for example "Đối soát kiểm kê #N"

==================================================
5. ACCEPTANCE
==================================================

System:
20 on_hand
2 reserved

Count:
15

Expected:
on_hand 15
reserved 2
movement -5

Count:
1

Expected:
reject because reserved = 2
no inventory write
```

---

# 6. Inventory Alerts

```text
Implement INVENTORY ALERTS for PharmaFlow.

==================================================
1. ALERT TYPES
==================================================

Internal keys:

OUT_OF_STOCK
LOW_STOCK
NEAR_EXPIRY
EXPIRED

Visible Vietnamese labels:

Hết hàng
Tồn kho thấp
Sắp hết hạn
Hết hạn

==================================================
2. RULES
==================================================

Expiry date is authoritative.

EXPIRED:
on_hand_quantity > 0
AND expiry_date <= CURDATE()

NEAR_EXPIRY:
on_hand_quantity > 0
AND expiry_date > CURDATE()
AND expiry_date <= CURDATE() + configured warning days

LOW_STOCK:
use current configured minimum stock rule

OUT_OF_STOCK:
use the current project's saleable-stock interpretation

Do not count blocked or expired stock as saleable.

==================================================
3. IMPLEMENTATION
==================================================

Prefer dynamic query calculation.

Do not generate fake persistent alert rows unless the existing schema explicitly requires it.

If alert settings table exists:
reuse it.

Provide:
- alert list
- alert summary counts
- settings page if current scope/schema supports it

==================================================
4. REUSE
==================================================

Dashboard/report must reuse InventoryAlertDAO logic.

Do not duplicate slightly different alert rules elsewhere.

==================================================
5. READ-ONLY
==================================================

Viewing alerts must not:
- change stock
- refresh statuses
- create movements
- create fake alert records

==================================================
6. ACCEPTANCE
==================================================

Expired physical batch:
→ EXPIRED

Valid near-expiry:
→ NEAR_EXPIRY

Blocked batch:
→ not counted as saleable

Dashboard alert counts:
→ match alert page
```

---

# 7. Point of Sale (POS)

```text
Implement POINT OF SALE for PharmaFlow.

==================================================
1. ROLE
==================================================

NHAN_VIEN only.

Do not allow owner/customer/shipper into POS write actions unless current requirements explicitly say otherwise.

==================================================
2. PRODUCT RULES
==================================================

KHONG_KE_DON:
sell normally

KE_DON:
requires:
- prescriber
- healthcare facility
- prescriptionChecked confirmation

HAN_CHE:
blocked in current scope

==================================================
3. CART
==================================================

Session-based POS cart is acceptable.

Do not create a DB cart unless current project already has one.

Validate product status/type when adding, but revalidate again at checkout.

==================================================
4. FEFO
==================================================

Use valid allocatable batches in:

expiry_date ASC
batch_id ASC

Do not consume:
- blocked
- expired
- HET_HANG
- reserved-for-online quantity

Available stock:
on_hand - reserved

==================================================
5. CHECKOUT TRANSACTION
==================================================

1. resolve logged-in NHAN_VIEN users.user_id
2. resolve staff_profiles.staff_id
3. lock products in deterministic order
4. re-read status/type/price/selling unit
5. validate Rx rules
6. lock FEFO batches
7. allocate exact quantities
8. if Rx cart:
   insert prescription
   validated_by = users.user_id
   validated_at = CURRENT_TIMESTAMP
9. insert sale_transactions
10. insert sale_items
11. insert sale_item_batch_allocations
12. reduce on_hand_quantity only
13. reserved_quantity unchanged
14. insert BAN_TAI_QUAY movements
15. refresh batch status
16. mark transaction HOAN_TAT
17. commit

Any failure:
rollback all.

==================================================
6. MOVEMENT
==================================================

BAN_TAI_QUAY

on_hand_change = -allocatedQty

reserved_change = 0

performed_by:
current users.user_id

reference:
sale transaction

==================================================
7. HISTORY
==================================================

Provide POS history/detail.

Show prescription audit when applicable.

==================================================
8. ACCEPTANCE
==================================================

Batch A expiry earlier, available 5
Batch B available 10
Sell 8

Expected:
A 5
B 3

If online reservation reduces saleable quantity:
POS must not consume that reserved amount.

HAN_CHE:
blocked

KE_DON without prescription data:
blocked
```

---

# 8. Customer Online Ordering

```text
Implement CUSTOMER ONLINE ORDERING for PharmaFlow.

==================================================
1. ROLE
==================================================

KHACH_HANG only.

Customer identity always comes from session user → customer_profiles.

Never accept customer_id from request.

==================================================
2. CART
==================================================

Support:
- add
- update quantity
- remove
- clear
- view cart

Allowed product:
- status = HOAT_DONG
- product_type = KHONG_KE_DON
- online_sale_allowed = true

Blocked:
- KE_DON
- HAN_CHE
- inactive product

Quantity must not exceed current saleable stock.

==================================================
3. CHECKOUT
==================================================

Show:
- cart items
- authoritative displayed total
- customer name
- phone
- province/city
- district
- ward
- detailed address

Use single-use checkout token to prevent accidental duplicate order POST.

==================================================
4. PLACE ORDER TRANSACTION
==================================================

1. begin
2. resolve/lock active cart
3. load cart lines
4. reject empty cart
5. collect product ids
6. sort ids
7. lock products
8. revalidate:
   HOAT_DONG
   KHONG_KE_DON
   online_sale_allowed
9. calculate total from DB selling_price
10. for each product:
    lock allocatable batches FEFO
11. verify enough saleable stock
12. insert online_orders
13. insert online_order_items using current DB price/selling unit
14. insert inventory_reservations DANG_GIU
15. increase batch reserved_quantity
16. on_hand unchanged
17. write GIU_HANG_ONLINE movement
18. cart → DA_CHUYEN_THANH_DON
19. commit

==================================================
5. RESERVATION MOVEMENT
==================================================

GIU_HANG_ONLINE

on_hand_change = 0

reserved_change = +qty

reference_type = DON_HANG_ONLINE

reference_id = order id

==================================================
6. CUSTOMER HISTORY / DETAIL
==================================================

Customer may only view own orders.

Use customer-scoped DAO lookup to prevent IDOR.

==================================================
7. CANCELLATION
==================================================

Only:
own order
AND order_status = CHO_XU_LY

Cancellation transaction:

1. lock order
2. verify owner + CHO_XU_LY
3. lock DANG_GIU reservations
4. collect/sort batch ids
5. lock batches
6. subtract only this order's reserved qty
7. on_hand unchanged
8. reservation → DA_GIAI_PHONG
9. released_at = CURRENT_TIMESTAMP
10. movement GIAI_PHONG_GIU_HANG
11. order → DA_HUY
12. commit

==================================================
8. ACCEPTANCE
==================================================

Before:
on_hand 20
reserved 0

Order qty 5:
on_hand 20
reserved 5
saleable 15

Cancel:
on_hand 20
reserved 0
reservation DA_GIAI_PHONG
```

---

# 9. Online Order Fulfillment

```text
Implement ONLINE ORDER FULFILLMENT for PharmaFlow.

==================================================
1. ROLE
==================================================

NHAN_VIEN only.

Route:
/fulfillment

==================================================
2. STATE MACHINE
==================================================

CHO_XU_LY
→ DA_XAC_NHAN
→ DANG_CHUAN_BI
→ SAN_SANG

Reject:
CHO_XU_LY
→ TU_CHOI

Do not implement:
DANG_GIAO
HOAN_TAT
BAN_ONLINE
DA_HOAN_TAT

Those belong to Delivery.

==================================================
3. LIST / DETAIL
==================================================

List:
- pagination
- status filter
- search id/name/phone
- all relevant statuses visible

Detail:
- customer
- delivery address
- payment info
- items
- reserved batch picking info:
  batch number
  expiry
  storage location
  quantity

Use existing reservations.
Do NOT re-run FEFO.

==================================================
4. CONFIRM / PREPARE / READY
==================================================

Every transition:

1. begin
2. lock order FOR UPDATE
3. verify exact expected current status
4. verify reservation integrity:
   for every online_order_item,
   SUM(DANG_GIU reserved_quantity) == ordered quantity
5. update order status
6. commit

No inventory mutation.

No reservation mutation.

==================================================
5. REJECT
==================================================

Only CHO_XU_LY.

One transaction:

1. lock order
2. require CHO_XU_LY
3. lock DANG_GIU reservations
4. collect unique batch ids
5. sort batch ids
6. lock batches
7. for each reservation:
   batch.reserved -= reservation qty
   batch.on_hand unchanged
   reservation → DA_GIAI_PHONG
   released_at set
   movement GIAI_PHONG_GIU_HANG
8. order → TU_CHOI
9. commit

Movement:
performed_by = staff users.user_id
reference_type = DON_HANG_ONLINE

==================================================
6. PRG
==================================================

POST:
confirm
prepare
ready
reject

Redirect after success.

Do not accept arbitrary target status.

==================================================
7. ACCEPTANCE
==================================================

Order placed:
on_hand 20
reserved 5

Confirm:
20 / 5

Prepare:
20 / 5

Ready:
20 / 5

Reservation remains DANG_GIU.

Reject from CHO_XU_LY:
on_hand 20
reserved 0
reservation DA_GIAI_PHONG
```

---

# 10. Delivery / Shipper

```text
Implement DELIVERY / SHIPPER FLOW for PharmaFlow.

==================================================
0. IMPORTANT DATABASE LIMITATION
==================================================

Current DB has:

NHAN_VIEN_GIAO_HANG role

but NO:
- shipment table
- delivery table
- delivery_assignment table
- shipper_id in online_orders

Therefore use a SHARED DELIVERY QUEUE.

Do not invent assignment persistence.

==================================================
1. ROLE
==================================================

NHAN_VIEN_GIAO_HANG only.

Landing should be:
/delivery

==================================================
2. ROUTE
==================================================

GET:
/delivery
/delivery?action=detail&id=...

POST:
/delivery?action=start
/delivery?action=complete

Use PRG.

==================================================
3. QUEUE
==================================================

Show only delivery-relevant states:

SAN_SANG
DANG_GIAO
HOAN_TAT

Optional:
search id/name/phone
status filter
pagination

Suggested ordering:
DANG_GIAO first
SAN_SANG next
HOAN_TAT last

==================================================
4. START DELIVERY
==================================================

Stock-out point is:

SAN_SANG → DANG_GIAO

Transaction:

1. begin
2. lock order FOR UPDATE
3. require SAN_SANG
4. lock DANG_GIU reservations
5. verify per-item reservation sum = ordered qty
6. collect unique batch ids
7. sort ASC
8. lock batches ASC FOR UPDATE
9. validate each batch:
   exists
   reserved >= reservation qty
   on_hand >= reservation qty
   expiry_date > CURDATE()
   not HET_HAN
   not BI_KHOA
10. for every reservation:
    on_hand -= reservation qty
    reserved -= reservation qty
11. reservation → DA_HOAN_TAT
12. write BAN_ONLINE movement
13. refresh batch status
14. order → DANG_GIAO
15. commit

Do not re-run FEFO.
Use the reservation that already exists.

==================================================
5. MOVEMENT
==================================================

BAN_ONLINE

on_hand_change = -qty

reserved_change = -qty

performed_by = shipper users.user_id

reference_type = DON_HANG_ONLINE

reference_id = order id

Reason example:
"Xuất kho giao đơn trực tuyến #123"

==================================================
6. CROSS-ORDER RESERVATION
==================================================

Never set reserved to 0 blindly.

Example:

batch:
on_hand = 20
reserved = 8

current order owns 5

after start:
on_hand = 15
reserved = 3

Other order's 3 reserved units remain protected.

==================================================
7. COMPLETE DELIVERY
==================================================

DANG_GIAO → HOAN_TAT

Transaction:
1. lock order
2. require DANG_GIAO
3. verify completed reservation quantities match order items
4. update HOAN_TAT
5. commit

Do NOT:
- reduce stock again
- write second BAN_ONLINE
- change reservation again

==================================================
8. EXCLUSIONS
==================================================

Do not implement:
- failed delivery
- refusal
- return
- refund
- redelivery

Current schema has no proper states/tables for those.

==================================================
9. INTEGRATION
==================================================

AuthenController:
NHAN_VIEN_GIAO_HANG → /delivery

ProfileServlet:
same landing

admin-nav/sidebar:
show shipper identity/navigation correctly

Staff fulfillment:
must not dispatch

Customer:
existing order history/detail should naturally display DANG_GIAO / HOAN_TAT

==================================================
10. ACCEPTANCE
==================================================

A.
SAN_SANG
batch 20 on_hand / 5 reserved
reservation 5

start:
order DANG_GIAO
batch 15 / 0
reservation DA_HOAN_TAT
BAN_ONLINE -5/-5

B.
multi-batch 2+3:
both consumed
2 movements
all reservations complete

C.
shared reservation 8 total, current order 5:
20/8 → 15/3

D.
complete:
DANG_GIAO → HOAN_TAT
no inventory write
```

---

# 11. Admin Dashboard + Reports

```text
Implement ADMIN DASHBOARD + SALES / INVENTORY REPORTING.

==================================================
1. ROLE
==================================================

CHU_QUAN_QUAN_TRI only.

==================================================
2. ROUTES
==================================================

Existing:
/admin

Create:
/reports

GET only for reports.

==================================================
3. MODULE IS READ-ONLY
==================================================

No:
INSERT
UPDATE
DELETE
inventory status refresh
movement creation

Dashboard/report only reads.

==================================================
4. REPORT DATE RANGE
==================================================

from=yyyy-MM-dd
to=yyyy-MM-dd

Default:
first day current month → today

Use half-open timestamp filtering:

timestamp >= from 00:00:00
AND timestamp < to + 1 day

PreparedStatement only.

==================================================
5. POS REVENUE
==================================================

Source:
sale_transactions

Only:
status = HOAN_TAT

Time:
sale_datetime

Revenue:
SUM(total_amount)

Transaction count:
COUNT(*)

Units:
SUM(sale_items.quantity)
for completed parent sales in range

==================================================
6. ONLINE REVENUE
==================================================

Source:
online_orders

Only:
order_status = HOAN_TAT

Current schema has no completed_at.

Use:
updated_at

as completion timestamp because HOAN_TAT is terminal in current flow.

Revenue:
SUM(total_amount)

Units:
SUM(online_order_items.quantity)

Do not use order creation date for completion-based revenue.

==================================================
7. NO DOUBLE COUNTING
==================================================

Total revenue:

completed POS
+
completed online

Do NOT sum:
BAN_TAI_QUAY
BAN_ONLINE

Inventory movements are audit records, not financial records.

==================================================
8. DAILY REVENUE
==================================================

Columns:

Ngày
Doanh thu POS
Doanh thu online
Tổng doanh thu
Số giao dịch POS
Số đơn online hoàn tất

Use aggregate SQL or two aggregate queries merged in Java.

No one-query-per-day pattern.

==================================================
9. TOP PRODUCTS
==================================================

Top 10 for selected range.

Combine:
sale_items
online_order_items

Only completed parents.

Metrics:
product
SKU
POS qty
online qty
total qty
revenue

Historical revenue uses:
sale_items.subtotal
online_order_items.subtotal

Do NOT use current selling_price.

==================================================
10. ORDER STATUS SUMMARY
==================================================

Current all-time counts by:

CHO_XU_LY
DA_XAC_NHAN
DANG_CHUAN_BI
SAN_SANG
DANG_GIAO
HOAN_TAT
DA_HUY
TU_CHOI

Use one GROUP BY query.

==================================================
11. INVENTORY SUMMARY
==================================================

Current snapshot:

physical on hand
reserved
saleable
batch count
blocked batch count
expired physical batch count
near-expiry physical batch count

Saleable uses InventoryDAO.ALLOCATABLE.

Do not simply SUM(on_hand-reserved) across all batches.

==================================================
12. ALERT SUMMARY
==================================================

Reuse InventoryAlertDAO:

OUT_OF_STOCK
LOW_STOCK
NEAR_EXPIRY
EXPIRED

Do not duplicate alert business rules.

==================================================
13. DASHBOARD
==================================================

Upgrade /admin with live cards:

- Doanh thu hôm nay
- Doanh thu tháng này
- Đơn online đang xử lý
- Tồn kho có thể bán
- Hết hàng / tồn thấp
- Sắp/hết hạn

Also:
- top 5 products current month
- current online workflow counts
- alert summary

Keep detailed tables in /reports.

==================================================
14. FILES
==================================================

Create:
ReportServlet
ReportDAO
reports.jsp

ReportDAO may use small nested projection classes:
SalesSummary
DailySalesRow
TopProductRow
OrderStatusSummary
InventorySummary

Do not create fake DB entity classes for report rows.

==================================================
15. ZERO DATA
==================================================

Use COALESCE.

Return:
BigDecimal.ZERO
0
empty lists

JSP:
"Chưa có dữ liệu trong khoảng thời gian này."

==================================================
16. ACCEPTANCE
==================================================

POS completed 100k
Online completed 150k
Pending 200k
Cancelled 300k

Report:
250k

Historical price change:
report remains based on stored item subtotal.

Inventory:
CO_SAN 20 reserved5 → saleable15
BI_KHOA 10 → 0 contribution
expired 8 → 0 contribution
```

---

# 12. Staff Account Management

```text
Implement STAFF ACCOUNT MANAGEMENT.

==================================================
1. ROLE
==================================================

CHU_QUAN_QUAN_TRI only.

Managed roles:

NHAN_VIEN
NHAN_VIEN_GIAO_HANG

Never manage:
CHU_QUAN_QUAN_TRI
KHACH_HANG

==================================================
2. ROUTE
==================================================

/admin/staff-accounts

Create dedicated:
StaffAccountServlet

==================================================
3. FEATURES
==================================================

- list
- search
- role filter
- status filter
- pagination
- create employee
- edit employee information
- activate
- deactivate
- admin reset password

No delete.

==================================================
4. DATABASE
==================================================

Use:

users
staff_profiles
roles

Every internal employee created by this module gets a staff_profiles row.

This applies to:
NHAN_VIEN
NHAN_VIEN_GIAO_HANG

Do not create shipper_profiles.

==================================================
5. STAFF PROFILE MODEL
==================================================

Create StaffProfile matching DB:

Long staffId
Long userId
String employeeCode
Timestamp createdAt
Timestamp updatedAt

No embedded User.

==================================================
6. STAFF ACCOUNT DAO
==================================================

Create StaffAccountDAO extends DBContext.

Own:
- list/count
- findManagedById
- uniqueness checks
- create tx
- update tx
- activate/deactivate
- reset password

==================================================
7. CREATE
==================================================

Fields:

fullName
email
username
phone
employeeCode
roleName
password
confirmPassword

New employee:
status = HOAT_DONG

Do NOT use customer email verification.

Do NOT create XAC_THUC_EMAIL token.

Do NOT call EmailSender for employee provisioning.

==================================================
8. ROLE
==================================================

Allowlist exactly:

NHAN_VIEN
NHAN_VIEN_GIAO_HANG

Resolve role_id internally.

Role is immutable after creation.

Edit page displays role as text.

==================================================
9. CREATE TRANSACTION
==================================================

1. begin
2. resolve allowlisted role
3. re-check unique:
   email
   username
   employee_code when present
4. insert users
5. get user id
6. insert staff_profiles
7. commit

If staff profile insert fails:
rollback users row.

==================================================
10. EDIT
==================================================

Editable:

fullName
email
username
phone
employeeCode

Not editable in general form:
role
status
password

Use dedicated actions for status and password.

==================================================
11. TARGET BOUNDARY
==================================================

Every update/deactivate/activate/reset must verify target role is one of:

NHAN_VIEN
NHAN_VIEN_GIAO_HANG

Crafted customer/admin userId:
must not be modified.

==================================================
12. ACTIVATE / DEACTIVATE
==================================================

HOAT_DONG
↔
NGUNG_HOAT_DONG

No delete.

Historical rows remain.

==================================================
13. PASSWORD RESET
==================================================

Admin sets:
newPassword
confirmPassword

Hash with:
PasswordUtil.hash(...)

No old password.
No OTP.
No email.
No status change.

==================================================
14. CRITICAL AUTH FIX
==================================================

Current inactive account handling must distinguish:

KHACH_HANG:
NGUNG_HOAT_DONG may mean pending email verification

Internal account:
NGUNG_HOAT_DONG means disabled

For disabled employee/shipper/admin:
deny login with safe message

Do NOT:
- redirect to verify-email
- create pendingVerifyUserId
- issue XAC_THUC_EMAIL

==================================================
15. VERIFY EMAIL HARDENING
==================================================

handleVerifyEmail and resend email verification must only activate:

KHACH_HANG

If pending target is internal role:
do not activate
clear inappropriate verify session state
redirect safely

Forgot password remains separate and should not activate status.

==================================================
16. POS / DELIVERY INTEGRITY
==================================================

New NHAN_VIEN:
must have staff_profiles so POS can resolve staff_id.

New NHAN_VIEN_GIAO_HANG:
login remains /delivery.

Delivery movements still use users.user_id as performed_by.

==================================================
17. LIST
==================================================

Search:
full_name
email
username
employee_code

Filter:
role
status

Pagination:
suggested 15

Base query must only include managed employee roles.

==================================================
18. ACCEPTANCE
==================================================

Create NHAN_VIEN:
users HOAT_DONG
staff_profiles exists
password hashed
no email verification

Create shipper:
staff_profiles exists
login /delivery

Deactivate employee:
login denied
no verify-email

Activate:
login works

Reset password:
old fails
new works
status unchanged

Crafted admin/customer target:
rejected

No DELETE
```

---

# 13. VNPAY Sandbox Online Payment

```text
Implement VNPAY SANDBOX ONLINE PAYMENT into the CURRENT PharmaFlow project.

==================================================
0. SCOPE
==================================================

LOCAL / SCHOOL-DEMO integration.

Required:

COD
+
VNPAY Sandbox redirect
+
VNPAY Return URL back to localhost

Do NOT implement in this phase:

- production IPN
- refund
- VNPAY Query API
- payment retry
- public deployment
- ngrok
- new payment tables

==================================================
1. READ CURRENT CODE FIRST
==================================================

Inspect latest:

- OnlineOrderServlet
- OnlineOrderDAO
- OnlineOrder
- checkout.jsp
- order-detail.jsp
- order-list.jsp
- OnlineFulfillmentServlet
- OnlineFulfillmentDAO
- staff online order JSPs
- DeliveryDAO
- db_vi_full.sql
- docs/feature-ownership.md
- latest cart changes

Do not overwrite recent cart fixes.

==================================================
2. CURRENT DB SUPPORT
==================================================

online_orders.payment_method:

THANH_TOAN_KHI_NHAN_HANG
THANH_TOAN_TRUC_TUYEN

online_orders.payment_status:

CHO_THANH_TOAN
DA_THANH_TOAN
THAT_BAI
KHONG_YEU_CAU

online_payments:

payment_id
online_order_id
provider
transaction_reference
amount
payment_status
paid_at
created_at

online_payments status:

CHO_XU_LY
THANH_CONG
THAT_BAI

Do NOT change schema.

==================================================
3. COD
==================================================

COD remains:

payment_method = THANH_TOAN_KHI_NHAN_HANG
payment_status = KHONG_YEU_CAU

No online_payments row.

Existing COD order/reservation flow unchanged.

==================================================
4. CHECKOUT
==================================================

Add two choices:

- Thanh toán khi nhận hàng (COD)
- Thanh toán trực tuyến qua VNPAY

Backend allowlists exactly those values.

Do not collect:
card number
OTP
bank password
CVV

inside PharmaFlow.

VNPAY Sandbox collects those.

==================================================
5. VNPAY ORDER CREATION
==================================================

When VNPAY selected:

online_orders.payment_method
= THANH_TOAN_TRUC_TUYEN

online_orders.payment_status
= CHO_THANH_TOAN

order_status remains:
CHO_XU_LY

Create normal FEFO reservations exactly as existing ordering flow.

Inside SAME order placement transaction also insert:

online_payments:

online_order_id = new order
provider = VNPAY
transaction_reference = NULL
amount = authoritative DB total
payment_status = CHO_XU_LY
paid_at = NULL

If payment insert fails:
rollback whole order transaction.

==================================================
6. MODEL / DAO / UTIL
==================================================

Create:

OnlinePayment model

VnpayPaymentDAO

VnpayPaymentServlet

VnpayConfig

VnpayUtil

Do not create unnecessary framework layers.

==================================================
7. CREDENTIALS
==================================================

Do NOT hard-code:

TmnCode
HashSecret

Read from environment/JVM properties.

Suggested:

VNPAY_TMN_CODE

VNPAY_HASH_SECRET

Never commit real values.

Never log HashSecret.

==================================================
8. SANDBOX CONSTANTS
==================================================

Payment URL:

https://sandbox.vnpayment.vn/paymentv2/vpcpay.html

Version:
2.1.0

Command:
pay

Currency:
VND

Locale:
vn

OrderType:
other

Do not force bank code.

==================================================
9. PAYMENT URL
==================================================

Include:

vnp_Version
vnp_Command
vnp_TmnCode
vnp_Amount
vnp_CurrCode
vnp_TxnRef
vnp_OrderInfo
vnp_OrderType
vnp_Locale
vnp_ReturnUrl
vnp_IpAddr
vnp_CreateDate
vnp_ExpireDate

vnp_Amount:
DB total × 100

Use BigDecimal safely.

vnp_TxnRef:
PF<onlineOrderId>

Example:
PF15

vnp_OrderInfo:
Thanh toan don hang PharmaFlow PF15

Time zone:
Asia/Ho_Chi_Minh

Date format:
yyyyMMddHHmmss

Expire:
+15 minutes

==================================================
10. RETURN URL
==================================================

Endpoint:

/payment/vnpay/return

Build absolute local URL dynamically from request:

scheme
serverName
serverPort
contextPath

Example runtime:

http://localhost:8080/Pharma_Flow/payment/vnpay/return

Do not hard-code context path.

==================================================
11. CHECKSUM
==================================================

Use HMAC SHA-512.

Before any DB write:

verify vnp_SecureHash.

Exclude:
vnp_SecureHash
vnp_SecureHashType if present

Sort and encode exactly according to VNPAY signing convention.

Invalid signature:
NO DB write.

==================================================
12. RETURN VALIDATION
==================================================

After valid signature validate:

- vnp_TxnRef
- vnp_Amount
- vnp_TmnCode if returned
- vnp_ResponseCode
- vnp_TransactionStatus
- vnp_TransactionNo

Parse PF<orderId>.

Never trust an unsigned orderId parameter.

==================================================
13. SUCCESS
==================================================

Successful only when:

checksum valid
AND ResponseCode = 00
AND TransactionStatus = 00
AND TxnRef resolves correctly
AND returned amount == DB total ×100
AND payment_method = THANH_TOAN_TRUC_TUYEN
AND payment provider = VNPAY

Success transaction:

1. lock order FOR UPDATE
2. verify payment method / amount
3. lock online_payments row FOR UPDATE
4. verify provider / amount / pending state
5. if already success:
   return idempotent success
6. update payment:
   THANH_CONG
   transaction_reference = vnp_TransactionNo
   paid_at = CURRENT_TIMESTAMP
7. update order.payment_status:
   DA_THANH_TOAN
8. keep order_status:
   CHO_XU_LY
9. DO NOT modify inventory/reservations
10. commit

==================================================
14. FAILURE
==================================================

For valid signed unsuccessful return:

ResponseCode != 00
or
TransactionStatus != 00

Treat payment attempt as terminal for this demo.

Transaction:

1. lock order
2. lock payment
3. require pending state
4. lock DANG_GIU reservations
5. sort/lock batches
6. release reservations:
   reserved decreases
   on_hand unchanged
   reservation → DA_GIAI_PHONG
   released_at set
   movement GIAI_PHONG_GIU_HANG
7. payment → THAT_BAI
8. order.payment_status → THAT_BAI
9. order.order_status → DA_HUY
10. commit

==================================================
15. AMOUNT MISMATCH
==================================================

Valid signature but wrong amount:

DO NOT:
- mark success
- mark failure
- cancel order
- release inventory

Return AMOUNT_MISMATCH.

This is an integrity/configuration error.

==================================================
16. IDEMPOTENCY
==================================================

Return URL may be refreshed.

Repeated successful return:
no duplicate writes

Repeated failed return:
no second release

Opposite terminal state:
do not resurrect/reverse.

==================================================
17. FULFILLMENT GATE
==================================================

COD:
existing confirm behavior unchanged.

VNPAY:
CHO_XU_LY → DA_XAC_NHAN only if:

payment_status = DA_THANH_TOAN

Unpaid VNPAY:
staff confirm must fail.

Enforce in DAO under row lock.

Do not rely on JSP only.

==================================================
18. PAID ORDER CANCELLATION
==================================================

Refund is not implemented.

Therefore customer must NOT cancel paid VNPAY order.

Update both:
- UI button visibility
- backend cancellation validation

Paid VNPAY reservation remains held.

==================================================
19. STAFF REJECT
==================================================

No refund.

Therefore current staff reject:

CHO_XU_LY → TU_CHOI

must not be allowed for VNPAY orders.

COD reject remains unchanged.

For VNPAY:
- pending: staff does nothing
- failed: system already DA_HUY
- paid: confirm allowed, reject not allowed

==================================================
20. INVENTORY RULE
==================================================

Payment success does NOT reduce stock.

Lifecycle:

Before:
on_hand 20
reserved 0

Place VNPAY order qty 5:
on_hand 20
reserved 5

Payment success:
on_hand 20
reserved 5

Fulfillment:
on_hand 20
reserved 5

Start delivery:
on_hand 15
reserved 0
BAN_ONLINE

==================================================
21. LOCAL DEMO LIMITATION
==================================================

This phase relies on browser Return URL.

If customer closes the browser before returning:
the order may remain CHO_THANH_TOAN with reservation held.

Do not add scheduler/IPN in this task.

Document:

Production should use VNPAY IPN/reconciliation.

==================================================
22. ACCEPTANCE
==================================================

A. COD unchanged

B. VNPAY checkout creates:
CHO_THANH_TOAN order
CHO_XU_LY payment row
reservation held

C. vnp_Amount uses total ×100

D. invalid signature:
zero DB write

E. success:
payment THANH_CONG
order DA_THANH_TOAN
inventory unchanged

F. failure:
payment THAT_BAI
order DA_HUY
reservation released
on_hand unchanged

G. refresh success URL:
no duplicate mutation

H. unpaid VNPAY cannot be confirmed

I. paid VNPAY cannot be customer-cancelled

J. paid VNPAY cannot be staff-rejected

K. Delivery flow unchanged

L. no real credentials committed
```

---

# PHẦN 2 — USE CASE SPECIFICATION

> Nguồn dùng cho phần này là mục **4.2 Use Cases (UC)** trong SRS.  
> ID và tên Use Case được giữ đúng theo danh sách **UC01 → UC33** của tài liệu.
>
> Lưu ý: SRS có một điểm chưa đồng nhất: phần phạm vi đầu tài liệu nói AI Forecasting nằm ngoài baseline hiện tại, nhưng bảng Use Case vẫn có **UC33 — View AI Sales Forecast**. Vì mục này có trong bảng UC nên tài liệu tổng hợp vẫn giữ UC33, đồng thời không tự bổ sung chi tiết mà SRS chưa xác định.

---

## 1. Danh sách Use Case chính thức trong SRS

| ID | Use Case | Feature | Use Case Description |
|---|---|---|---|
| UC01 | Register Account | Authentication | Customer creates an account for online shopping. |
| UC02 | Login | Authentication | Customer, Staff or Owner/Admin authenticates to access role-appropriate functions. |
| UC03 | Manage Profile | Customer Account | Customer views and updates personal, contact and delivery information. |
| UC04 | Browse Products | Online Sales | Customer searches, filters and browses products available through the online channel. |
| UC05 | View Product Details | Online Sales | Customer views product details, price, availability and relevant product information. |
| UC06 | Manage Shopping Cart | Online Sales | Customer adds, updates or removes products from the shopping cart before checkout. |
| UC07 | Place Online Order | Online Sales | Customer confirms order, delivery and payment information; the system validates the order and creates the online order. |
| UC08 | View Orders | Online Sales | Customer views their online order list and order details. |
| UC09 | Track Order | Online Sales | Customer views the current status of an online order. |
| UC10 | Cancel Order | Online Sales | Customer cancels an eligible order before fulfillment according to cancellation rules. |
| UC11 | Sell Products at POS | POS Sales | Staff searches or scans products, builds the POS cart, selects payment method and completes an in-store sale. |
| UC12 | Validate Prescription | POS Sales | Staff records and validates required prescription information for prescription-only products sold through POS. |
| UC13 | View Sales Transactions | POS Sales | Authorized Staff views POS sales transactions and transaction details. |
| UC14 | Process Online Orders | Online Sales Operations | Staff reviews, accepts or rejects online orders, prepares products, selects valid batches and dispatches orders. |
| UC15 | View Inventory | Inventory Management | Authorized users view on-hand, reserved, available and batch/expiry information. |
| UC16 | Receive Stock | Inventory Management | Authorized users record received products, supplier, purchase order, batch, quantity, cost and expiry, then accept or reject received items. |
| UC17 | Manage Inventory Batches | Inventory Management | Authorized users view batch details and manage batch status, including blocking or unblocking batches. |
| UC18 | Adjust Inventory | Inventory Management | Authorized users record inventory quantity corrections with a reason, actor and traceable history. |
| UC19 | Perform Stocktake | Inventory Management | Authorized users perform stocktake, compare actual quantities with system quantities, review variances and confirm stocktake results. |
| UC20 | View Inventory History | Inventory Management | Authorized users trace inventory receipts, sales, reservations/releases, adjustments and stocktake changes. |
| UC21 | View Inventory Alerts | Inventory Management | Authorized users view low-stock, near-expiry, expired and blocked-batch alerts. |
| UC22 | Manage Staff Accounts | Administration | Owner/Admin creates, updates, assigns roles/permissions and activates or deactivates Staff accounts. |
| UC23 | Manage Products | Administration | Owner/Admin manages pharmaceutical product master information and selling/online eligibility fields. |
| UC24 | Manage Categories | Administration | Owner/Admin creates, updates, views and manages product categories. |
| UC25 | Manage Suppliers | Administration | Owner/Admin manages supplier master data and supplier information used for stock receiving. |
| UC26 | Configure Inventory Alerts | Administration | Owner/Admin configures minimum-stock and near-expiry warning thresholds. |
| UC27 | View Sales Reports | Reporting | Owner/Admin reviews sales performance, transaction summaries, product sales and sales data by date range. |
| UC28 | View Online Orders | Administration | Owner/Admin reviews online-order lists, statuses and order details. |
| UC29 | Process Online Payment | Online Sales | When online payment is enabled, PharmaFlow sends payment requests to the external Payment Gateway and processes the returned payment result. |
| UC30 | Manage Purchase Orders | Procurement / Administration | Owner/Admin creates, views, updates and tracks purchase orders for suppliers based on inventory requirements. |
| UC31 | View Dashboard | Dashboard | Owner/Admin views key pharmacy metrics including today's sales, low-stock items and near-expiry alerts. |
| UC32 | View Inventory Reports | Reporting | Owner/Admin reviews inventory summaries, current inventory quantities and inventory value. |
| UC33 | View AI Sales Forecast | AI Forecasting | Owner/Admin views AI-generated sales forecasts for upcoming periods based on historical sales data and relevant factors. |

---

# 2. Chi tiết Use Case

## UC01 — Register Account

**Người thực hiện:** Customer.

**Mục đích:** Tạo tài khoản để sử dụng chức năng mua hàng online.

**Điều kiện trước:** Người dùng chưa có tài khoản trùng email/username đang được hệ thống sử dụng.

**Luồng chính:**
1. Khách mở trang đăng ký.
2. Nhập họ tên, email, số điện thoại, mật khẩu và xác nhận mật khẩu.
3. Hệ thống kiểm tra các trường bắt buộc và tính hợp lệ.
4. Hệ thống tạo tài khoản Customer khi dữ liệu hợp lệ.
5. Nếu cơ chế xác thực email đang được bật, khách hoàn tất bước xác thực theo luồng hiện tại.

**Trường hợp không thành công:**
- Thiếu trường bắt buộc.
- Email hoặc username bị trùng.
- Mật khẩu và xác nhận mật khẩu không khớp.

**Kết quả:** Khách có tài khoản hợp lệ để đăng nhập và mua hàng.

---

## UC02 — Login

**Người thực hiện:** Customer, Pharmacy Staff, Pharmacy Owner/Admin.

**Mục đích:** Đăng nhập và đi tới khu vực phù hợp với vai trò.

**Điều kiện trước:** Tài khoản tồn tại và đủ điều kiện đăng nhập.

**Luồng chính:**
1. Người dùng nhập email/username và mật khẩu.
2. Hệ thống kiểm tra thông tin.
3. Hệ thống kiểm tra trạng thái tài khoản.
4. Nếu hợp lệ, tạo phiên đăng nhập.
5. Chuyển người dùng đến khu vực phù hợp với vai trò.

**Trường hợp không thành công:**
- Sai thông tin đăng nhập.
- Tài khoản không hoạt động.

**Kết quả:** Người dùng truy cập được các chức năng đúng với quyền của mình.

---

## UC03 — Manage Profile

**Người thực hiện:** Customer.

**Mục đích:** Xem và cập nhật thông tin cá nhân, liên hệ và địa chỉ giao hàng.

**Điều kiện trước:** Customer đã đăng nhập.

**Luồng chính:**
1. Khách mở trang hồ sơ.
2. Hệ thống hiển thị họ tên, email, số điện thoại và địa chỉ giao hàng hiện tại.
3. Khách sửa thông tin được phép.
4. Chọn lưu.
5. Hệ thống kiểm tra và cập nhật hồ sơ.

**Kết quả:** Thông tin mới được dùng cho các lần đặt hàng sau.

---

## UC04 — Browse Products

**Người thực hiện:** Customer.

**Mục đích:** Tìm và xem các sản phẩm trong kênh online.

**Luồng chính:**
1. Khách mở trang chủ hoặc danh sách sản phẩm.
2. Nhập từ khóa nếu cần.
3. Chọn danh mục hoặc điều kiện lọc nếu có.
4. Hệ thống hiển thị sản phẩm phù hợp.
5. Sản phẩm không được phép bán online không có thao tác mua online.

**Kết quả:** Khách tìm được sản phẩm phù hợp để xem chi tiết hoặc thêm vào giỏ.

---

## UC05 — View Product Details

**Người thực hiện:** Customer.

**Mục đích:** Xem thông tin chi tiết của một sản phẩm.

**Điều kiện trước:** Sản phẩm tồn tại và được phép hiển thị.

**Luồng chính:**
1. Khách chọn một sản phẩm.
2. Hệ thống hiển thị thông tin sản phẩm, giá và tình trạng bán online.
3. Nếu đủ điều kiện bán online, khách có thể chọn số lượng và thêm vào giỏ.

**Kết quả:** Khách hiểu sản phẩm và biết có thể mua online hay không.

---

## UC06 — Manage Shopping Cart

**Người thực hiện:** Customer.

**Mục đích:** Chuẩn bị các sản phẩm muốn mua trước khi checkout.

**Điều kiện trước:** Customer có giỏ hàng.

**Luồng chính:**
1. Khách thêm sản phẩm hợp lệ vào giỏ.
2. Mở giỏ hàng.
3. Tăng/giảm số lượng.
4. Xóa sản phẩm nếu cần.
5. Hệ thống tính lại thành tiền.
6. Khách chọn chuyển sang checkout.

**Quy tắc quan trọng:** Việc có sản phẩm trong giỏ chưa giữ tồn kho. Tồn kho được kiểm tra lại khi checkout.

**Kết quả:** Giỏ hàng sẵn sàng cho bước đặt đơn.

---

## UC07 — Place Online Order

**Người thực hiện:** Customer.

**Mục đích:** Tạo đơn hàng online hợp lệ.

**Điều kiện trước:**
- Customer đã đăng nhập.
- Giỏ có sản phẩm hợp lệ.
- Sản phẩm được phép bán online.

**Luồng chính:**
1. Khách mở checkout.
2. Nhập/xác nhận tên, số điện thoại và địa chỉ giao hàng.
3. Chọn phương thức thanh toán.
4. Hệ thống kiểm tra lại sản phẩm, giá và số lượng còn có thể bán.
5. Hệ thống tạo đơn online.
6. Hệ thống giữ số lượng hàng cần thiết cho đơn.
7. Hiển thị mã đơn và trạng thái ban đầu.

**Trường hợp không thành công:**
- Sản phẩm không còn đủ điều kiện bán online.
- Không đủ số lượng có thể bán.
- Thông tin giao hàng/thanh toán không hợp lệ.

**Kết quả:** Đơn được tạo và lượng hàng cần thiết được giữ lại.

---

## UC08 — View Orders

**Người thực hiện:** Customer.

**Mục đích:** Xem danh sách và chi tiết các đơn của chính mình.

**Điều kiện trước:** Customer đã đăng nhập.

**Luồng chính:**
1. Mở “My Orders”.
2. Hệ thống hiển thị mã đơn, ngày, tổng tiền, phương thức thanh toán và trạng thái.
3. Khách chọn một đơn để xem chi tiết.

**Kết quả:** Khách xem được thông tin của đơn mình, không xem được đơn của người khác.

---

## UC09 — Track Order

**Người thực hiện:** Customer.

**Mục đích:** Theo dõi trạng thái hiện tại của một đơn online.

**Điều kiện trước:** Đơn thuộc về Customer đang đăng nhập.

**Luồng chính:**
1. Mở chi tiết đơn.
2. Hệ thống hiển thị trạng thái hiện tại.
3. Khách theo dõi quá trình từ chờ xử lý đến hoàn tất hoặc trạng thái kết thúc khác.

**Kết quả:** Khách biết đơn đang ở giai đoạn nào.

---

## UC10 — Cancel Order

**Người thực hiện:** Customer.

**Mục đích:** Hủy đơn khi đơn còn ở giai đoạn được phép hủy.

**Điều kiện trước:** Đơn thuộc về khách và thỏa điều kiện hủy.

**Luồng chính:**
1. Khách mở chi tiết đơn.
2. Nếu được phép, hệ thống hiển thị nút hủy.
3. Khách xác nhận hủy.
4. Hệ thống đổi trạng thái đơn.
5. Hệ thống trả lại lượng hàng đã giữ nếu việc hủy diễn ra trước khi xuất hàng.

**Kết quả:** Đơn bị hủy và lượng hàng liên quan được trả lại theo đúng quy tắc.

---

## UC11 — Sell Products at POS

**Người thực hiện:** Pharmacy Staff.

**Mục đích:** Hoàn tất một giao dịch bán trực tiếp tại quầy.

**Điều kiện trước:** Staff đã đăng nhập và có quyền POS.

**Luồng chính:**
1. Staff tìm hoặc quét sản phẩm.
2. Thêm sản phẩm vào giỏ POS.
3. Chỉnh số lượng.
4. Hệ thống kiểm tra điều kiện bán.
5. Nếu có Rx, thực hiện UC12.
6. Hệ thống chọn lô hợp lệ theo nguyên tắc ưu tiên hạn dùng gần hơn.
7. Staff xác nhận giao dịch.
8. Hệ thống lưu giao dịch.
9. Hệ thống giảm tồn kho thực tế của các lô đã dùng.
10. Hệ thống ghi lịch sử kho.
11. Hiển thị hóa đơn.

**Kết quả:** Giao dịch hoàn tất và tồn kho giảm đúng lượng đã bán.

---

## UC12 — Validate Prescription

**Người thực hiện:** Pharmacy Staff.

**Mục đích:** Ghi nhận và kiểm tra thông tin đơn thuốc khi bán sản phẩm Rx tại POS.

**Điều kiện trước:** Giỏ POS có sản phẩm yêu cầu đơn thuốc.

**Luồng chính:**
1. Staff nhập thông tin đơn thuốc được yêu cầu.
2. Hệ thống kiểm tra đủ trường cần thiết.
3. Staff xác nhận đã kiểm tra.
4. Hệ thống lưu thông tin tham chiếu đơn thuốc cùng giao dịch POS.

**Trường hợp không thành công:** Thiếu thông tin bắt buộc → không được hoàn tất giao dịch Rx.

**Kết quả:** Sản phẩm Rx đủ điều kiện tiếp tục bán tại POS trong phạm vi dự án.

---

## UC13 — View Sales Transactions

**Người thực hiện:** Authorized Pharmacy Staff.

**Mục đích:** Xem lại các giao dịch POS và chi tiết của chúng.

**Luồng chính:**
1. Mở danh sách giao dịch.
2. Tìm/lọc theo các điều kiện hỗ trợ.
3. Chọn một giao dịch.
4. Hệ thống hiển thị ngày, nhân viên, phương thức thanh toán, sản phẩm, số lượng, giá và thông tin lô.
5. Nếu có Rx, hiển thị thông tin tham chiếu đơn thuốc.

**Kết quả:** Có thể kiểm tra lại giao dịch và lô hàng đã xuất.

---

## UC14 — Process Online Orders

**Người thực hiện:** Pharmacy Staff.

**Mục đích:** Xử lý đơn online từ lúc chờ xác nhận đến lúc sẵn sàng/xuất đi theo quy trình.

**Điều kiện trước:** Có đơn online hợp lệ để xử lý.

**Luồng chính:**
1. Staff mở danh sách đơn online.
2. Chọn một đơn.
3. Xem thông tin khách, sản phẩm, thanh toán và hàng đã giữ.
4. Xác nhận hoặc từ chối đơn khi trạng thái cho phép.
5. Nếu xác nhận, chuyển sang chuẩn bị.
6. Kiểm tra/lấy đúng lô hợp lệ đã được phân bổ.
7. Đóng gói và đưa đơn sang trạng thái sẵn sàng.
8. Khi xuất hàng, hệ thống cập nhật trạng thái, lượng hàng thực tế và phần hàng đang giữ theo đúng quy tắc.
9. Đơn tiếp tục đến hoàn tất.

**Nhánh từ chối:** Nếu đơn bị từ chối trước khi xuất, lượng hàng đang giữ được trả lại.

**Kết quả:** Đơn được hoàn tất đúng quy trình hoặc kết thúc bằng từ chối/hủy với tồn kho được xử lý đúng.

---

## UC15 — View Inventory

**Người thực hiện:** Authorized users.

**Mục đích:** Xem tình trạng tồn kho dùng chung của hệ thống.

**Luồng chính:**
1. Mở danh sách tồn kho.
2. Tìm/lọc sản phẩm.
3. Xem số lượng thực tế, đang giữ và còn có thể bán.
4. Chọn sản phẩm để xem từng lô.
5. Xem hạn dùng và trạng thái lô.

**Kết quả:** Người dùng biết lượng hàng hiện tại và phần có thể sử dụng để bán.

---

## UC16 — Receive Stock

**Người thực hiện:** Authorized users.

**Mục đích:** Ghi nhận hàng thực tế nhận từ nhà cung cấp.

**Điều kiện trước:** Có nhà cung cấp hợp lệ và dữ liệu nhận hàng cần thiết; SRS cũng liên kết nhận hàng với Purchase Order.

**Luồng chính:**
1. Chọn nhà cung cấp/Purchase Order liên quan.
2. Nhập ngày nhận, hóa đơn/ghi chú nếu có.
3. Nhập từng dòng hàng: sản phẩm, lô, hạn dùng, số lượng, giá vốn.
4. Kiểm tra và đánh dấu dòng được chấp nhận hoặc bị từ chối.
5. Xác nhận phiếu nhận hàng.
6. Hệ thống chỉ đưa các dòng được chấp nhận vào tồn kho.
7. Tạo/cập nhật lô.
8. Tăng số lượng thực tế.
9. Ghi lịch sử nhập kho.

**Kết quả:** Hàng hợp lệ được nhập kho có thể truy vết theo lô.

---

## UC17 — Manage Inventory Batches

**Người thực hiện:** Authorized users.

**Mục đích:** Xem và quản lý trạng thái từng lô.

**Luồng chính:**
1. Mở chi tiết sản phẩm/lô.
2. Xem số lô, hạn dùng, nhà cung cấp, số lượng và trạng thái.
3. Nếu cần, khóa lô.
4. Nếu đủ điều kiện, mở khóa lô.
5. Hệ thống ghi lại thay đổi trạng thái.

**Quy tắc:** Không sửa trực tiếp số lượng lô trong use case này.

**Kết quả:** Lô bị khóa/mở khóa đúng và có lịch sử.

---

## UC18 — Adjust Inventory

**Người thực hiện:** Authorized users.

**Mục đích:** Điều chỉnh một sai lệch tồn kho có lý do rõ ràng.

**Luồng chính:**
1. Chọn sản phẩm/lô.
2. Xem số lượng hiện tại.
3. Nhập lượng tăng/giảm.
4. Chọn lý do và ghi chú nếu cần.
5. Hệ thống tính số lượng mới.
6. Nếu hợp lệ, xác nhận điều chỉnh.
7. Hệ thống cập nhật số lượng.
8. Ghi lại người thực hiện, thời gian, lý do và lịch sử kho.

**Kết quả:** Tồn kho được sửa có kiểm soát và có thể truy vết.

---

## UC19 — Perform Stocktake

**Người thực hiện:** Authorized users.

**Mục đích:** So sánh số lượng thực tế đếm được với số trong hệ thống.

**Luồng chính:**
1. Tạo hoặc mở phiên kiểm kê.
2. Hệ thống hiển thị số lượng hệ thống.
3. Người dùng nhập số đếm thực tế theo lô.
4. Hệ thống tính chênh lệch.
5. Người dùng xem lại.
6. Xác nhận hoàn tất.
7. Hệ thống cập nhật các chênh lệch được xác nhận.
8. Ghi lịch sử điều chỉnh do kiểm kê.

**Kết quả:** Số liệu kho được đối soát với thực tế.

---

## UC20 — View Inventory History

**Người thực hiện:** Authorized users.

**Mục đích:** Xem lịch sử mọi thay đổi quan trọng của kho.

**Luồng chính:**
1. Mở lịch sử kho.
2. Lọc theo sản phẩm, lô, ngày hoặc loại thay đổi.
3. Hệ thống hiển thị nguồn thay đổi, số trước/sau, người thực hiện và bản ghi liên quan.

**Các loại điển hình:** nhập kho, POS, giữ hàng online, trả giữ hàng, bán online, điều chỉnh, kiểm kê.

**Kết quả:** Có thể truy ra vì sao số lượng kho thay đổi.

---

## UC21 — View Inventory Alerts

**Người thực hiện:** Authorized users.

**Mục đích:** Xem các vấn đề tồn kho cần chú ý.

**Luồng chính:**
1. Mở trang cảnh báo.
2. Hệ thống hiển thị các trường hợp tồn thấp, sắp hết hạn, hết hạn và lô bị khóa.
3. Người dùng có thể đi tới sản phẩm/lô liên quan.

**Kết quả:** Người dùng biết hàng nào cần xử lý.

---

## UC22 — Manage Staff Accounts

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Quản lý tài khoản Staff.

**Luồng chính:**
1. Mở danh sách Staff.
2. Tìm kiếm/lọc tài khoản.
3. Tạo tài khoản Staff mới.
4. Nhập thông tin và vai trò/quyền theo phạm vi hệ thống.
5. Sửa thông tin khi cần.
6. Kích hoạt hoặc ngừng hoạt động tài khoản.

**Kết quả:** Tài khoản Staff được quản lý mà không làm mất lịch sử cũ.

---

## UC23 — Manage Products

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Quản lý dữ liệu sản phẩm dùng chung cho Online, POS và Inventory.

**Luồng chính:**
1. Xem danh sách sản phẩm.
2. Tạo hoặc sửa sản phẩm.
3. Nhập thông tin định danh và thông tin thuốc.
4. Chọn loại sản phẩm.
5. Nhập đơn vị bán và giá bán.
6. Chọn có cho phép bán online hay không.
7. Kích hoạt/ngừng hoạt động theo nhu cầu.

**Kết quả:** Thông tin sản phẩm dùng chung được cập nhật.

---

## UC24 — Manage Categories

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Quản lý danh mục dùng để phân loại sản phẩm.

**Luồng chính:**
1. Xem danh sách danh mục.
2. Tạo danh mục.
3. Sửa tên/mô tả.
4. Kích hoạt hoặc ngừng hoạt động.

**Kết quả:** Sản phẩm có thể được tổ chức theo danh mục.

---

## UC25 — Manage Suppliers

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Quản lý thông tin nhà cung cấp dùng cho mua/nhập hàng.

**Luồng chính:**
1. Xem danh sách.
2. Thêm nhà cung cấp.
3. Sửa thông tin liên hệ/địa chỉ/thông tin kinh doanh.
4. Kích hoạt hoặc ngừng hoạt động.

**Kết quả:** Có dữ liệu nhà cung cấp hợp lệ cho nghiệp vụ nhập hàng và đơn mua.

---

## UC26 — Configure Inventory Alerts

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Cấu hình điều kiện cảnh báo tồn kho.

**Luồng chính:**
1. Mở cài đặt cảnh báo.
2. Nhập mức tồn kho tối thiểu.
3. Nhập số ngày cảnh báo sắp hết hạn.
4. Nếu hệ thống hỗ trợ, đặt giá trị riêng cho từng sản phẩm.
5. Lưu.

**Kết quả:** Cảnh báo kho sử dụng ngưỡng mới.

---

## UC27 — View Sales Reports

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Xem tình hình bán hàng theo khoảng thời gian.

**Luồng chính:**
1. Mở báo cáo bán hàng.
2. Chọn khoảng ngày.
3. Hệ thống hiển thị tổng doanh thu, số giao dịch và dữ liệu bán hàng.
4. Xem sản phẩm bán ra và các thống kê được hỗ trợ.
5. Có thể mở chi tiết giao dịch khi màn hình cho phép.

**Kết quả:** Owner/Admin có số liệu để theo dõi hoạt động bán hàng.

---

## UC28 — View Online Orders

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Theo dõi toàn bộ đơn online ở góc nhìn quản trị.

**Luồng chính:**
1. Mở danh sách đơn online.
2. Tìm kiếm/lọc theo trạng thái, thanh toán hoặc ngày nếu màn hình hỗ trợ.
3. Xem mã đơn, khách, tổng tiền, thanh toán và trạng thái.
4. Mở chi tiết.

**Kết quả:** Owner/Admin theo dõi được tình hình đơn online.

---

## UC29 — Process Online Payment

**Người thực hiện:** Customer; hệ thống trao đổi với Payment Gateway.

**Mục đích:** Xử lý thanh toán online khi tính năng được bật.

**Điều kiện trước:** Payment Gateway đã được cấu hình và khách chọn phương thức thanh toán online.

**Luồng chính theo SRS:**
1. Customer đặt đơn và chọn thanh toán online.
2. PharmaFlow tạo/gửi yêu cầu thanh toán tới Payment Gateway.
3. Payment Gateway xử lý giao dịch.
4. Kết quả thanh toán được trả về PharmaFlow.
5. Hệ thống kiểm tra kết quả.
6. Cập nhật tình trạng thanh toán của đơn.

**Kết quả:** Đơn có trạng thái thanh toán phù hợp với kết quả từ cổng thanh toán.

**Ghi chú triển khai hiện tại:** Project đã chọn VNPAY Sandbox cho bản demo local; phần prompt triển khai ở Phần 1 mô tả chi tiết cách tích hợp hiện tại.

---

## UC30 — Manage Purchase Orders

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Tạo, xem, cập nhật và theo dõi đơn mua hàng gửi nhà cung cấp.

**Luồng chính:**
1. Mở danh sách Purchase Order.
2. Tạo đơn mới.
3. Chọn nhà cung cấp.
4. Thêm sản phẩm và số lượng cần mua.
5. Lưu đơn.
6. Xem lại đơn và tình trạng đã nhận.
7. Dùng Purchase Order làm căn cứ cho Stock Receiving.

**Kết quả:** Có bản ghi mua hàng để theo dõi nhu cầu và hàng thực nhận.

**Lưu ý:** Tạo Purchase Order không làm tăng tồn kho; Receive Stock mới làm tăng kho.

---

## UC31 — View Dashboard

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Xem nhanh các chỉ số chính của cửa hàng.

**Luồng chính:**
1. Mở Dashboard.
2. Hệ thống hiển thị các chỉ số chính như doanh thu hiện tại, tồn thấp và hàng sắp hết hạn.
3. Owner/Admin dùng các lối tắt để đi tới báo cáo hoặc màn hình quản lý liên quan.

**Kết quả:** Có cái nhìn tổng quan nhanh mà không thay đổi dữ liệu.

---

## UC32 — View Inventory Reports

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích:** Xem tổng hợp tình hình tồn kho.

**Luồng chính theo SRS:**
1. Mở báo cáo tồn kho.
2. Xem tổng hợp số lượng tồn hiện tại.
3. Xem các số liệu liên quan đến giá trị tồn kho khi hệ thống có dữ liệu tương ứng.
4. Sử dụng dữ liệu để theo dõi tình hình kho.

**Kết quả:** Owner/Admin có báo cáo tổng quan về tồn kho.

**Lưu ý:** SRS nêu UC32 ở mức tổng quan, không mô tả màn hình chi tiết riêng như các UC trước.

---

## UC33 — View AI Sales Forecast

**Người thực hiện:** Pharmacy Owner/Admin.

**Mục đích theo bảng UC:** Xem dự báo doanh số do AI tạo cho các giai đoạn sắp tới dựa trên dữ liệu bán hàng lịch sử và các yếu tố liên quan.

**Luồng chính:** SRS chỉ nêu mục tiêu ở mức tổng quan và chưa mô tả màn hình, API, dữ liệu đầu vào hay cách tạo dự báo.

**Kết quả dự kiến theo SRS:** Owner/Admin xem được dữ liệu dự báo doanh số.

**Lưu ý quan trọng:** Phần phạm vi đầu SRS lại ghi AI Forecasting nằm ngoài baseline hiện tại. Do đó UC33 được giữ vì có trong bảng UC, nhưng không nên coi là chức năng đã được triển khai nếu chưa có quyết định scope mới.

---

# 3. Nhóm Use Case theo Feature

## Authentication / Customer Account
- UC01 — Register Account
- UC02 — Login
- UC03 — Manage Profile

## Online Sales
- UC04 — Browse Products
- UC05 — View Product Details
- UC06 — Manage Shopping Cart
- UC07 — Place Online Order
- UC08 — View Orders
- UC09 — Track Order
- UC10 — Cancel Order
- UC29 — Process Online Payment

## POS Sales
- UC11 — Sell Products at POS
- UC12 — Validate Prescription
- UC13 — View Sales Transactions

## Online Sales Operations
- UC14 — Process Online Orders

## Inventory Management
- UC15 — View Inventory
- UC16 — Receive Stock
- UC17 — Manage Inventory Batches
- UC18 — Adjust Inventory
- UC19 — Perform Stocktake
- UC20 — View Inventory History
- UC21 — View Inventory Alerts

## Administration
- UC22 — Manage Staff Accounts
- UC23 — Manage Products
- UC24 — Manage Categories
- UC25 — Manage Suppliers
- UC26 — Configure Inventory Alerts
- UC28 — View Online Orders

## Procurement / Administration
- UC30 — Manage Purchase Orders

## Reporting / Dashboard
- UC27 — View Sales Reports
- UC31 — View Dashboard
- UC32 — View Inventory Reports

## AI Forecasting
- UC33 — View AI Sales Forecast

---

# PHẦN 3 — BUSINESS EXPLANATION

> Tài liệu này giải thích cách hệ thống hoạt động bằng ngôn ngữ đơn giản, tránh dùng quá nhiều từ kỹ thuật.

---

# 1. Đơn mua hàng và nhập hàng khác nhau thế nào?

Đơn mua hàng chỉ thể hiện:

> “Cửa hàng muốn mua gì và mua bao nhiêu.”

Ví dụ:

```text
Đặt mua 100 hộp Paracetamol
```

Lúc này kho chưa tăng.

Khi nhà cung cấp thật sự giao 60 hộp và cửa hàng xác nhận đã nhận:

```text
Kho mới tăng 60 hộp.
```

Sau đó nhận thêm 40:

```text
Tổng đã nhận = 100.
```

Vì vậy:

```text
Đặt mua ≠ Đã nhập kho
```

---

# 2. Vì sao phải quản lý hàng theo lô?

Cùng một sản phẩm có thể được nhập nhiều lần.

Ví dụ:

```text
Paracetamol

Lô A:
50 hộp
Hạn dùng 01/2027

Lô B:
100 hộp
Hạn dùng 06/2027
```

Nếu bán mà không biết từng lô, cửa hàng rất khó biết:

- lô nào sắp hết hạn
- lô nào đang bị khóa
- lô nào đã được nhập từ đợt nào
- lô nào nên bán trước

Vì vậy hệ thống theo dõi từng lô riêng.

---

# 3. Vì sao bán lô gần hết hạn trước?

Nếu có hai lô đều còn dùng được:

```text
Lô A hết hạn sớm hơn
Lô B hết hạn muộn hơn
```

thì nên bán lô A trước.

Mục đích là giảm nguy cơ hàng nằm quá lâu rồi hết hạn.

Ví dụ:

```text
Lô A còn 5
Lô B còn 10

Khách mua 8
```

Hệ thống lấy:

```text
5 từ A
3 từ B
```

---

# 4. Ba con số trong tồn kho

Giả sử hệ thống có:

```text
Số lượng thực tế = 20
Đang giữ cho đơn online = 5
```

Thì số còn có thể bán là:

```text
20 - 5 = 15
```

Hiểu đơn giản:

**Số lượng thực tế**

Là số hàng vẫn đang nằm trong kho.

**Đang giữ**

Là hàng vẫn nằm trong kho nhưng đã dành cho một đơn online.

**Có thể bán**

Là phần còn lại có thể bán cho khách khác.

Do đó không được bán tại quầy cả 20 nếu 5 đã dành cho đơn online.

---

# 5. Vì sao khách đặt online chưa làm giảm kho?

Khi khách vừa đặt đơn:

```text
Hàng chưa rời khỏi cửa hàng.
```

Vì vậy hệ thống không giảm số thực tế ngay.

Thay vào đó hệ thống chỉ đánh dấu:

```text
“5 sản phẩm này đã được dành cho đơn này.”
```

Ví dụ:

```text
Trước đặt:
thực tế = 20
đang giữ = 0

Sau đặt 5:
thực tế = 20
đang giữ = 5
còn bán được = 15
```

Chỉ khi đơn bắt đầu được giao thì số thực tế mới giảm.

---

# 6. Vì sao chuẩn bị đơn chưa làm giảm kho?

Các bước:

```text
Chờ xử lý
→ Đã xác nhận
→ Đang chuẩn bị
→ Sẵn sàng
```

chỉ thể hiện nhân viên đang chuẩn bị hàng.

Hàng vẫn đang ở cửa hàng.

Vì vậy:

```text
số thực tế chưa giảm
```

Phần hàng chỉ được đánh dấu là đang dành cho đơn đó.

---

# 7. Khi nào kho thật sự giảm đối với đơn online?

Kho giảm khi nhân viên giao hàng bấm:

```text
Bắt đầu giao
```

Ví dụ:

```text
Trước:
thực tế = 20
đang giữ = 5

Bắt đầu giao:
thực tế = 15
đang giữ = 0
```

Lúc này 5 sản phẩm đã thật sự rời khỏi kho để đi giao.

---

# 8. Vì sao hoàn tất giao hàng không trừ kho lần nữa?

Kho đã giảm ở bước:

```text
Bắt đầu giao
```

Nên khi giao xong và bấm:

```text
Hoàn tất
```

hệ thống chỉ đổi trạng thái đơn.

Nếu trừ thêm lần nữa thì kho sẽ bị giảm hai lần cho cùng một đơn.

---

# 9. Bán tại quầy và đơn online có tranh nhau cùng một hàng không?

Không nên.

Ví dụ:

```text
Kho thực tế = 20
Đơn online đang giữ = 5
```

Nhân viên tại quầy chỉ được bán tối đa phần còn lại:

```text
15
```

5 sản phẩm đã giữ cho đơn online phải được bảo vệ.

Đây là lý do hệ thống tách:

```text
số thực tế
và
số đang giữ
```

---

# 10. Các loại thuốc được xử lý thế nào?

Trong phạm vi hiện tại:

```text
Thuốc không cần đơn
→ bán bình thường

Thuốc cần đơn
→ nhân viên phải nhập thông tin đơn thuốc
→ xác nhận đã kiểm tra

Thuốc hạn chế
→ chưa cho bán trong phạm vi hiện tại
```

Đối với online:

```text
chỉ bán thuốc không cần đơn
và được bật cho phép bán online
```

---

# 11. Điều chỉnh kho và kiểm kê khác nhau ở đâu?

## Điều chỉnh kho

Dùng khi biết rõ một thay đổi cụ thể.

Ví dụ:

```text
Hỏng 2 hộp
→ giảm 2
→ ghi lý do “Hư hỏng”
```

## Kiểm kê

Dùng khi đếm lại hàng thật và thấy khác hệ thống.

Ví dụ:

```text
Hệ thống ghi 20
Đếm thật được 18

→ hệ thống chỉnh về 18
→ ghi chênh lệch -2
```

---

# 12. Vì sao không cho số thực tế nhỏ hơn số đang giữ?

Ví dụ:

```text
thực tế = 10
đang giữ cho đơn online = 6
```

Nếu chỉnh số thực tế xuống 4 thì sẽ xảy ra chuyện:

```text
đã hứa giữ 6
nhưng thực tế chỉ còn 4
```

Điều này không hợp lý.

Vì vậy hệ thống không cho một thao tác làm:

```text
số thực tế < số đang giữ
```

---

# 13. Cảnh báo kho để làm gì?

Cảnh báo giúp chủ cửa hàng biết sớm các vấn đề như:

```text
Hết hàng
Tồn kho thấp
Sắp hết hạn
Đã hết hạn
```

Trang cảnh báo chỉ để xem.

Nó không tự thay đổi số lượng hàng.

---

# 14. Vì sao không xóa tài khoản nhân viên?

Một nhân viên có thể đã liên quan tới:

- giao dịch bán hàng
- nhập kho
- kiểm kê
- điều chỉnh kho
- lịch sử thay đổi

Nếu xóa tài khoản, các lịch sử cũ dễ bị mất liên kết.

Vì vậy chỉ dùng:

```text
Hoạt động
↔
Ngừng hoạt động
```

Tài khoản vẫn còn trong hệ thống nhưng người bị ngừng hoạt động không đăng nhập được.

---

# 15. Vì sao nhân viên bị khóa không được xác thực email để mở lại?

Xác thực email là luồng dành cho khách hàng mới đăng ký.

Nếu nhân viên bị chủ cửa hàng khóa mà vẫn có thể tự xác thực email để mở lại thì việc khóa tài khoản mất ý nghĩa.

Vì vậy:

```text
Khách hàng chưa xác thực
→ có thể dùng mã xác thực

Nhân viên bị ngừng hoạt động
→ phải được chủ cửa hàng kích hoạt lại
```

---

# 16. Đơn COD hoạt động thế nào?

COD nghĩa là khách thanh toán khi nhận hàng.

Luồng:

```text
Khách đặt
→ hệ thống giữ hàng
→ nhân viên xác nhận
→ chuẩn bị
→ sẵn sàng
→ bắt đầu giao
→ kho giảm
→ giao xong
→ đơn hoàn tất
```

Trong phạm vi hiện tại, hệ thống không ghi riêng việc thu tiền COD.

---

# 17. Đơn VNPAY khác COD ở đâu?

COD:

```text
Đặt đơn xong
→ nhân viên có thể xử lý
```

VNPAY:

```text
Đặt đơn
→ giữ hàng
→ chờ khách thanh toán
→ thanh toán thành công
→ nhân viên mới được xử lý
```

Điểm quan trọng:

```text
Thanh toán thành công không làm giảm kho.
```

Kho chỉ giảm khi bắt đầu giao.

---

# 18. Vì sao thanh toán VNPAY thành công nhưng hàng vẫn còn trong kho?

Vì tiền đã trả không có nghĩa là hàng đã rời cửa hàng.

Ví dụ:

```text
Trước:
thực tế = 20
đang giữ = 0

Khách đặt VNPAY 5:
thực tế = 20
đang giữ = 5

Thanh toán thành công:
thực tế = 20
đang giữ = 5

Bắt đầu giao:
thực tế = 15
đang giữ = 0
```

Điều này giúp hệ thống phản ánh đúng thực tế.

---

# 19. Nếu thanh toán VNPAY thất bại thì sao?

Trong phạm vi demo hiện tại:

```text
Thanh toán thất bại
→ đơn bị hủy
→ hàng đang giữ được trả lại
```

Ví dụ:

```text
Trước:
thực tế = 20
đang giữ = 5

Thanh toán thất bại:
thực tế = 20
đang giữ = 0
```

Kho thực tế không thay đổi vì hàng chưa từng rời cửa hàng.

---

# 20. Vì sao đơn VNPAY đã trả tiền không cho khách hủy?

Hiện tại chưa có chức năng trả tiền lại.

Nếu khách đã trả tiền mà hệ thống chỉ cho hủy đơn:

```text
đơn bị hủy
nhưng tiền vẫn đã trừ
```

Đó là trạng thái sai.

Vì vậy bản hiện tại chọn cách an toàn:

```text
VNPAY đã thanh toán
→ khách không hủy
→ nhân viên không từ chối
```

Muốn hỗ trợ hủy sau này phải làm thêm chức năng hoàn tiền.

---

# 21. Vì sao nhân viên không được xác nhận đơn VNPAY chưa trả tiền?

Nếu chưa thanh toán mà nhân viên vẫn chuẩn bị và giao thì cửa hàng có thể giao hàng khi chưa nhận tiền.

Vì vậy:

```text
VNPAY chưa thanh toán
→ chỉ đứng ở chờ xử lý

VNPAY đã thanh toán
→ nhân viên mới xác nhận
```

---

# 22. Vì sao báo cáo chỉ tính đơn hoàn tất?

Đơn đang xử lý hoặc đang giao vẫn có thể chưa kết thúc.

Ví dụ:

```text
Khách đặt 500.000đ
nhưng sau đó đơn bị hủy
```

Nếu tính 500.000đ ngay khi đặt thì báo cáo sẽ sai.

Do đó báo cáo chỉ tính:

```text
Giao dịch tại quầy đã hoàn tất

+

Đơn online đã hoàn tất
```

Không tính:
- đang chờ
- đang chuẩn bị
- đang giao
- đã hủy
- từ chối

---

# 23. Chuỗi nghiệp vụ toàn hệ thống

```text
NHÀ CUNG CẤP
      ↓
ĐƠN MUA HÀNG
      ↓
NHẬP HÀNG
      ↓
TỒN KHO / LÔ HÀNG
      │
      ├───────────────────────────┐
      │                           │
      ↓                           ↓
BÁN TẠI QUẦY              KHÁCH ĐẶT ONLINE
      │                           ↓
      ↓                       GIỮ HÀNG
Kho giảm ngay                  ↓
                         COD hoặc VNPAY
                                ↓
                         NHÂN VIÊN XỬ LÝ
                                ↓
                            SẴN SÀNG
                                ↓
                         NHÂN VIÊN GIAO
                                ↓
                   BẮT ĐẦU GIAO → KHO GIẢM
                                ↓
                            HOÀN TẤT
```

Các phần hỗ trợ:

```text
Tồn kho
├─ Điều chỉnh
├─ Kiểm kê
├─ Cảnh báo
└─ Lịch sử thay đổi

Bán hàng + Tồn kho
└─ Dashboard / Báo cáo

Chủ cửa hàng
└─ Quản lý tài khoản nhân viên
```

---

# 24. Tóm tắt quy tắc quan trọng nhất

```text
1. Tạo đơn mua chưa làm tăng kho.

2. Nhập hàng mới làm tăng kho.

3. Bán tại quầy làm giảm kho ngay.

4. Đặt hàng online chỉ giữ hàng, chưa giảm kho.

5. Xác nhận/chuẩn bị đơn không làm giảm kho.

6. Bắt đầu giao mới làm giảm kho online.

7. Hoàn tất giao không được trừ kho lần nữa.

8. Hàng đã giữ cho đơn online không được bán cho người khác.

9. Thanh toán VNPAY thành công chỉ xác nhận tiền, không làm giảm kho.

10. Thanh toán VNPAY thất bại thì trả lại phần hàng đang giữ.

11. Đơn VNPAY đã trả tiền chưa cho hủy/từ chối vì chưa có hoàn tiền.

12. Báo cáo chỉ tính giao dịch/đơn đã hoàn tất.
```

---

# Bổ sung giải thích cho các UC trong SRS

## Tài khoản khách hàng hoạt động như thế nào?

Khách cần có tài khoản để đặt hàng online và xem đơn của chính mình.

Luồng dễ hiểu là:

```text
Đăng ký
→ hoàn tất xác thực cần thiết
→ đăng nhập
→ cập nhật hồ sơ/địa chỉ
→ mua hàng
```

Tài khoản nhân viên khác tài khoản khách hàng: nhân viên do chủ cửa hàng quản lý, không dùng luồng đăng ký mua hàng của khách.

---

## Danh mục, sản phẩm và nhà cung cấp dùng để làm gì?

Ba phần này là dữ liệu nền cho các nghiệp vụ khác:

```text
Danh mục
→ giúp phân loại sản phẩm

Sản phẩm
→ dùng chung cho bán online, POS và kho

Nhà cung cấp
→ dùng cho đơn mua và nhập hàng
```

Khi một dữ liệu đã có lịch sử liên quan, hệ thống ưu tiên ngừng hoạt động thay vì xóa để không làm mất liên kết lịch sử.

---

## Purchase Order nằm ở đâu trong chuỗi nghiệp vụ?

Purchase Order là bước trước Stock Receiving:

```text
Xác định cần mua hàng
→ tạo Purchase Order
→ nhà cung cấp giao
→ Receive Stock
→ kho mới tăng
```

Vì vậy Purchase Order dùng để theo dõi việc đặt mua, còn Receive Stock dùng để xác nhận hàng đã thực sự về cửa hàng.

---

## Dashboard và Report khác nhau thế nào?

Dashboard dùng để xem nhanh:

```text
Hôm nay bán được bao nhiêu?
Có bao nhiêu đơn đang xử lý?
Có mặt hàng nào sắp hết?
Có lô nào sắp hết hạn?
```

Report dùng để xem sâu hơn theo khoảng ngày và bảng số liệu.

Có thể hiểu:

```text
Dashboard = nhìn nhanh
Report = xem chi tiết
```

Cả hai chỉ đọc dữ liệu, không tự làm thay đổi kho hay giao dịch.

---

## View Online Orders của Admin khác Process Online Orders của Staff thế nào?

Admin/Owner chủ yếu cần theo dõi toàn bộ tình hình đơn.

Staff là người thực hiện các bước xử lý đơn.

```text
Admin:
xem danh sách
xem trạng thái
theo dõi tình hình

Staff:
xác nhận
chuẩn bị
sẵn sàng/xử lý xuất hàng theo flow
```

---

## Online Payment trong SRS và VNPAY trong project liên hệ thế nào?

SRS chỉ định nghĩa chung:

```text
Process Online Payment
→ kết nối một Payment Gateway
```

Project hiện tại chọn:

```text
VNPAY Sandbox
```

cho bản demo local.

Vì vậy:

```text
UC29 = yêu cầu nghiệp vụ chung
VNPAY = cách project hiện tại thực hiện UC29
```

---

## Vì sao trong SRS không có một UC riêng cho Shipper?

Danh sách UC chính thức trong SRS gộp phần xử lý/xuất đơn vào:

```text
UC14 — Process Online Orders
```

Trong code hiện tại, nhóm đã tách phần giao hàng ra thành module dành cho:

```text
NHAN_VIEN_GIAO_HANG
```

để luồng triển khai rõ hơn.

Do đó khi viết report theo SRS thì vẫn giữ ID UC01–UC33 như tài liệu; còn khi giải thích code có thể nói Delivery/Shipper là phần triển khai chi tiết của quá trình hoàn tất đơn online.

---

## UC33 AI Sales Forecast cần hiểu thế nào?

Trong bảng Use Case, SRS có:

```text
UC33 — View AI Sales Forecast
```

nhưng phần mô tả phạm vi ở đầu tài liệu lại nói AI Forecasting nằm ngoài baseline hiện tại.

Vì vậy không nên tự khẳng định hệ thống hiện tại đã có AI.

Cách hiểu an toàn:

```text
UC33 có trong danh sách SRS
nhưng chi tiết triển khai chưa được chốt trong baseline hiện tại.
```

