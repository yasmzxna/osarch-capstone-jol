# Decisions

Format: **Considered · Chose · Why · Cost (KZT)**. Prices are approximate (Kaspi/market, Dec 2026).

## D1 — How to split the network into two subnets

- **Considered:** (a) managed L3 switch / MikroTik router; (b) Ubuntu Server with two network cards as router; (c) keep flat network, only use Windows file permissions.
- **Chose:** (b) Ubuntu Server router.
- **Why:** The client wants routing that the team controls. Ubuntu gives us full control (ip_forward + nftables), uses hardware the client already has, and we can explain every rule. (c) does not stop the warehouse from seeing the office network.
- **Cost:** ~0 KZT for software; second network card ~5 000 KZT. Option (a) would be ~60 000–90 000 KZT. Trade-off: the router is a single point of failure — if it stops, office and warehouse cannot talk.

## D2 — Keep or replace the old warehouse PCs

- **Considered:** (a) replace all 6 with new mini PCs; (b) keep all as they are; (c) keep a PC if it meets a minimum standard after a cheap upgrade, replace it if not.
- **Chose:** (c) upgrade-or-replace rule.
- **Why:** Warehouse PCs only run a browser, label printing and a USB scanner. That needs little power. The usual reason old PCs "feel slow" is an old hard disk (HDD) and low RAM.
  Rule (draft): keep if CPU is 64-bit, it can take **8 GB RAM + SSD**, and has working USB. Otherwise replace.
- **Cost:** upgrade ≈ 15 000 (SSD 256 GB) + 12 000 (8 GB RAM) = **~27 000 KZT per PC**, ~162 000 KZT for 6.
  New mini PC ≈ 180 000 KZT each, ~1 080 000 KZT for 6. Trade-off: upgraded PCs are still old and may fail sooner.

## D3 — The gap: what the warehouse still needs from the office

- **Considered:** (a) block warehouse → office completely; (b) allow warehouse to one office PC share; (c) put a `shipping` share on UBU-ROUTER.
- **Chose:** (c) `shipping` share on UBU-ROUTER (Samba).
- **Why:** Warehouse gets the shipping lists it needs, but has no route to any office PC. One firewall rule stays simple: warehouse → office = drop.
- **Cost:** 0 KZT (Samba is free). Trade-off: office staff must put the lists in the right folder; the router now also stores files.

## D4 — How to create accounts for new employees

- **Considered:** (a) Active Directory domain on Windows Server; (b) local accounts created by a script on Windows and Ubuntu; (c) create every account by hand.
- **Chose:** (b) local accounts + script `onboard.ps1`, which also starts `onboard.sh` on Ubuntu.
- **Why:** The client has 8 office staff and 6 shared warehouse PCs, so a domain is too much for now. The script makes the same groups (`office`, `warehouse`) and folders on both systems, and the warehouse group has no rights on the office folder. It can be run again: if something exists, it writes "already exists" and goes on.
- **Cost:** 0 KZT. A domain needs a Windows Server license and a person who looks after it. Trade-off: local accounts are separate on every PC, so a password must be changed on each one.

## D5 — How to collect the inventory

- **Considered:** (a) check every machine by hand; (b) a PowerShell script that gets the Ubuntu data over SSH; (c) an inventory server such as GLPI.
- **Chose:** (b) `inventory.ps1` + `inventory.sh` over SSH.
- **Why:** One command on Windows makes one CSV with both machines. By hand it is slow and easy to make a mistake. GLPI is free, but it needs its own server and database.
- **Cost:** 0 KZT, SSH is free on both systems. Trade-off: Ubuntu must be on, and SSH asks for the password every time. For now the script covers only our two lab machines.

## D6 — Office PC model and the rule for old warehouse PCs

- **Considered:** (a) Dell OptiPlex 7020: i3-12100, 8 GB RAM, 256 GB SSD, 372 520 KZT; (b) HP ProDesk 2 SFF: i5-14400, 16 GB RAM, 512 GB SSD, 632 780 KZT; (c) HP 290 G4: i3-10100, 8 GB RAM, 1 TB HDD, 263 380 KZT.
- **Chose:** (a) Dell OptiPlex 7020.
- **Why:** The office works with documents, email and accounting, so an i3 is enough. The HP 290 is cheaper, but it has a slow HDD. The ProDesk is faster, but costs 260 260 KZT more.
- **Change to D2:** Windows 10 is no longer supported, so we also check if an old PC can run Windows 11. If it can, we add an SSD and RAM. If it cannot, we install Linux, but only if the scanner and label printer work. Otherwise we replace the PC.
- **Cost:** 372 520 KZT for one office PC. Upgrade of one warehouse PC: 42 516–58 893 KZT (in D2 we expected ~27 000). A new warehouse PC: 269 990 KZT. Trade-off: 8 GB RAM may not be enough later, and warehouse staff must get used to Linux. Prices: Kaspi and Forcecom, 27 Dec 2026.
