# EVPN VXLAN foundation

Reconstructed portfolio lab; not original employer or university code. Use a disposable Ubuntu ARM64 VM.

```sh
sudo apt install -y iproute2 iputils-ping frr
sudo bash lab.sh
sudo ip netns exec leaf1 bridge fdb show
sudo ip netns del leaf1
sudo ip netns del leaf2
```

Static VXLAN data-plane demonstration with illustrative FRR EVPN configurations (not applied by the script). Full ESI-LAG requires dual-homed CE, Linux bonding, Ethernet segment configuration, DF election and failure validation. These are not implemented. Runtime validation pending; do not claim all-active redundancy.
