# Validation and troubleshooting

Expected checks only; no measured results claimed.

| Scenario | Expected evidence | Verification |
|---|---|---|
| Underlay | Peer IP reachable | sudo ip netns exec leaf1 ping -c 3 10.0.0.2 |
| Overlay | Bridge peer reachable | sudo ip netns exec leaf1 ping -c 3 192.168.100.2 |
| VNI | VNI 100 and UDP 4789 | sudo ip -n leaf1 -d link show vx100 |
| FDB | Learned remote MAC | sudo ip netns exec leaf1 bridge fdb show |

## Troubleshooting

If underlay works but overlay fails, inspect bridge membership, remote VTEP IP, VNI and MTU. Capture UDP 4789 using tcpdump inside the namespace. For future EVPN deployment verify route types 1/2/3/4, DF election, aliasing and split horizon; these are target checks, not results.

## Evidence template

- Date and environment:
- Software versions:
- Command and actual output:
- Pass/fail and reason:
- Remediation and retest:
