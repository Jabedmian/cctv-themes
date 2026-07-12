#!/bin/bash
# Generates brand-inspired dark themes based on aurora-cyan-dark.css template

TEMPLATE="themes/aurora-cyan-dark.css"
OUTDIR="themes"

# Format: "filename|Display Name|primary|hover"
BRANDS=(
    "hikvision-dark|Hikvision Dark|#e60012|#ff4d4d"
    "dahua-dark|Dahua Dark|#005bac|#3b82f6"
    "uniview-dark|Uniview Dark|#f7941d|#fbbf24"
    "ruijie-dark|Ruijie Dark|#0057b7|#2563eb"
    "fanvil-dark|Fanvil Dark|#00a3b4|#22d3ee"
    "grandstream-dark|Grandstream Dark|#f26522|#fb923c"
    "zycoo-dark|Zycoo Dark|#5cb85c|#86efac"
    "yealink-dark|Yealink Dark|#00b74f|#4ade80"
    "avaya-dark|Avaya Dark|#cc0000|#ef4444"
    "cisco-dark|Cisco Dark|#049fd9|#38bdf8"
    "unifi-dark|UniFi Dark|#0559c9|#3b82f6"
    "mikrotik-dark|Mikrotik Dark|#293239|#5b6b78"
    "elv-dark|ELV Homelab Dark|#7cb342|#a3e635"
)

for entry in "${BRANDS[@]}"; do
    IFS='|' read -r fname dname primary hover <<< "$entry"
    sed "s|Aurora Cyan Dark|$dname|; s|#22d3ee|$primary|; s|#67e8f9|$hover|" \
        "$TEMPLATE" > "$OUTDIR/$fname.css"
    echo "✔ Created $fname.css → $dname"
done

echo ""
echo "Done! Total brand themes: ${#BRANDS[@]}"
