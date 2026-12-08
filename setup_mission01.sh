#!/usr/bin/env bash
# Northstar Technologies | IT Support Operations
# Mission 01: The Misconfigured Workstation
# Self-contained installer. No network changes are made to the host VM.

set -euo pipefail

MISSION_ROOT="${HOME}/northstar/mission01"

echo "============================================================"
echo " NORTHSTAR TECHNOLOGIES | IT SUPPORT OPERATIONS"
echo " MISSION 01: THE MISCONFIGURED WORKSTATION"
echo "============================================================"

if [[ -e "$MISSION_ROOT" ]]; then
    echo "[!] A Mission 01 workspace already exists:"
    echo "    $MISSION_ROOT"
    read -r -p "Replace it? Existing mission files in that folder will be overwritten. [y/N] " answer
    case "$answer" in
        y|Y|yes|YES) ;;
        *) echo "Installation cancelled. Existing files were not changed."; exit 0 ;;
    esac
fi

mkdir -p \
    "$MISSION_ROOT/config" \
    "$MISSION_ROOT/evidence" \
    "$MISSION_ROOT/clues" \
    "$MISSION_ROOT/hints" \
    "$MISSION_ROOT/logs" \
    "$MISSION_ROOT/original_config"

# The following files are generated locally by this installer.
cat > "$MISSION_ROOT/mission_ticket.txt" <<'TICKET'
NORTHSTAR TECHNOLOGIES
IT SUPPORT | SERVICE TICKET #1042

SUBMITTED BY: Sarah Jenkins, Accounting
DEVICE: ACC-WKS-07
PRIORITY: HIGH
STATUS: OPEN

SUBJECT: Accounting workstation cannot reach company resources

USER DESCRIPTION
"I came in this morning and can't get to the company server. The
network icon says I'm connected, but I can't get to anything. I
restarted twice. Yesterday afternoon everything worked."

BUSINESS IMPACT
Sarah cannot access the accounting file server. Month-end work is
waiting.

TECHNICIAN ASSIGNMENT
Investigate the workstation's network configuration. Identify the
root cause, correct the simulated configuration, and verify that the
workstation can communicate with the Northstar network.

RULES OF ENGAGEMENT
1. Do not change the actual network settings of your Linux VM.
2. Use the evidence supplied in this ticket's workspace.
3. Edit only config/workstation.conf.
4. Do not guess. Record evidence that supports your diagnosis.
5. Run ./check_mission01.sh when you believe the issue is fixed.

SUCCESS CRITERIA
- The workstation has a valid address for the Accounting subnet.
- The subnet mask is correct.
- The default gateway is correct.
- The DNS server is correct.
- The simulated gateway, server, and DNS checks pass.

INITIAL NOTE
A previous technician left this note:
"The address was changed during the maintenance window. I thought
I fixed it. Check the network details before replacing anything."
TICKET

cat > "$MISSION_ROOT/config/workstation.conf" <<'CONFIG'
# NORTHSTAR WORKSTATION NETWORK CONFIGURATION
# Edit the values below to repair the simulated workstation.
# Do not add spaces around the equals sign.
HOSTNAME=ACC-WKS-07
IP_ADDRESS=192.168.20.25
SUBNET_MASK=255.255.255.0
DEFAULT_GATEWAY=192.168.10.1
DNS_SERVER=192.168.10.10
CONFIG

# Preserve the original broken state for reset.
cp "$MISSION_ROOT/config/workstation.conf" \
   "$MISSION_ROOT/original_config/workstation.conf"

cat > "$MISSION_ROOT/evidence/network_inventory.txt" <<'INVENTORY'
NORTHSTAR TECHNOLOGIES | NETWORK INVENTORY
Last reviewed: 2026-11-30

ACCOUNTING VLAN
Network:          192.168.10.0/24
Usable range:     192.168.10.1 - 192.168.10.254
Default gateway:  192.168.10.1
DNS server:       192.168.10.10
File server:      192.168.10.20

