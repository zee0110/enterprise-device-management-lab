# Group Policy Design

Each GPO standardises and secures the SOE ahead of the EMR rollout. Full catalogue in `../data/gpo-register.csv`.

| GPO | Why it matters for EMR |
|---|---|
| GPO-Sec-Baseline | Aligns devices to the Essential Eight / NSW Health cyber baseline before they touch SDPR |
| GPO-USB-Block | Prevents data exfiltration; medical peripherals added via exception list |
| GPO-Password-Policy | Strong credentials protecting clinical access |
| GPO-Session-Lock | Auto-locks idle clinical devices; theatre exception to avoid disrupting procedures |
| GPO-Desktop-Shortcuts | Pushes the SDPR client and clinical apps so every device looks the same |
| GPO-Drive-Mapping | Maps Clinical/Admin shares by group membership (least privilege) |
| GPO-Printer-Deploy | Deploys the correct department printers by OU |
| GPO-Power-Plan | Keeps clinical PCs/WoWs always-on for bedside use |
| GPO-Edge-Config | Trusted sites and proxy for the SDPR (AWS) endpoints |
| GPO-Cert-Trust | Pushes NSWH certificates so SDPR loads without warnings |

## Testing GPOs
1. Link GPO to a **test OU** first.
2. `gpupdate /force` then `gpresult /r` / `rsop.msc` to confirm.
3. Validate behaviour as an end user before linking to production OUs.
4. Document exceptions (e.g. theatre session lock, dictation footswitch USB allow).
