---
title: RADIUSaaS
---

```mermaid
flowchart TD
    A([RADIUSaaS Authentication Failure])
    B{Connection reaches AP or switch?}
    C[Check WiFi or LAN connectivity]
    D{Authentication visible in RADIUSaaS logs?}

    E[Check AP or switch RADIUS configuration]
    F{Using RADIUS or RadSec?}

    G[Check RADIUS UDP connectivity]
    H[Check RadSec TCP and TLS connectivity]

    I[Verify server address and port]
    J[Verify shared secret and proxy configuration]
    K[Verify RadSec certificate trust]

    L{Authentication result?}

    M[Access-Accept]
    N[Access-Reject]
    O[Incomplete authentication]

    P[Check VLAN assignment and network access]
    Q[Inspect engine and detail logs]

    R{Failure category?}

    S[Client certificate issue]
    T[Server certificate trust issue]
    U[Authorization rule issue]
    V[EAP or TLS negotiation issue]

    S1{Client certificate valid?}
    S2[Check expiration, chain, EKU and private key]
    S3[Check trusted CA and revocation status]

    T1[Verify trusted server root CA]
    T2[Verify server name against SAN or CN]
    T3[Check WiFi profile and Intune assignment]

    U1[Inspect matched RADIUSaaS rule]
    U2[Verify certificate identity and conditions]

    V1[Verify EAP-TLS configuration]
    V2[Inspect Windows WLAN and CAPI2 logs]
    V3[Check TPM and certificate key access]

    W[Apply correction]
    X{Authentication successful?}
    Y([Resolved])
    Z[Collect logs and escalate]

    A --> B
    B -- No --> C
    B -- Yes --> D

    C --> D

    D -- No --> E
    D -- Yes --> L

    E --> F
    F -- RADIUS --> G
    F -- RadSec --> H

    G --> I
    I --> J
    H --> I
    I --> K
    J --> D
    K --> D

    L -- Accept --> M
    L -- Reject --> N
    L -- No final decision --> O

    M --> P
    P --> X

    N --> Q
    O --> Q

    Q --> R

    R -- Client certificate --> S
    R -- Server trust --> T
    R -- Authorization --> U
    R -- EAP or TLS --> V

    S --> S1
    S1 -- No --> S2
    S1 -- Yes --> S3
    S2 --> W
    S3 --> W

    T --> T1
    T1 --> T2
    T2 --> T3
    T3 --> W

    U --> U1
    U1 --> U2
    U2 --> W

    V --> V1
    V1 --> V2
    V2 --> V3
    V3 --> W

    W --> X

    X -- Yes --> Y
    X -- No --> Z

    classDef start fill:#2563eb,color:#fff,stroke:#1d4ed8
    classDef decision fill:#fef3c7,color:#111827,stroke:#d97706
    classDef error fill:#fee2e2,color:#111827,stroke:#dc2626
    classDef success fill:#dcfce7,color:#14532d,stroke:#16a34a
    classDef action fill:#dbeafe,color:#1e3a8a,stroke:#60a5fa

    class A start
    class B,D,F,L,R,S1,X decision
    class N,O,Z error
    class M,Y success
    class C,E,G,H,I,J,K,P,Q,S,T,U,V,S2,S3,T1,T2,T3,U1,U2,V1,V2,V3,W action
```