#!/bin/bash
TEMPLATE="themes/aurora-cyan-light.css"
OUTDIR="themes"

BRANDS=(
    "hikvision-light|Hikvision Light|#0891b2|#c8102e|#a50d24"
    "dahua-light|Dahua Light|#0891b2|#005bac|#003d7a"
    "uniview-light|Uniview Light|#0891b2|#d97706|#b45309"
    "cisco-light|Cisco Light|#0891b2|#049fd9|#0284c7"
    "unifi-light|UniFi Light|#0891b2|#0559c9|#1e40af"
    "elv-light|ELV Homelab Light|#0891b2|#65a30d|#4d7c0f"
)

for entry in "${BRANDS[@]}"; do
    IFS='|' read -r fname dname old_primary primary hover <<< "$entry"
    sed "s|Aurora Cyan Light|$dname|; s|$old_primary|$primary|; s|#0e7490|$hover|" \
        "$TEMPLATE" > "$OUTDIR/$fname.css"
    echo "✔ Created $fname.css → $dname"
done
