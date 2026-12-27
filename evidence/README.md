# Evidence — Milestone 1: connectivity test (ping)

Date: 2026-12-13. Lab: Oracle VirtualBox on host MACHCREATOR.

| Machine | VM name | Network | IP |
|---|---|---|---|
| Windows 11 | win11 | VirtualBox NAT Network `NatNetwork` | 10.0.2.4 |
| Ubuntu Server 26.04 | lab01-ubuntu | VirtualBox NAT Network `NatNetwork` | 10.0.2.3 |

| Test | Result | Files |
|---|---|---|
| Windows → Ubuntu (`ping 10.0.2.3`) | 4/4 replies, 0% loss | `ping-win11.jpg`, `ping-win11.txt` |
| Ubuntu → Windows (`ping -c 4 10.0.2.4`) | 4/4 replies, 0% loss | `ping-ubuntu.jpg`, `ping-ubuntu.txt` |

Windows blocks incoming ping by default, so we added one inbound rule that allows only ICMPv4 echo requests:

```powershell
New-NetFirewallRule -DisplayName "ICMP-In" -Protocol ICMPv4 -IcmpType 8 -Action Allow
```

**Note:** for Milestone 1 both VMs share one lab network (10.0.2.0/24). The planned split into
Office 10.0.10.0/24 and Warehouse 10.0.20.0/24 with UBU-ROUTER (see `docs/architecture.md`) is the next step.

The `.txt` files are transcribed from the screenshots; the screenshots are the original evidence.

# Evidence — Milestone 2: inventory and onboarding

Date: 2026-12-27. Lab: UTM on Arsen's Mac (ARM), Windows 11 Pro and Ubuntu 26.04 in one network 192.168.64.0/24.
The screenshots are cropped to the output of the scripts.

| What | Files |
|---|---|
| Inventory: one command on Windows, both machines in one CSV | `inventory.csv`, `inventory-run.png` |
| Onboarding, first run: `a.test` with the role `warehouse` is created on Windows and Ubuntu | `onboard-first-run-windows.png`, `onboard-first-run-ubuntu.png` |
| Onboarding, second run: everything "already exists", the warehouse user can not open the office folder | `onboard-second-run.png` |

**Note:** in the first run Ubuntu wrote that `a.test` can NOT open `/srv/jol/warehouse`. The rights were correct, the check was wrong:
`test -r` on Ubuntu 26.04 did not see the extra group of the user. Now the script tries to open the folder with `ls`, see the second run.
