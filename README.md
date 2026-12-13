# PathOfBuilding-PoE2

Lightweight **Lua** DPS, Spirit reservation, and Effective Hit Pool calculator modeled on **Path of Building Community Fork for Path of Exile 2 (`PathOfBuildingCommunity/PathOfBuilding-PoE2`)**—analyzing passive node stat differences, multi-slot jewel swaps, active/support skill gem scaling, and Spirit upkeep budgets cleanly offline.

<p align="center">
<img width="1280" height="704" alt="images1" src="https://github.com/user-attachments/assets/c3aa02e2-568c-4702-86c0-df95de323a5c" />
<img width="1280" height="704" alt="images2" src="https://github.com/user-attachments/assets/6d1aca2f-b744-47d8-8ca6-51b3f00b5609" />


## Spirit Budget & Node-Delta Calculator (Lua)

- **Core Estimator (`src/pob2_calc.lua`)** — computes full hit/cast DPS (`HitDPS`, `CastRate`, `CritMulti`), validates persistent Spirit aura reservation headroom (`Unreserved Spirit`), and flags chaos/elemental resistance caps.
- **Sample Export Spec (`configs/build_export.json`)** — stores Stormweaver / Spark baseline stats alongside Spirit aura reservations and jewel comparisons.
<img width="1280" height="861" alt="images3" src="https://github.com/user-attachments/assets/bbe2a183-010b-4f90-ba91-95ea704292a9" />

```bash
lua src/cli.lua --hit 8071 --cast-rate 3.17 --spirit-total 188 --spirit-used 170 --life 1 --es 4711
```

<p align="center">
<img width="1088" height="1035" alt="images4" src="https://github.com/user-attachments/assets/d860047c-4eaf-457a-8aa6-6afe89a00ca4" />

