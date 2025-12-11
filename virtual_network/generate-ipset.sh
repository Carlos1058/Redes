#!/bin/bash

IPSET_NAME="blocklist"

ipset create $IPSET_NAME hash:ip -exist

for num in $(seq 0 255); do
  IP_RANGE="10.0.${num}.10-10.0.${num}.89"
  ipset add $IPSET_NAME $IP_RANGE -exist
done
