# Hardware standard — Jol Logistics

All prices are in KZT, for Almaty, checked on **27 Dec 2026**. Prices change, so check the link again before buying.

## 1. What we buy for each role

| Role | Model | CPU | RAM | Disk | OS | Price (KZT) | Shop | Date |
|---|---|---|---|---|---|---|---|---|
| Office PC | Dell OptiPlex Tower 7020 (210-BLDK_2) | Core i3-12100 | 8 GB | 256 GB SSD | Windows 11 Pro | 372 520 | [Forcecom](https://forcecom.kz/catalog/desktops/model/512567/) | 27 Dec 2026 |
| Warehouse PC, new | Beelink Mini S12 Pro | Intel N100 | 16 GB | 500 GB SSD | Windows 11 Pro | 269 990 | [Kaspi](https://kaspi.kz/shop/p/beelink-mini-s12-pro-seryi-117624939/?c=750000000) | 27 Dec 2026 |
| Server / router | A PC the client already has + second network card TP-Link TG-3468 V4 | — | — | — | Ubuntu Server | 9 885 | [Kaspi](https://kaspi.kz/shop/p/tp-link-tg-3468-v4-100733965/?c=750000000) | 27 Dec 2026 |

If the client has no spare PC for the server, we use the same Dell as for the office.
We do not replace working office PCs. The office model is for the next purchase.

## 2. Parts to upgrade an old warehouse PC

| Part | Model | Price (KZT) | Shop | Date |
|---|---|---|---|---|
| SSD 240 GB, SATA | Kingston A400 | 28 993 | [Kaspi](https://kaspi.kz/shop/p/ssd-kingston-sa400s37-240-gb-6800658/?c=750000000) | 27 Dec 2026 |
| RAM 8 GB DDR4 | Samsung M378A1K43DB2-CTD | 29 900 | [Kaspi](https://kaspi.kz/shop/p/samsung-m378a1k43db2-ctd-8-gb-105386680/?c=750000000) | 27 Dec 2026 |
| RAM 8 GB DDR3 | Netac Basic PC3-1600 | 13 523 | [Kaspi](https://kaspi.kz/shop/p/netac-ddr3-basic-pc3-1600-8gb-101181601/?c=750000000) | 27 Dec 2026 |

## 3. Keep or replace an old warehouse PC

Windows 10 support ended on 14 October 2025. Windows 11 needs TPM 2.0 and a supported CPU
(for Intel Core: 8th generation or newer). So we check the CPU first, not only the RAM and the disk.

| Old PC | Decision | Cost per PC (KZT) |
|---|---|---|
| Supported by Windows 11 | **Keep.** Add SSD + 8 GB DDR4, install Windows 11 | 28 993 + 29 900 = **58 893** |
| Not supported by Windows 11, but 64-bit and takes 8 GB RAM | **Keep with Linux**, if the scanner and label printer work on it. Add SSD + 8 GB DDR3 | 28 993 + 13 523 = **42 516** |
| 32-bit, broken USB, or the printer does not work on Linux | **Replace** with the Beelink | **269 990** |

Warehouse work is a browser, label printing and a USB scanner, so an upgraded PC is enough.

## 4. Cost for all 6 warehouse PCs

| Plan | Total (KZT) |
|---|---|
| All 6 stay on Windows 11 | 353 358 |
| All 6 stay on Linux | 255 096 |
| All 6 replaced | 1 619 940 |

We do not know the exact models of the old PCs yet. The inventory script shows the CPU, RAM and disk,
and then we apply the rule to each PC.

## Sources

- [Windows 11 requirements](https://www.microsoft.com/en-us/windows/windows-11-specifications)
- [Windows 11 supported Intel processors](https://learn.microsoft.com/en-us/windows-hardware/design/minimum/supported/windows-11-supported-intel-processors)
