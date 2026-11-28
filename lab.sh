#!/bin/bash
set -eu
for n in leaf1 leaf2; do ip netns add "$n"; ip -n "$n" link set lo up; done
ip link add u1 type veth peer name u2
ip link set u1 netns leaf1; ip link set u2 netns leaf2
for i in 1 2; do
 j=$((3-i)); n=leaf$i
 ip -n "$n" addr add 10.0.0.$i/24 dev u$i; ip -n "$n" link set u$i up
 ip -n "$n" link add br100 type bridge; ip -n "$n" link set br100 up
 ip -n "$n" link add vx100 type vxlan id 100 local 10.0.0.$i remote 10.0.0.$j dstport 4789 dev u$i
 ip -n "$n" link set vx100 master br100; ip -n "$n" link set vx100 up
 ip -n "$n" addr add 192.168.100.$i/24 dev br100
done
ip netns exec leaf1 ping -c 3 192.168.100.2
