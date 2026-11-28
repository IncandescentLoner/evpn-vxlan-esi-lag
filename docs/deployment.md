# Deployment guide

Use Ubuntu ARM64 VM. Install iproute2, iputils-ping and FRR. Run lab.sh to create two namespaces and a static VXLAN overlay. FRR example configs are not loaded by the script. For the target multihoming design use a compatible EVPN implementation, two leaf VTEPs and a dual-homed CE with LACP, consistent ESI and VLAN/VNI mapping.

```bash
sudo apt install -y iproute2 iputils-ping frr
sudo bash lab.sh
sudo ip netns exec leaf1 bridge fdb show
sudo ip netns del leaf1
sudo ip netns del leaf2
```

Record OS, dependency versions and actual results. Run one VM lab at a time on the M1 16 GB Mac.
