#!/bin/bash

HUB_NODE="/data/pulsegrid/nodes"
FEED="/var/www/html/pulsegrid.html"

{
	echo "<html><head><meta http-equiv='refresh' content='30'>"
	echo "<title>PulseGrid</title></head><body>"
	echo "<h1>=====PULSEGRID-ALERTS=====</h1><p>updated:$(date)</p>"
	echo "<table border=1 Cellpadding=6><tr><th>Node</th><th>Alerts</th></tr>"
	for NODEDIR in $HUB_NODE/*; do
		[ -d "$NODEDIR" ] || continue
		NODE=$(basename "$NODEDIR") 
	        COUNT=$([ -f "$NODEDIR"/alerts.log ] && wc -l < "$NODEDIR"/alerts.log || echo 0	)
		echo "<tr><td>$NODE</td><td>$COUNT</td></tr>"
	done 	
	echo "</table></body></html>"
} > "$FEED"	
