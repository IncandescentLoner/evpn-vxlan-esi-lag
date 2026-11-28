# EVPN VXLAN and ESI-LAG Lab

Reconstructed educational portfolio project; not original employer or university code.

## Architecture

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

## Quick start

```bash
sudo apt install -y iproute2 iputils-ping frr
sudo bash lab.sh
sudo ip netns exec leaf1 bridge fdb show
sudo ip netns del leaf1
sudo ip netns del leaf2
```

## Engineering documentation

- [Architecture](docs/architecture.md)
- [Detailed deployment guide](docs/deployment.md)
- [Validation and troubleshooting](docs/validation.md)

## Implementation status

Static VXLAN implemented; operational BGP EVPN, ESI-LAG and anycast gateway pending.

Use only authorized lab environments. No production or measured performance claims.
