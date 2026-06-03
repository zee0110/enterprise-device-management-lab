# Lab Setup Guide — VirtualBox Windows Domain

Build a small Windows domain to practise the enterprise device management that underpins an EMR rollout. **Run this only in your own isolated lab.**

---

## 1. Prerequisites

- [VirtualBox](https://www.virtualbox.org) (free)
- Windows Server evaluation ISO (180-day eval) and Windows 11 eval/Insider ISO
- ~16GB RAM host recommended (4GB per VM)

## 2. Create the VMs

| VM | OS | RAM | Disk | Purpose |
|---|---|---|---|---|
| VM1 | Windows Server | 4GB | 60GB | Domain Controller + DNS + DHCP + File server |
| VM2 | Windows 11 | 4GB | 50GB | Clinical desktop (SOE) |
| VM3 | Windows 11 | 4GB | 50GB | Workstation on Wheels (SOE) |

Put all three on an **Internal Network** or **Host-only** adapter so they can talk to each other but stay isolated.

## 3. Promote VM1 to a Domain Controller

1. Set a static IP on VM1 (e.g. `10.10.0.10`).
2. Install the **Active Directory Domain Services** role (Server Manager → Add Roles).
3. Promote to a new forest: domain `svhns.health.nsw.gov.au`.
4. Install **DNS** (usually with AD DS) and the **DHCP** role; authorise DHCP and create a scope (e.g. `10.10.0.50–10.10.0.200`).
5. Add the **File Server** role and create a `D:` data disk for shares.

## 4. Provision AD objects (run scripts in order)

From an elevated PowerShell prompt on VM1, in the `scripts/` folder:

```powershell
.\01-create-ous.ps1            # OU structure
.\02-create-groups.ps1         # security groups + AGDLP nesting
.\03-bulk-create-users.ps1     # 240 sample users from data\users.csv
.\04-create-shares-permissions.ps1   # Clinical/Admin shares + NTFS perms
```

## 5. Build & join the Windows 11 SOE VMs

1. Install Windows 11 on VM2/VM3 (this is your **SOE baseline** — add the apps/shortcuts a clinical device needs).
2. Point DNS at VM1's IP.
3. Domain-join to `svhns.health.nsw.gov.au` and move the computer object into the right OU (e.g. `OU=ICU,OU=SVH-DARL,OU=SVHNS,...`).

## 6. Apply & verify Group Policy

1. Create the GPOs from `data/gpo-register.csv` in **Group Policy Management** and link them to the right OUs.
2. On VM2/VM3: `gpupdate /force`, then `gpresult /r` to confirm they applied.
3. Log in as a sample user (e.g. `nurse001`) and verify:
   - USB storage is blocked
   - Clinical drive is mapped, Admin drive is not
   - Desktop shortcuts deployed
   - Session locks after the inactivity timeout

## 7. Validation checklist

- [ ] Domain healthy (`dcdiag`)
- [ ] Users created in correct OUs and groups
- [ ] GPOs apply to the correct OUs
- [ ] Drive mappings differ correctly by role (doctor vs nurse vs admin)
- [ ] Least-privilege confirmed (admin can't reach Clinical, nurse can't reach Admin)

This mirrors the **EUC/SOE build, AD, GPO and access-control** work a Technical Analyst coordinates ahead of an EMR device rollout.
