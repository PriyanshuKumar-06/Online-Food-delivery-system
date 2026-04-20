---
title: UrbanZaika - Online Food Delivery Platform
author: Project Synopsis Report
---

# 1. Introduction & Motivation
The **UrbanZaika** Online Food Delivery Platform is a full-stack DBMS application built to emulate the sophisticated operations of industry giants like Zomato and Swiggy. The core objective is to seamlessly link the frontend user interface to a powerful, concurrent relational database structure. It provides end-to-end functionality including secure user authentication, catalog browsing, cart administration, live checkout flows, and analytical tracking over a robust MySQL ledger.

# 2. Technology Stack & Frameworks
*   **Database**: MySQL 8.0 (Primary Storage & Relational Logic)
*   **Backend Server**: Node.js via Express.js (RESTful APIs)
*   **Frontend**: Vanilla HTML5, CSS3, Javascript (Dynamic DOM Rendering)
*   **Security & Persistence**: `bcrypt` (Cryptographic hashing), `express-session` (Stateless cookies)

# 3. Core Database Modules
1.  **Identity Management**: Utilizing the `Users` table mapping to cryptographic password hashes preventing plaintext data leaks.
2.  **Product Topology**: Complex interlinked representation of `Restaurants` branching into hundreds of specific `Dishes` via foreign-key cardinality.
3.  **Checkout Lifecycle**: Implementing a Header-Detail approach using `Orders` pointing to user profiles and physical `Addresses`, tightly locking onto the `Order_Items` junction table which archives immutable pricing at the exact time of order.

# 4. Data Flow Connectivity
The application abandons traditional monolithic server-side rendering for a more modern abstraction. The Frontend connects entirely via dynamic `fetch()` requests targeting secure REST API definitions (`/api/restaurants`, `/api/orders`). The Backend subsequently processes, validates, and routes these via `mysql2` Prepared Statements mitigating all vectors of SQL Injection. Finally, payload data is translated back down strictly as pristine JSON strings to be consumed seamlessly by the UI layout.

# 5. Conclusion
By heavily emphasizing pure SQL methodologies combined with modern stateless API processing, UrbanZaika demonstrates high proficiency in both relational logic execution and dynamic frontend component manipulation, delivering a comprehensive premium solution capable of complex order tracking, analytics mapping, and dietary filtering natively without breaking user UX.
