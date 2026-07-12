#!/bin/bash
# CCTV-Themes for Proxmox VE - Installer
# https://github.com/YOUR_USERNAME/cctv-themes

set -e

REPO_NAME="cctv-themes"
THEME_DIR="/usr/share/pve-manager/cctv-themes"
INDEX_TPL="/usr/share/pve-manager/index.html.tpl"
PROXMOXLIB_JS="/usr/share/javascript/proxmox-widget-toolkit/proxmoxlib.js"
BACKUP_DIR="/root/.cctv-themes-backup"

# Colors
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; NC='\033[0m'

print_banner() {
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║      CCTV-Themes Collection for Proxmox VE                   ║"
    echo "║      Hikvision • Dahua • Cisco • UniFi • Aurora & more       ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

check_root() {
    if [ "$EUID" -ne 0 ]; then
        echo -e "${RED}✗ Please run as root${NC}"
        exit 1
    fi
}

check_proxmox() {
    if [ ! -f "$INDEX_TPL" ]; then
        echo -e "${RED}✗ Proxmox VE not detected at $INDEX_TPL${NC}"
        exit 1
    fi
    PVE_VERSION=$(pveversion 2>/dev/null | head -1 || echo "unknown")
    echo -e "${GREEN}✔ Detected: $PVE_VERSION${NC}"
}

backup_files() {
    mkdir -p "$BACKUP_DIR"
    [ ! -f "$BACKUP_DIR/index.html.tpl.orig" ] && cp "$INDEX_TPL" "$BACKUP_DIR/index.html.tpl.orig"
    [ ! -f "$BACKUP_DIR/proxmoxlib.js.orig" ] && cp "$PROXMOXLIB_JS" "$BACKUP_DIR/proxmoxlib.js.orig"
    echo -e "${GREEN}✔ Original files backed up to $BACKUP_DIR${NC}"
}

install_themes() {
    print_banner
    check_root
    check_proxmox
    backup_files

    echo -e "${CYAN}→ Installing themes...${NC}"
    mkdir -p "$THEME_DIR"
    cp themes/*.css "$THEME_DIR/"
    chmod 644 "$THEME_DIR"/*.css

    COUNT=$(ls -1 "$THEME_DIR"/*.css | wc -l)
    echo -e "${GREEN}✔ Copied $COUNT theme files to $THEME_DIR${NC}"

    # Inject <link> tags into index.html.tpl before </head>
    if ! grep -q "cctv-themes-marker" "$INDEX_TPL"; then
        echo -e "${CYAN}→ Patching index.html.tpl${NC}"
        LINKS="<!-- cctv-themes-marker START -->\n"
        for css in "$THEME_DIR"/*.css; do
            name=$(basename "$css")
            LINKS+="<link rel=\"stylesheet\" href=\"/pve2/cctv-themes/$name\" class=\"cctv-theme\" disabled>\n"
        done
        LINKS+="<!-- cctv-themes-marker END -->"
        sed -i "s|</head>|${LINKS}\n</head>|" "$INDEX_TPL"
        echo -e "${GREEN}✔ index.html.tpl patched${NC}"
    else
        echo -e "${YELLOW}⚠ index.html.tpl already patched, skipping${NC}"
    fi

    # Register themes in native Color Theme dropdown
    if ! grep -q "cctv-themes-js-marker" "$PROXMOXLIB_JS"; then
        echo -e "${CYAN}→ Registering themes in Color Theme menu${NC}"
        # Build theme_map entries
        ENTRIES=""
        for css in "$THEME_DIR"/*.css; do
            display=$(head -1 "$css" | sed 's|/\*!||; s|\*/||' | xargs)
            key=$(basename "$css" .css)
            ENTRIES+="\"$key\": \"$display\",\\n\\t\\t"
        done
        # Inject after "theme_map: {"
        sed -i "s|theme_map: {|theme_map: {\\n\\t\\t/* cctv-themes-js-marker */\\n\\t\\t${ENTRIES}|" "$PROXMOXLIB_JS"
        echo -e "${GREEN}✔ Themes registered${NC}"
    else
        echo -e "${YELLOW}⚠ proxmoxlib.js already patched, skipping${NC}"
    fi

    systemctl restart pveproxy
    echo -e "${GREEN}✔ pveproxy restarted${NC}"

    echo ""
    echo -e "${GREEN}════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}  Installation complete!${NC}"
    echo -e "${GREEN}════════════════════════════════════════════════════${NC}"
    echo ""
    echo -e "  1. Clear your browser cache (Ctrl+Shift+Del)"
    echo -e "  2. Reload Proxmox Web UI"
    echo -e "  3. Top-right: username → ${CYAN}Color Theme${NC}"
    echo -e "  4. Pick your favorite: Hikvision, Dahua, Aurora..."
    echo ""
}

uninstall_themes() {
    print_banner
    check_root
    echo -e "${CYAN}→ Uninstalling...${NC}"

    if [ -f "$BACKUP_DIR/index.html.tpl.orig" ]; then
        cp "$BACKUP_DIR/index.html.tpl.orig" "$INDEX_TPL"
        echo -e "${GREEN}✔ index.html.tpl restored${NC}"
    fi
    if [ -f "$BACKUP_DIR/proxmoxlib.js.orig" ]; then
        cp "$BACKUP_DIR/proxmoxlib.js.orig" "$PROXMOXLIB_JS"
        echo -e "${GREEN}✔ proxmoxlib.js restored${NC}"
    fi
    rm -rf "$THEME_DIR"
    echo -e "${GREEN}✔ Theme files removed${NC}"

    systemctl restart pveproxy
    echo -e "${GREEN}✔ pveproxy restarted${NC}"
    echo -e "${GREEN}Uninstallation complete.${NC}"
}

case "${1:-}" in
    install)   install_themes ;;
    uninstall) uninstall_themes ;;
    update)    install_themes ;;
    *)
        print_banner
        echo "Usage: $0 {install|uninstall|update}"
        echo ""
        echo "  install    Install all themes"
        echo "  uninstall  Remove all themes and restore originals"
        echo "  update     Reinstall (use after Proxmox updates)"
        exit 1
        ;;
esac
