# PulseGrid  
**Distributed Offline Monitoring System – RHEL/Linux**  
© 2025 Henry Addo — All Rights Reserved  

PulseGrid is a lightweight distributed monitoring system for Linux nodes. It collects system health data locally, synchronizes logs to a Hub, and renders a secure offline dashboard for early warning and operational visibility — no cloud required.  

All software design, scripting, architecture, automation, and deployment decisions were engineered by **Henry Addo** using core RHCSA-level administration skills.  

---

## System Architecture (Node → Hub → Dashboard) 

[Linux Nodes] → monitor.sh → Local logs
│
└→ sync-to-hub.sh → Hub
│
└→ pulsegrid-dashboard.sh → Web Dashboard (Apache) 

PulseGrid = monitoring & reporting  
### Repo Structure (Matches Deployment) 
pulsegrid/
├── hub/
│    ├── scripts/
│    │    └── pulsegrid-dashboard.sh
│    └── systemd/
│         ├── pulsegrid-dashboard.service
│         └── pulsegrid-dashboard.timer
└── node/
├── scripts/
│    ├── monitor.sh
│    └── sync-to-hub.sh
└── systemd/
├── pulsegrid-monitor.service
├── pulsegrid-monitor.timer
├── pulsegrid-sync.service
└── pulsegrid-sync.timer  
## Node — Monitoring Automation
Node collects CPU load + future sensor values using `node/scripts/monitor.sh`.  
Automated every minute by `pulsegrid-monitor.service` and `pulsegrid-monitor.timer`.  
Local logs: node/logs/readings.log
            node/logs/alerts.log
## Node → Hub Sync
`node/scripts/sync-to-hub.sh` securely synchronizes logs to the Hub via `rsync`.  
Automation: `pulsegrid-sync.service` and `pulsegrid-sync.timer`.  
Works fully offline and preserves security boundaries.

## Hub — Dashboard Generation
Hub renders a simple dashboard from the latest logs.  
Script: `hub/scripts/pulsegrid-dashboard.sh`  
Output HTML:/var/www/html/pulsegrid.html

Automation: `pulsegrid-dashboard.service` and `pulsegrid-dashboard.timer`.

## Verify End-to-End
Node:
```bash
tail -f node/logs/readings.log
systemctl status pulsegrid-monitor.timer.
Sync:systemctl status pulsegrid-sync.timer
Dashboard (Hub)—http://<hub-ip>/pulsegrid.html
If logs update every minute, then the pipeline is healthy.

Future Roadmap
•	PulseGuard — automated self-healing engine
•	Multi-node aggregation and alert parsing
•	Hardware/environment sensors
•	UI severity badges and auto-refresh

## Skills Demonstrated
Bash scripting • systemd services & timers • rsync sync • Apache dashboard • secure offline architecture • RHCSA-grade Linux operations

> PulseGrid demonstrates practical, production-style Linux automation for secure environments.

## License & Permissions
## 🔒 Intellectual Property Notice

© 2025 Henry Addo — All Rights Reserved  
PulseGrid™ is proprietary and confidential software.  

Viewing and access are permitted **only** for hiring or evaluation purposes.  
Any copying, modification, distribution, or commercial use is strictly prohibited  
without explicit written permission.

For permissions or business inquiries:  
📩 96642476+henryaddo@users.noreply.github.com




