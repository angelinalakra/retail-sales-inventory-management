# Entity relationship diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
    SUPPLIERS ||--o{ PRODUCTS : supplies
    ORDERS ||--o{ PAYMENTS : has
```

Relationship summary:
- One customer can place many orders.
- One order contains one or more order items.
- Each order item references one product.
- One supplier can supply many products.
- An order can have multiple payment records.
