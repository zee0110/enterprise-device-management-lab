# Enterprise Device Management Lab — Active Directory, SOE & Group Policy

A hands-on lab that builds the **enterprise identity and device management foundation** an EMR rollout depends on: Active Directory, a Standard Operating Environment (SOE), Group Policy hardening, and role-based shared drives.

Modelled on a St Vincent's Health Network Sydney (SVHNS) style environment preparing for the NSW Health **SDPR (Epic)** EMR.

> Simulation / lab for portfolio purposes. Fictional users and data. Run only in your own isolated VirtualBox lab.

---

## What you build

A small Windows domain in **VirtualBox** (free):

| VM | Role |
|---|---|
| VM1 | Windows Server — Domain Controller (`svhns.health.nsw.gov.au`), DNS, DHCP, file server |
| VM2 | Windows 11 — clinical desktop (SOE), domain-joined |
| VM3 | Windows 11 — Workstation-on-Wheels (SOE), domain-joined |

Then you configure:

- **Active Directory** OU structure mirroring sites and departments
- **Security groups**: `GG-Doctors`, `GG-Nurses`, `GG-Admins`, `GG-AlliedHealths`
- **Users** (240 sample accounts in `data/users.csv`)
- **Group Policy Objects**: USB blocking, password policy, session lock, desktop shortcuts, drive mapping, printer deployment, certificate trust, browser config — see `data/gpo-register.csv`
- **Shared drives** (`Clinical`, `Admin`) with **role-based NTFS permissions** — see `data/shared-drive-permissions.csv`

## Repository contents

```
enterprise-device-management-lab/
├── docs/
│   ├── lab-setup-guide.md        # build the VirtualBox domain step by step
│   ├── ad-ou-design.md           # OU structure, naming, groups strategy
│   └── group-policy-design.md    # each GPO, why it exists, EMR relevance
├── data/
│   ├── users.csv                 # 240 sample staff accounts
│   ├── groups.csv                # security groups & scopes
│   ├── gpo-register.csv          # GPO catalogue
│   └── shared-drive-permissions.csv  # NTFS permission matrix (AGDLP)
└── scripts/
    ├── 01-create-ous.ps1         # create OU structure
    ├── 02-create-groups.ps1      # create security groups
    ├── 03-bulk-create-users.ps1  # import users.csv into AD
    └── 04-create-shares-permissions.ps1  # create shares & apply group permissions
```

## How to run

1. Build the three VMs per `docs/lab-setup-guide.md` and promote VM1 to a Domain Controller.
2. On the DC, run the PowerShell scripts in order (`01` → `04`) from an elevated prompt.
3. Domain-join VM2/VM3, drop them in the right OUs, and confirm GPOs apply (`gpupdate /force`, `gpresult /r`).
4. Log in as a sample user and confirm drive mappings and restrictions match the role.

## Skills demonstrated

- Active Directory design (OUs, groups, **AGDLP** permission model)
- SOE / Windows 11 build and domain join
- Group Policy for **security hardening** (Essential Eight aligned) and standardisation
- PowerShell automation for bulk provisioning
- Role-based access control and least-privilege file shares

---
*Personal portfolio lab. Not affiliated with St Vincent's Health Australia or eHealth NSW.*
