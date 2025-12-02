#!/bin/bash
Black='\033[1;30m'        # Black
Red='\033[1;31m'          # Red
Green='\033[1;32m'        # Green
Yellow='\033[1;33m'       # Yellow
Blue='\033[1;34m'         # Blue
Purple='\033[1;35m'       # Purple
Cyan='\033[1;36m'         # Cyan
White='\033[1;37m'        # White
NC='\033[0m'
blue='\033[0;34m'
white='\033[0;37m'
lred='\033[0;31m'
brown='\033[0;33m'

logo () {
echo -e "\033[1;31m \t

\t      █████╗ ██████╗ ██╗   ██╗ █████╗ ███╗   ██╗ ██████╗███████╗██████╗ 
\t     ██╔══██╗██╔══██╗██║   ██║██╔══██╗████╗  ██║██╔════╝██╔════╝██╔══██╗
\t     ███████║██║  ██║██║   ██║███████║██╔██╗ ██║██║     █████╗  ██║  ██║
\t     ██╔══██║██║  ██║╚██╗ ██╔╝██╔══██║██║╚██╗██║██║     ██╔══╝  ██║  ██║
\t     ██║  ██║██████╔╝ ╚████╔╝ ██║  ██║██║ ╚████║╚██████╗███████╗██████╔╝
\t     ╚═╝  ╚═╝╚═════╝   ╚═══╝  ╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝╚══════╝╚═════╝


\t             ██████╗ ███████╗ ██████╗ ██████╗ ███╗   ██╗
\t             ██╔══██╗██╔════╝██╔════╝██╔═══██╗████╗  ██║
\t             ██████╔╝█████╗  ██║     ██║   ██║██╔██╗ ██║        ${White}by: bughunter.gopi@gmail.com${Red}
\t             ██╔══██╗██╔══╝  ██║     ██║   ██║██║╚██╗██║
\t             ██║  ██║███████╗╚██████╗╚██████╔╝██║ ╚████║
\t             ╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝
";
}
actions () {
    echo -e "${Purple}[~] Available Actions to perform are:"
    echo ""

    printf "${Cyan}%-20s %-20s %-20s\n" "[1]  IPlookup" "[6]  DNSlookup" "[11] http fingerprint"
    printf "${Cyan}%-20s %-20s %-20s\n" "[2]  Ping" "[7]  Nmap" "[12] WAF Detection"
    printf "${Cyan}%-20s %-20s %-20s\n" "[3]  Whois" "[8]  Subdomains" "[13] SSL/TLS cert info"
    printf "${Cyan}%-20s %-20s ${Yellow}%-20s\n" "[4]  GeoIP" "[9]  Gobuster" "[14] All of the Above"
    printf "${Cyan}%-20s %-20s ${Red}%-20s\n" "[5]  Traceroute" "[10] http header" "[Q]  Exit"
}
input () {
        echo -ne "${Green}[#] Enter Hostname: ${White}"
	read hostname;
}
iplookup() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+          ${Yellow}[${Green}IPLOOKUP${Yellow}]${Blue}            +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
      echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
      return 1
    fi

    # call real nslookup binary
    if command -v nslookup >/dev/null 2>&1; then
        /usr/bin/env nslookup "$hostname" | grep -E "Name:|Address:"
    else
        echo "[!] nslookup command not found. Install it: sudo apt install dnsutils"
        return 1
    fi
}
ping() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+            ${Yellow}[${Green}PING${Yellow}]${Blue}              +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
      echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
      return 1
    fi

    # call real ping binary
    if command -v ping >/dev/null 2>&1; then
        /usr/bin/env ping -c 4 "$hostname" | grep -E "PING|bytes from|packet loss|time"
    else
        echo "[!] ping command not found. Install it: sudo apt install iputils-ping"
        return 1
    fi
}
whois() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+            ${Yellow}[${Green}Whois${Yellow}]${Blue}             +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
      echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
      return 1
    fi

    # call real whois binary and filter only important lines
    if command -v whois >/dev/null 2>&1; then
        /usr/bin/env whois "$hostname" | grep -E "^(Domain Name:|Registry Domain ID:|Registrar WHOIS Server:|Registrar URL:|Updated Date:|Creation Date:|Registry Expiry Date:|Registrar:|Registrar IANA ID:|Registrar Abuse Contact Email:|Registrar Abuse Contact Phone:|Domain Status:|Name Server:|DNSSEC:)"
    else
        echo "[!] whois command not found. Install it: sudo apt install whois"
        return 1
    fi
}
geoip () {
        #input
        #echo -e "${Red}------------------------------------${white}"
        echo
        echo -e "${Red}+--------------------------------+${White}"
        echo -e "${Red}+            ${Yellow}[${Green}GeoIP${Yellow}]${Red}             +${White}"
        echo -e "${Red}+--------------------------------+${White}"

        curl https://api.hackertarget.com/geoip/?q=$hostname --connect-timeout 15

        echo

}
traceroute() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+        ${Yellow}[${Green}TRACEROUTE${Yellow}]${Blue}            +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
      echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
      return 1
    fi

    # call real traceroute binary
    if command -v traceroute >/dev/null 2>&1; then
        /usr/bin/env traceroute "$hostname" | head -n 20
    else
        echo "[!] traceroute command not found. Install it: sudo apt install traceroute"
        return 1
    fi
}
dnslookup() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+     ${Yellow}[${Green}DNS RECORDS (dig)${Yellow}]${Blue}        +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
      echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
      return 1
    fi

    # resolver (optional) — override by exporting RESOLVER or setting resolver variable before calling
    resolver="${resolver:-${RESOLVER:-1.1.1.1}}"

    # check dig binary
    if ! command -v dig >/dev/null 2>&1; then
        echo "[!] dig command not found. Install it: sudo apt install dnsutils"
        return 1
    fi

    # record types to query
    types="A AAAA MX NS TXT SOA CNAME"

    echo -e "\n${Yellow}[~] Querying DNS records for ${hostname} using resolver ${resolver}${White}"

    for t in $types; do
        echo -e "\n=== $t ==="
        out=$(/usr/bin/env dig "@${resolver}" +noall +answer "${hostname}" "${t}")
        if [ -z "$out" ]; then
            echo "[!] No $t records found (or no answer from ${resolver})"
        else
            echo "$out"
        fi
    done

    return 0
}
nmap() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+         ${Yellow}[${Green}NMAP -sC -sV${Yellow}]${Blue}        +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
      echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
      return 1
    fi

    # check if nmap is installed
    if ! command -v nmap >/dev/null 2>&1; then
        echo "[!] nmap command not found. Install it: sudo apt install nmap"
        return 1
    fi

    echo -e "\n${Yellow}[~] Running: nmap -sC -sV ${hostname}${White}\n"

    # run nmap and capture output in-memory (no file)
    output=$(/usr/bin/env nmap -sC -sV "$hostname" 2>&1)
    rc=$?

    # print raw nmap output
    echo "$output"

    # If nmap failed, return the same exit code
    if [ $rc -ne 0 ]; then
        echo -e "\n[!] nmap exited with code ${rc}."
        return $rc
    fi

    # show a concise summary: PORT header + open ports with service/version lines
    echo -e "\n${Green}[+] Summary (open ports & services):${White}"
    echo "$output" | grep -E "^PORT|/tcp|/udp|open" | sed '/^$/d' || true

    # optionally show Service Info and host details (if present)
    echo -e "\n${Green}[+] Host / Service Info (if available):${White}"
    echo "$output" | grep -E "^Service Info:|^OS:|^Aggressive OS guesses:|^Device type:" || true

    return 0
}
subdomains() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+          ${Yellow}[${Green}SUB-DOMAINS${Yellow}]${Blue}         +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
      echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
      return 1
    fi

    # check if subfinder is installed
    if ! command -v subfinder >/dev/null 2>&1; then
        echo "[!] subfinder not found. Install it: go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
        return 1
    fi

    # prepare reports directory (override by exporting REPORTS_DIR)
    reports_dir="${REPORTS_DIR:-./reports}"
    mkdir -p "$reports_dir" || { echo "[!] Failed to create reports dir: $reports_dir"; return 1; }

    out_file="${reports_dir}/sub_domains.txt"

    echo -e "\n${Yellow}[~] Running subfinder on ${hostname} (results -> ${out_file})${White}\n"

    # run subfinder and save to file (silent lists only domains)
    /usr/bin/env subfinder -d "$hostname" -silent > "$out_file" 2>/dev/null
    rc=$?

    if [ $rc -ne 0 ]; then
        echo -e "\n[!] subfinder exited with code ${rc}. Check your installation or network."
        # still show whatever was captured (if any)
    fi

    # report results
    count=0
    if [ -f "$out_file" ]; then
        count=$(wc -l < "$out_file" 2>/dev/null || echo 0)
    fi

    if [ "$count" -eq 0 ]; then
        echo -e "${Green}[i] No subdomains found. (${out_file})${White}"
    else
        echo -e "${Green}[+] Found ${count} subdomains. Saved to: ${out_file}${White}"
        # print first 10 entries as a quick preview
        echo -e "\n${Yellow}[~] Preview:${White}"
        head -n 10 "$out_file"
        if [ "$count" -gt 10 ]; then
            echo -e "  ... (use cat ${out_file} to see all)"
        fi
    fi

    return 0
}
gobuster() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+         ${Yellow}[${Green}GOBUSTER${Yellow}]${Blue}             +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname input
    if [ -z "$hostname" ]; then
        echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
        return 1
    fi

    # check if gobuster is installed
    if ! command -v gobuster >/dev/null 2>&1; then
        echo "[!] gobuster not found. Install it: sudo apt install gobuster"
        return 1
    fi

    # setup reports folder
    reports_dir="${REPORTS_DIR:-./reports}"
    mkdir -p "$reports_dir" || { echo "[!] Failed to create reports dir: $reports_dir"; return 1; }

    out_file="${reports_dir}/gobuster_output.txt"

    # determine URL (with http:// if not provided)
    if echo "$hostname" | grep -qE '^https?://'; then
        url="$hostname"
    else
        url="http://${hostname}"
    fi

    # find a default wordlist
    if [ -n "${WORDLIST:-}" ]; then
        wordlist="$WORDLIST"
    else
        for wl in \
            /usr/share/wordlists/dirb/common.txt \
            /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt \
            /usr/share/wordlists/seclists/Discovery/Web-Content/common.txt; do
            if [ -f "$wl" ]; then
                wordlist="$wl"
                break
            fi
        done
    fi

    if [ -z "$wordlist" ] || [ ! -f "$wordlist" ]; then
        echo "[!] No default wordlist found. Please install dirb or seclists or set WORDLIST manually."
        return 1
    fi

    echo -e "\n${Yellow}[~] Running gobuster on ${url}${White}"
    echo -e "${Yellow}[~] Wordlist: ${wordlist}${White}"
    echo -e "${Yellow}[~] Results -> ${out_file}${White}\n"

    # run gobuster in directory mode
    /usr/bin/env gobuster dir -u "$url" -w "$wordlist" \
        -t 50 -s "200,204,301,302,307,401,403" \
        --status-codes-blacklist "" -o "$out_file"
    rc=$?

    if [ $rc -ne 0 ]; then
        echo -e "\n[!] gobuster exited with code ${rc}. Check connection or wordlist."
    fi

    # count lines in the output
    if [ -f "$out_file" ]; then
        count=$(grep -cve '^[[:space:]]*$' "$out_file" || echo 0)
    else
        count=0
    fi

    if [ "$count" -eq 0 ]; then
        echo -e "${Green}[i] No results found or output is empty. (${out_file})${White}"
    else
        echo -e "${Green}[+] Found ${count} results. Saved to: ${out_file}${White}"
        echo -e "\n${Yellow}[~] Preview:${White}"
        head -n 10 "$out_file"
        if [ "$count" -gt 10 ]; then
            echo -e "  ... (use cat ${out_file} to see all)"
        fi
    fi
}
http_header() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+        ${Yellow}[${Green}HTTP HEADERS${Yellow}]${Blue}          +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    if [ -z "$hostname" ]; then
        echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
        return 1
    fi

    if ! command -v curl >/dev/null 2>&1; then
        echo "[!] curl not found. Install it: sudo apt install curl"
        return 1
    fi

    # local probe: try HTTPS then HTTP (self-contained)
    try_probe() {
        local h="$1"
        local u
        if echo "$h" | grep -qE '^https?://'; then
            printf "%s" "$h"
            return 0
        fi
        u="https://${h}"
        if curl -s -I -k --max-time 6 "$u" >/dev/null 2>&1; then
            printf "%s" "$u"
            return 0
        fi
        u="http://${h}"
        if curl -s -I --max-time 6 "$u" >/dev/null 2>&1; then
            printf "%s" "$u"
            return 0
        fi
        # default to https if probes fail
        printf "%s" "https://${h}"
    }

    url=$(try_probe "$hostname")

    echo -e "\n${Yellow}[~] Fetching headers from: ${url}${White}\n"

    headers=$(curl -s -I -L -k --max-time 15 "$url" 2>/dev/null)
    rc=$?
    if [ $rc -ne 0 ] || [ -z "$headers" ]; then
        echo -e "\n[!] Failed to fetch headers from ${url} (curl exit ${rc})."
        return $rc
    fi

    # raw headers
    echo -e "${Green}[+] Raw HTTP headers:${White}"
    echo "$headers"
    echo

    # important parsed fields
    echo -e "${Green}[+] Important header fields (parsed):${White}"
    echo "$headers" | grep -iE '^(Server:|X-Powered-By:|Content-Type:|Set-Cookie:|Strict-Transport-Security:|X-Frame-Options:|Referrer-Policy:|Permissions-Policy:|X-Content-Type-Options:|Content-Security-Policy:|Location:|Via:|X-Forwarded-For:|X-Forwarded-Proto:)' || echo "  (none found)"
    echo

    status_line=$(echo "$headers" | sed -n '1p')
    echo -e "${Green}[+] Status line:${White} ${status_line}"
    echo

    return 0
}
http_fingerprint() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+    ${Yellow}[${Green}HTTP FINGERPRINTING${Yellow}]${Blue}       +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    if [ -z "$hostname" ]; then
        echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
        return 1
    fi

    # requirement check
    if ! command -v curl >/dev/null 2>&1; then
        echo "[!] curl not found. Install it: sudo apt install curl"
        return 1
    fi

    # local probe: try HTTPS then HTTP (self-contained)
    try_probe() {
        local h="$1"
        local u
        if echo "$h" | grep -qE '^https?://'; then
            printf "%s" "$h"
            return 0
        fi
        u="https://${h}"
        if curl -s -I -k --max-time 6 "$u" >/dev/null 2>&1; then
            printf "%s" "$u"
            return 0
        fi
        u="http://${h}"
        if curl -s -I --max-time 6 "$u" >/dev/null 2>&1; then
            printf "%s" "$u"
            return 0
        fi
        printf "%s" "https://${h}"
    }

    url=$(try_probe "$hostname")
    echo -e "\n${Yellow}[~] Fingerprinting target: ${url}${White}\n"

    # run whatweb if available
    if command -v whatweb >/dev/null 2>&1; then
        echo -e "${Green}[~] Running whatweb (fingerprinting) ...${White}"
        /usr/bin/env whatweb --color=never --log-verbose=- "$url" 2>/dev/null || echo "[i] whatweb returned non-zero status (non-fatal)."
        echo
    else
        echo -e "${Yellow}[i] whatweb not found. Install it: sudo apt install whatweb (or see https://github.com/urbanadventurer/WhatWeb)${White}"
        echo
    fi

    # simple header-based hints regardless of whatweb
    headers=$(curl -s -I -L -k --max-time 12 "$url" 2>/dev/null || true)
    echo -e "${Green}[+] Simple tech hints (from headers):${White}"
    echo "$headers" | awk 'BEGIN{IGNORECASE=1} /Server:/{print "  Server -> "$0} /X-Powered-By:/{print "  X-Powered-By -> "$0} /Set-Cookie:/{print "  Cookie -> "$0}' | sed 's/^[ \t]*//'
    echo

    return 0
}
waf_detection() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+         ${Yellow}[${Green}WAF DETECTION${Yellow}]${Blue}        +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    if [ -z "$hostname" ]; then
        echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
        return 1
    fi

    # local probe: try HTTPS then HTTP (self-contained)
    try_probe() {
        local h="$1"
        local u
        if echo "$h" | grep -qE '^https?://'; then
            printf "%s" "$h"
            return 0
        fi
        u="https://${h}"
        if command -v curl >/dev/null 2>&1 && curl -s -I -k --max-time 6 "$u" >/dev/null 2>&1; then
            printf "%s" "$u"
            return 0
        fi
        u="http://${h}"
        if command -v curl >/dev/null 2>&1 && curl -s -I --max-time 6 "$u" >/dev/null 2>&1; then
            printf "%s" "$u"
            return 0
        fi
        printf "%s" "https://${h}"
    }

    url=$(try_probe "$hostname")
    echo -e "\n${Yellow}[~] WAF detection target: ${url}${White}\n"

    if command -v wafw00f >/dev/null 2>&1; then
        echo -e "${Green}[~] Running wafw00f ...${White}"
        /usr/bin/env wafw00f "$url" 2>/dev/null || echo "[i] wafw00f returned non-zero status (non-fatal)."
        echo
    else
        echo -e "${Yellow}[i] wafw00f not found. Install: sudo apt install wafw00f or pip install wafw00f${White}"
        echo
        # fallback quick header hints
        if command -v curl >/dev/null 2>&1; then
            hdrs=$(curl -s -I -L -k --max-time 10 "$url" 2>/dev/null || true)
            echo -e "${Green}[~] Quick WAF header hints:${White}"
            echo "$hdrs" | grep -iE 'Server:|Via:|X-Cache:|X-CDN:|X-WAF|X-Sucuri|X-Akamai|X-CDN-Geo' || echo "  (no obvious WAF headers found)"
            echo
        fi
    fi

    return 0
}
ssl_cert_info() {
    # header
    echo -e "${Blue}+--------------------------------+${White}"
    echo -e "${Blue}+      ${Yellow}[${Green}SSL/TLS & CERT INFO${Yellow}]${Blue}     +${White}"
    echo -e "${Blue}+--------------------------------+${White}"

    # check hostname from menu input
    if [ -z "$hostname" ]; then
        echo "[!] Hostname variable is empty. Please provide a hostname in the menu."
        return 1
    fi

    # check openssl binary
    if ! command -v openssl >/dev/null 2>&1; then
        echo "[!] openssl not found. Install it: sudo apt install openssl"
        return 1
    fi

    # attempt to connect to the host on port 443 and fetch certificate info
    echo -e "\n${Yellow}[~] Connecting to ${hostname}:443 to fetch SSL/TLS certificate info${White}\n"

    cert_info=$(echo | openssl s_client -connect "${hostname}:443" -servername "$hostname" 2>/dev/null | openssl x509 -noout -text)
    rc=$?

    if [ $rc -ne 0 ] || [ -z "$cert_info" ]; then
        echo "[!] Failed to retrieve certificate info from ${hostname}:443"
        return $rc
    fi

    # print certificate summary
    echo -e "${Green}[+] Certificate Details:${White}"
    echo "$cert_info" | awk '
    /Subject:/ {print "  Subject -> "$0}
    /Issuer:/ {print "  Issuer -> "$0}
    /Not Before:/ {print "  Valid From -> "$0}
    /Not After :/ {print "  Valid Until -> "$0}
    /Signature Algorithm:/ {print "  Signature Algorithm -> "$0}
    /Public Key Algorithm:/ {print "  Public Key Algorithm -> "$0}
    '

    echo
    echo -e "${Green}[+] Full certificate info:${White}"
    echo "$cert_info"

    return 0
}
pagelinks () {
	#input
        #echo -e "${Red}------------------------------------${white}"
	echo
        echo -e "${Blue}+--------------------------------+${White}"
        echo -e "${Blue}+         ${Yellow}[${Green}PageLinks${Yellow}]${Blue}            +${White}"
        echo -e "${Blue}+--------------------------------+${White}"

        curl https://api.hackertarget.com/pagelinks/?q=$hostname --connect-timeout 15

}
zonetransfer () {
	#input
        #echo -e "${Red}------------------------------------${white}"
	echo
        echo -e "${Blue}+--------------------------------+${White}"
        echo -e "${Blue}+        ${Yellow}[${Green}Zonetransfer${Yellow}]${Blue}          +${White}"
        echo -e "${Blue}+--------------------------------+${White}"

        curl https://api.hackertarget.com/zonetransfer/?q=$hostname --connect-timeout 15

}
subnetcalc () {
	#input
        #echo -e "${Red}------------------------------------${white}"
	echo
        echo -e "${Blue}+--------------------------------+${White}"
        echo -e "${Blue}+          ${Yellow}[${Green}SubnetCalc${Yellow}]${Blue}          +${White}"
        echo -e "${Blue}+--------------------------------+${White}"

        curl https://api.hackertarget.com/subnetcalc/?q=$hostname --connect-timeout 15

}
shareddns () {
	#input
        #echo -e "${Red}------------------------------------${white}"
	echo
        echo -e "${Blue}+--------------------------------+${White}"
        echo -e "${Blue}+          ${Yellow}[${Green}SharedDNS${Yellow}]${Blue}           +${White}"
        echo -e "${Blue}+--------------------------------+${White}"

        curl https://api.hackertarget.com/findshareddns/?q=$hostname --connect-timeout 15

}
alloftheabove() {
    # prepare reports directory and output file
    reports_dir="${REPORTS_DIR:-./reports}"
    mkdir -p "$reports_dir" || { echo "[!] Failed to create reports dir: $reports_dir"; return 1; }
    out_file="${reports_dir}/output_report.txt"

    echo -e "\n${Yellow}[~] Running all tools and saving output to: ${out_file}${White}\n"

    {
        echo "===== ALL TOOLS RUN: $(date -u) ====="
        echo

        echo "---- IPLOOKUP ----"
        iplookup || echo "[i] iplookup exited with code $?"
        echo

        echo "---- PING ----"
        ping || echo "[i] ping exited with code $?"
        echo

        echo "---- WHOIS ----"
        whois || echo "[i] whois exited with code $?"
        echo

        echo "---- GEOIP ----"
        geoip || echo "[i] geoip exited with code $?"
        echo

        echo "---- TRACEROUTE ----"
        traceroute || echo "[i] traceroute exited with code $?"
        echo

        echo "---- DNSLOOKUP ----"
        dnslookup || echo "[i] dnslookup exited with code $?"
        echo

        echo "---- NMAP ----"
        nmap || echo "[i] nmap exited with code $?"
        echo

        echo "---- SUBDOMAINS ----"
        subdomains || echo "[i] subdomains exited with code $?"
        echo

        echo "---- GOBUSTER ----"
        gobuster || echo "[i] gobuster exited with code $?"
        echo

        echo "---- HTTP HEADER ----"
        http_header || echo "[i] http_header exited with code $?"
        echo

        echo "---- HTTP FINGERPRINTING ----"
        http_fingerprint || echo "[i] http_fingerprint exited with code $?"
        echo

        echo "---- WAF DETECTION ----"
        waf_detection || echo "[i] waf_detection exited with code $?"
        echo

        echo "---- SSL/TLS & CERT INFO ----"
        ssl_cert_info || echo "[i] ssl_cert_info exited with code $?"
        echo

        echo "===== END OF RUN: $(date -u) ====="
    } 2>&1 | tee "$out_file"

    echo -e "\n${Green}[+] Saved combined report to: ${out_file}${White}"
    return 0
}

clear
logo
actions
echo ""
echo -ne "${Green}[#] Enter your choice: ${White}"
read ch
case  $ch  in

    1)
    	input
	iplookup ;;

    2)
    	input
	ping ;;

    3)
    	input
	whois ;;

    4)
	input
	geoip ;;
    
    5)
	input
	traceroute ;;

    6)
	input
	dnslookup ;;    

    7)
 	input
	nmap ;;

    8)
    	input
	subdomains ;;
    
    9)
	input
	gobuster ;;
   
    10)
	input
	http_header ;;
	
    11)
	input
	http_fingerprint ;;

    12)
	input
	waf_detection ;;
 
    13)         	    
        input
	ssl_cert_info ;;
	
    14)
	input
	alloftheabove ;;
    
    Q)	
	echo -e "${Cyan}[*] Exiting..."
	sleep 0.2
        exit ;;


    * )
    echo -e "${Cyan}[*] INVALID OPTION"  
    sleep 0.2
    echo -e "${Cyan}[*] Exiting..."
    sleep 0.2
    exit ;;

esac




