# Architecture

```mermaid
flowchart LR
 subgraph L1[Leaf 1 namespace]
 B1[br100 / 192.168.100.1] --- V1[vx100 VNI 100]
 V1 --- U1[u1 / 10.0.0.1]
 end
 subgraph L2[Leaf 2 namespace]
 B2[br100 / 192.168.100.2] --- V2[vx100 VNI 100]
 V2 --- U2[u2 / 10.0.0.2]
 end
 U1 <-->|veth underlay UDP 4789| U2
 V1 -. static VXLAN tunnel .- V2
```

Static VXLAN implemented; operational BGP EVPN, ESI-LAG and anycast gateway pending.
