# Architecture (v1 — Milestone 1)

## Diagram

```mermaid
flowchart LR
    subgraph OFFICE["Office — 10.0.10.0/24"]
        W11["WIN11-OFFICE<br/>10.0.10.10<br/>Windows 11"]
        OFFPC["8 office PCs<br/>10.0.10.20–.29"]
    end
    subgraph WH["Warehouse — 10.0.20.0/24"]
        WHPC["6 shared warehouse PCs<br/>+ barcode scanners (USB)<br/>10.0.20.20–.25"]
    end
    R["UBU-ROUTER<br/>Ubuntu Server<br/>ens33: 10.0.10.1<br/>ens34: 10.0.20.1<br/>routes + filters"]
    NET(("Internet"))
    W11 --- R
    OFFPC --- R
    WHPC --- R
    R --- NET
```

ASCII version:

```
 Office 10.0.10.0/24                         Warehouse 10.0.20.0/24
 [WIN11-OFFICE 10.0.10.10]                   [WH-PC-01..06 10.0.20.20-25]
 [office PCs 10.0.10.20-29]                    + USB barcode scanners
            |                                            |
        10.0.10.1 ------[ UBU-ROUTER (Ubuntu) ]------ 10.0.20.1
                                   |
                               Internet (NAT)
```

## Machines

| Machine | What it is | Network | IP | Why it exists |
|---|---|---|---|---|
| UBU-ROUTER | Ubuntu Server VM, 2 network cards | Both | 10.0.10.1 and 10.0.20.1 | The only path between office and warehouse. We control routing and firewall here. Also holds the `shipping` share. |
| WIN11-OFFICE | Windows 11 VM | Office | 10.0.10.10 | Represents an office PC (accountant). Holds office files. |
| Office PCs (8) | Staff computers | Office | 10.0.10.20–.29 | Daily office work. |
| WH-PC-01..06 | Old shared PCs + USB scanners | Warehouse | 10.0.20.20–.25 | Scanning goods, printing labels, reading shipping lists. |

Scanners are USB devices on the warehouse PCs, so they do not need their own IP.

## Traffic rules (planned)

| From → To | Allowed? | Why |
|---|---|---|
| Office → Warehouse | Yes | Office staff may need to help or check warehouse PCs |
| Warehouse → Office | **No** | Client requirement: warehouse must not see office files |
| Warehouse → UBU-ROUTER `shipping` share | Yes | The gap: warehouse still needs shipping lists from the office |
| Both → Internet | Yes (NAT on UBU-ROUTER) | Email, updates |

## The gap in the client request

The client said "warehouse must not see office files". But the warehouse still needs **something** from the office:
the daily shipping/order list. If we block everything, the warehouse cannot work.
Solution: the office puts shipping lists into a shared folder on UBU-ROUTER (`\\10.0.20.1\shipping`).
The warehouse reads it there. Warehouse never touches office PCs directly.

## Lab mapping

In the lab we only have two VMs, so: UBU-ROUTER = Ubuntu Server, WIN11-OFFICE = Windows 11.
Warehouse is represented by the router's 10.0.20.1 interface for now. A warehouse VM can be added later.

## Milestone 1 lab state

For Milestone 1 the lab runs in one VirtualBox NAT Network `NatNetwork` 10.0.2.0/24:
win11 = 10.0.2.4, Ubuntu (lab01-ubuntu) = 10.0.2.3. Ping works both ways (see `evidence/`).
The Office 10.0.10.0/24 and Warehouse 10.0.20.0/24 subnets with UBU-ROUTER come in the next milestones.