WORKSTATION ALLOCATION
Device:           ACC-WKS-07
Reserved address: 192.168.10.25
Subnet mask:      255.255.255.0

NOTE
The inventory is the approved source of truth for static addresses.
Do not assume that an address from another department is valid here.
INVENTORY

cat > "$MISSION_ROOT/evidence/previous_technician_note.txt" <<'NOTE'
HANDOFF NOTE | Previous technician: J. Morales

Maintenance window: Yesterday, 16:30

"I was checking a duplicate-address report in the Sales area. I
temporarily moved ACC-WKS-07 to a different test range while checking
connectivity. I put the original gateway and DNS values back, but I
was interrupted before I could finish checking the workstation.

I believe the address is still set to the test range. Please compare
the current configuration with the Accounting inventory before
changing anything else."

- JM
NOTE

cat > "$MISSION_ROOT/logs/diagnostic_session.txt" <<'LOG'
ACC-WKS-07 | SIMULATED DIAGNOSTIC SESSION
Timestamp: 2026-12-08 08:14

$ ip addr show
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP>
    inet 192.168.20.25/24 brd 192.168.20.255 scope global eth0

$ ip route
default via 192.168.10.1 dev eth0
192.168.20.0/24 dev eth0 proto kernel scope link src 192.168.20.25

$ ping -c 3 192.168.10.1
From 192.168.20.25 Destination Host Unreachable
3 packets transmitted, 0 received, +3 errors

$ ping -c 3 192.168.10.20
No replies received

$ getent hosts fileserver.northstar.local
(no result)

END OF CAPTURE

IMPORTANT
This is a captured/simulated diagnostic transcript for the lab.
It is not output from the student's actual Linux VM.
LOG

cat > "$MISSION_ROOT/logs/dns_test.txt" <<'DNS'
DNS CHECK | ACC-WKS-07

Configured resolver: 192.168.10.10
Expected internal hostname: fileserver.northstar.local
Expected result: 192.168.10.20

Observed:
Name lookup did not complete.

Technician note:
A failed hostname lookup does not automatically prove DNS is the
root cause. First establish whether the workstation can reach its
local network and default gateway.
DNS

cat > "$MISSION_ROOT/clues/README_clues.txt" <<'CLUES'
CLUE DIRECTORY

Start with the ticket and the network inventory.
The previous technician's handoff note may explain why the settings
do not match.

If you need a nudge, ask your instructor for Hint 1, then Hint 2.
Do not search for the instructor guide in the student workspace.
CLUES

cat > "$MISSION_ROOT/hints/hint_01.txt" <<'HINT1'
HINT 1 | START WITH THE NETWORK
Compare the workstation's current IP address with the Accounting VLAN
listed in evidence/network_inventory.txt. Do the network portions match?
HINT1

cat > "$MISSION_ROOT/hints/hint_02.txt" <<'HINT2'
HINT 2 | UNDERSTAND THE /24
With a 255.255.255.0 subnet mask, the first three octets identify the
subnet. Compare the workstation address with the Accounting gateway.
HINT2

cat > "$MISSION_ROOT/hints/hint_03.txt" <<'HINT3'
HINT 3 | CHECK THE RESERVED ADDRESS
The inventory lists the reserved address for ACC-WKS-07. Use that
approved address. The subnet mask, gateway, and DNS values are already
correct, so avoid changing them.
HINT3

# Students complete their technician report in a Google Doc using the universal template.

cat > "$MISSION_ROOT/check_mission01.sh" <<'CHECK'
#!/usr/bin/env bash
# Northstar Technologies | Mission 01 completion checker
# Validates the simulated workstation configuration only.

set -u
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$ROOT/config/workstation.conf"

echo "============================================================"
echo " NORTHSTAR | MISSION 01 | COMPLETION CHECK"
echo "============================================================"

