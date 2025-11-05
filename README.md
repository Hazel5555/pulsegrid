# PulseGrid™  
**Distributed Offline Monitoring System – RHEL/Linux**  
© 2025 Henry Addo — All Rights Reserved  

PulseGrid is a lightweight and secure distributed monitoring system for Linux fleets.  
It collects system health data locally, synchronizes logs to a Hub, and renders an offline dashboard for early warning — **no cloud dependency, no external attack surface**.

Designed, engineered, and automated entirely by **Henry Addo** using RHCSA-grade Linux administration skills.

---

## 🚨 Why PulseGrid Exists (Mission-Driven)

Critical operations cannot rely on the cloud.

PulseGrid was built to function in:

- Hospitals with isolated networks  
- Secure industrial / government environments  
- Emergency response operations  
- Remote or offline locations  

> *If the Internet dies, your monitoring must not.*  
> PulseGrid keeps watching — even when cloud services fail.

This is real infrastructure resilience.

---

## ✅ Key Features

| Feature | Benefit |
|--------|---------|
| Local monitoring (CPU, future sensors) | Works in air-gapped environments |
| Offline log synchronization | Secure LAN only — no data leaves the site |
| Automated reporting & dashboard | Full visibility without manual checks |
| Node → Hub distributed design | Multi-machine monitoring |
| Apache static visualization | Lightweight and reliable |
| SELinux-compliant | Secure by default |

---

## 🧩 System Architecture (Node → Hub → Dashboard)
+——————+             +———————+             +———————––+
|  Linux Node(s)   | –rsync–>  |   PulseGrid Hub     | –serve–>  | Offline Web Dashboard   |
| monitor.sh       |             | dashboard.sh        |             | (Apache)                |
+——————+             +———————+             +———————––+
Logs local                   Latest logs cached                  /var/www/html/pulsegrid.html

PulseGrid = **Monitoring + Sync + Reporting**

---

## 📂 Repository Structure
pulsegrid/
├── hub/
│   ├── scripts/
│   │   └── pulsegrid-dashboard.sh
│   └── systemd/
│       ├── pulsegrid-dashboard.service
│       └── pulsegrid-dashboard.timer
└── node/
├── scripts/
│   ├── monitor.sh
│   └── sync-to-hub.sh
└── systemd/
├── pulsegrid-monitor.service
├── pulsegrid-monitor.timer
├── pulsegrid-sync.service
└── pulsegrid-sync.timer

---

## 🧠 Node Monitoring

`node/scripts/monitor.sh` collects health data (CPU load + future metrics)

Automation:
- `pulsegrid-monitor.timer` → runs script every minute  
- Logs saved locally:
  - `node/logs/readings.log`
  - `node/logs/alerts.log`

---

## 🔁 Node → Hub Secure Sync

`node/scripts/sync-to-hub.sh` pushes logs to Hub over rsync

Automation:
- `pulsegrid-sync.timer` → every minute  
- Fully offline and secure  

---

## 🖥 Hub Dashboard Generation

`hub/scripts/pulsegrid-dashboard.sh` builds a static dashboard:
/var/www/html/pulsegrid.html

Automated via:
- `pulsegrid-dashboard.timer`

---

## 🔥 Systemd Automation — Quick Setup

### On Node
```bash
sudo cp node/systemd/*.service /etc/systemd/system/
sudo cp node/systemd/*.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now pulsegrid-monitor.timer pulsegrid-sync.timer

On Hub:
sudo cp hub/systemd/*.service /etc/systemd/system/
sudo cp hub/systemd/*.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now pulsegrid-dashboard.timer


### Health Verification
On Node:
tail -f node/logs/readings.log
systemctl status pulsegrid-monitor.timer
systemctl status pulsegrid-sync.timer

On Hub:
http://<hub-ip>/pulsegrid.html

### Real Demonstration Outputs
Node VM logs:
2025-11-04 21:05:01 CPU: 09%
2025-11-04 21:06:01 CPU: 11%

System status:
Active: active (waiting)

Dashboard file:
-rw-r--r-- 1 root root 1447 Nov  4 21:06 /var/www/html/pulsegrid.html

### Roadmap

| Feature                                      | Status           |
|----------------------------------------------|------------------|
| Multi-node aggregation                       | Planned          |
| Severity indicators on dashboard (badges)    | In Progress      |
| Additional monitoring metrics (Memory, Disk) | Planned          |
| Environmental / hardware sensors             | Research         |
| Authentication & Basic Access Control        | Future Version   |

### Skills Demonstrated
•  Bash scripting
•  Systemd automation
•  Rsync secure transfer
•  Apache static web hosting
•  SELinux context debugging
•  Production-style ops workflows
•  RHCSA-aligned engineering

Built to prove real Linux automation capability

✅ Bash scripting
✅ Systemd automation
✅ Rsync secure transfer
✅ Apache static web hosting
✅ SELinux context debugging
✅ Production-style ops workflows
✅ RHCSA-aligned engineering

Built to prove real Linux automation capability

🔒 Intellectual Property Notice

© 2025 Henry Addo — All Rights Reserved
PulseGrid™ is proprietary and confidential software.

Viewing is permitted only for professional evaluation.

Any copying, modification, or commercial use
is strictly prohibited without written permission.

📩 









