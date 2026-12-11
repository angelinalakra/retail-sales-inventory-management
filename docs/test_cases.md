# Test Cases

| ID | Test | Expected result |
|---|---|---|
| TC01 | Insert a customer with an existing email | Rejected by UNIQUE constraint |
| TC02 | Insert an order with a valid customer ID | Insert succeeds |
| TC03 | Insert an order with a nonexistent customer ID | Rejected by foreign key |
| TC04 | Insert an order item with quantity 0 | Rejected by CHECK constraint |
| TC05 | Run monthly sales query | Monthly totals are returned |
| TC06 | Query low-stock view | Only products at/below reorder level appear |
| TC07 | Insert an order item after trigger creation | Product stock decreases |
| TC08 | Delete an order item after trigger creation | Product stock is restored |
| TC09 | Call procedure with quantity 0 | Procedure raises validation error |
| TC10 | Call procedure with quantity greater than available stock | Procedure raises insufficient-stock error |

Note: Seed data represents historical orders and does not reduce the initial stock figures. The stock triggers apply to order-item inserts/deletes after the triggers are created.