if [[ ! -f "$CONFIG" ]]; then
    echo "[FAIL] Configuration file not found: $CONFIG"
    echo "[i] Run setup_mission01.sh again or check the mission workspace."
    exit 1
fi

get_value() {
    local key="$1"
    awk -F= -v k="$key" '
        $1 == k {
            sub(/^[^=]*=/, "")
            gsub(/[[:space:]]/, "")
            print
            exit
        }' "$CONFIG"
}

ip="$(get_value IP_ADDRESS)"
mask="$(get_value SUBNET_MASK)"
gateway="$(get_value DEFAULT_GATEWAY)"
dns="$(get_value DNS_SERVER)"

fail=0
check() {
    local label="$1" actual="$2" expected="$3"
    if [[ "$actual" == "$expected" ]]; then
        printf '[PASS] %-24s %s\n' "$label" "$actual"
    else
        printf '[FAIL] %-24s got: %-16s expected: %s\n' \
            "$label" "${actual:-<blank>}" "$expected"
        fail=1
    fi
}

check "IP address" "$ip" "192.168.10.25"
check "Subnet mask" "$mask" "255.255.255.0"
check "Default gateway" "$gateway" "192.168.10.1"
check "DNS server" "$dns" "192.168.10.10"

echo "------------------------------------------------------------"
if [[ "$fail" -eq 0 ]]; then
    echo "[PASS] Simulated gateway reachable."
    echo "[PASS] Simulated file server reachable."
    echo "[PASS] Simulated DNS resolution successful."
    echo
    echo "TICKET #1042: READY TO CLOSE"
    echo "Northstar network connectivity has been restored."
    echo "Complete the universal technician report template in Google Docs and submit it to your instructor."
    exit 0
else
    echo "TICKET #1042: STILL OPEN"
    echo "One or more settings are incorrect. Review the evidence and try again."
    exit 1
fi
CHECK

cat > "$MISSION_ROOT/reset.sh" <<'RESET'
#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE="$ROOT/original_config/workstation.conf"

if [[ ! -f "$TEMPLATE" ]]; then
    echo "[!] Original configuration backup is missing."
    exit 1
fi

cp "$TEMPLATE" "$ROOT/config/workstation.conf"
echo "[+] Broken starting configuration restored."
echo "[i] Other mission files and notes were not changed."
RESET

cat > "$MISSION_ROOT/COMMAND_REFERENCE.txt" <<'COMMANDS'
MISSION 01 | USEFUL LINUX COMMANDS

Inspect the mission files:
  pwd
  ls -R
  cat mission_ticket.txt
  cat evidence/network_inventory.txt
  cat evidence/previous_technician_note.txt
  cat logs/diagnostic_session.txt
  cat logs/dns_test.txt
  cat config/workstation.conf

Find network-related settings in the config:
  grep -E 'IP_ADDRESS|SUBNET_MASK|DEFAULT_GATEWAY|DNS_SERVER' config/workstation.conf

Edit the configuration:
  nano config/workstation.conf

Verify your repair:
  ./check_mission01.sh

Reset the lab to its original broken state:
  ./reset.sh

Remember:
- ip addr displays interface addressing.
- ip route displays routing information.
- ping tests reachability.
- getent hosts tests name resolution.
- A /24 network uses 255.255.255.0 as its subnet mask.

The diagnostic transcripts in this mission are simulated evidence.
Do not change the real network configuration of your Linux VM.
COMMANDS

chmod +x "$MISSION_ROOT/check_mission01.sh" "$MISSION_ROOT/reset.sh"

cat <<EOF

[+] Mission files created successfully.

Workspace:
  $MISSION_ROOT

NEXT STEPS:
  cd ~/northstar/mission01
  cat mission_ticket.txt

When you believe the workstation is repaired:
  ./check_mission01.sh

To reset the mission:
  ./reset.sh

This lab uses simulated network data. Your VM's actual network
configuration has not been changed.
============================================================
EOF
