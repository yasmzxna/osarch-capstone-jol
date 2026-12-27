# Jol Logistics — Network Segmentation (Capstone, Variant 6)

**Team:** `jol` (repository: `osarch-capstone-jol`)
**Variant:** 6 — Jol Logistics
**Client:** Marat Zh., director
**Lab:** Windows 11 + Ubuntu Server

## Members and roles

| Member | Role | Owns |
|---|---|---|
| Israilova Yasmina | Team lead, documentation | README, docs/decisions.md, docs/hardware-standard.md, BUILD-LOG.md, evidence |
| Yermakanov Arsen | Network | Ubuntu router, subnets, firewall rules, docs/architecture.md, inventory scripts |
| Maratov Anuar | Endpoints and scripts | Windows 11 setup, onboarding scripts |

## The problem in one paragraph

The network is flat: 8 office staff and 6 shared warehouse PCs (with barcode scanners) are in one network,
so the warehouse can see the accountant's files. The warehouse PCs are old.
Client request: "The warehouse PCs are old — make them work. And the warehouse must not see office files."

## Our plan

- Two subnets: **Office 10.0.10.0/24** and **Warehouse 10.0.20.0/24**.
- An **Ubuntu Server** sits between them and routes traffic. It also filters: warehouse cannot open office files.
- A hardware standard decides which old warehouse PCs stay and which are replaced (see `docs/hardware-standard.md`).

## Repository layout

```
README.md
BUILD-LOG.md who did what, week by week
docs/        architecture.md, decisions.md, hardware-standard.md
scripts/     onboarding, inventory, scheduled job (Bash + PowerShell) — Milestone 2+
runbooks/    step-by-step guides for the client
evidence/    screenshots (ping test)
```

## AI usage

We used Claude (Anthropic) as a helper. The table shows what it did in each file.

| File | What AI did |
|---|---|
| README.md | First draft of structure and text |
| docs/architecture.md | First draft of the network diagram and machine table |
| docs/decisions.md | First draft of decision entries; prices checked by the team |
| docs/hardware-standard.md | Found the prices on Kaspi and Forcecom, proposed the keep-or-replace rule, wrote the first draft |
| docs/decisions.md (D6) | First draft of the entry, prices from Kaspi and Forcecom |
| BUILD-LOG.md | First draft of the table |
| evidence/ | No AI — screenshots taken by the team |
