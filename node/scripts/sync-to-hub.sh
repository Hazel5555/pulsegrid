#!/bin/bash

#send node logs to pulsegrid Hub 
HUB_IP="192.168.1.93"
DEST="root@${HUB_IP}:/data/pulsegrid/nodes/$(hostname)"
#securely rsync transfer
/usr/bin/rsync -az --delete -e "/usr/bin/ssh -i /root/.ssh/id_ed25519 -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null" /opt/pulsegrid/log/ "$DEST" 

