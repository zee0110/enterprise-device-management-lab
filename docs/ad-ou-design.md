# Active Directory & OU Design

## Naming convention
- **Domain:** `svhns.health.nsw.gov.au`
- **Device hostname:** `SITE-DEPT-####` (e.g. `SVH-ICU-0042`)
- **User SamAccountName:** role + sequence (e.g. `nurse001`, `doctor012`)
- **Security groups:** `GG-` (global, role) and `DL-` (domain local, resource)

## OU structure
```
DC=svhns,DC=health,DC=nsw
└── OU=SVHNS
    ├── OU=Groups          (security groups)
    ├── OU=Devices         (computer accounts, WoWs)
    ├── OU=SVH-DARL
    │   ├── OU=ED  OU=ICU  OU=CARD  OU=ONC  OU=PHAR  OU=RAD  OU=PADM  OU=HIM
    ├── OU=SHHS-DARL
    │   ├── OU=PALL  OU=REHAB
    └── OU=SJH-AUB
        └── OU=AGED
```

OUs are split by **site then department** so GPOs and delegation can be targeted precisely (e.g. a theatre session-lock exception, or printer deployment for one ward).

## Group strategy — AGDLP
**A**ccounts → **G**lobal groups → **D**omain **L**ocal groups → **P**ermissions.

| Global (role) | Domain local (resource) | Permission |
|---|---|---|
| GG-Doctors, GG-Nurses | DL-Clinical-Share-RW | Modify on Clinical |
| GG-AlliedHealths | DL-Clinical-Share-RO | Read on Clinical |
| GG-Admins | DL-Admin-Share-RW | Modify on Admin |

This keeps permissions maintainable: change a person's role group, not individual ACLs.

See `../data/users.csv` and `../data/groups.csv`.
