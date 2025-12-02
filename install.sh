#!/bin/bash

################################################################################
# AD-RECON Installation Script
# Purpose: Install all dependencies and setup ad-recon reconnaissance tool
# Author: bughunter.gopi@gmail.com
# Usage: chmod +x install.sh && ./install.sh
################################################################################

set -e  # Exit on error

# Color definitions (consistent with ad-recon.sh)
Red='\033[1;31m'
Green='\033[1;32m'
Yellow='\033[1;33m'
Blue='\033[1;34m'
Cyan='\033[1;36m'
White='\033[1;37m'
NC='\033[0m'

# ============================================================================
# HELPER FUNCTIONS
# ============================================================================

print_header() {
    echo -e "${Blue}+================================+${White}"
    echo -e "${Blue}+ ${Yellow}$1${Blue} +${White}"
    echo -e "${Blue}+================================+${White}"
}

print_success() {
    echo -e "${Green}[+] $1${White}"
}

print_info() {
    echo -e "${Cyan}[*] $1${White}"
}

print_warning() {
    echo -e "${Yellow}[!] $1${White}"
}

print_error() {
    echo -e "${Red}[ERROR] $1${White}"
}

check_root() {
    if [ "$EUID" -ne 0 ]; then
        print_warning "This script requires sudo privileges for package installation"
        print_info "Attempting to run with sudo..."
        sudo "$0" "$@"
        exit $?
    fi
}

check_command() {
    if command -v "$1" >/dev/null 2>&1; then
        return 0
    else
        return 1
    fi
}

install_package() {
    local package=$1
    local cmd=${2:-$package}
    
    if check_command "$cmd"; then
        print_success "$package is already installed"
        return 0
    fi
    
    print_info "Installing $package..."
    
    if check_command apt; then
        sudo apt update -qq
        sudo apt install -y "$package" >/dev/null 2>&1
    elif check_command yum; then
        sudo yum install -y "$package" >/dev/null 2>&1
    elif check_command pacman; then
        sudo pacman -Sy "$package" --noconfirm >/dev/null 2>&1
    elif check_command brew; then
        brew install "$package" >/dev/null 2>&1
    else
        print_error "Package manager not found. Please install $package manually."
        return 1
    fi
    
    if check_command "$cmd"; then
        print_success "$package installed successfully"
        return 0
    else
        print_error "Failed to install $package"
        return 1
    fi
}

# ============================================================================
# SYSTEM CHECK
# ============================================================================

print_header "System Information"

OS_TYPE=$(uname -s)
print_info "Operating System: $OS_TYPE"

# Check if running on supported OS
if [[ "$OS_TYPE" != "Linux" && "$OS_TYPE" != "Darwin" ]]; then
    print_error "Unsupported OS: $OS_TYPE"
    print_info "ad-recon requires Linux or macOS"
    exit 1
fi

print_success "OS is supported"

# ============================================================================
# PACKAGE MANAGER CHECK
# ============================================================================

print_header "Package Manager Check"

if check_command apt; then
    print_success "apt package manager detected"
    PKG_MANAGER="apt"
elif check_command yum; then
    print_success "yum package manager detected"
    PKG_MANAGER="yum"
elif check_command pacman; then
    print_success "pacman package manager detected"
    PKG_MANAGER="pacman"
elif check_command brew; then
    print_success "brew package manager detected"
    PKG_MANAGER="brew"
else
    print_error "No supported package manager found"
    exit 1
fi

# ============================================================================
# INSTALL REQUIRED DEPENDENCIES
# ============================================================================

print_header "Installing Required Packages"

# Core networking utilities
print_info "Installing core networking utilities..."
install_package "dnsutils" "nslookup"      # For nslookup, dig, host
install_package "iputils-ping" "ping"      # For ping
install_package "whois" "whois"            # For whois lookups
install_package "traceroute" "traceroute"  # For traceroute
install_package "curl" "curl"              # For HTTP requests and APIs
install_package "nmap" "nmap"              # For port scanning

# Kali/Penetration Testing tools
print_info "Installing reconnaissance tools..."
install_package "wafw00f" "wafw00f"        # WAF detection
install_package "whatweb" "whatweb"        # Web fingerprinting
install_package "gobuster" "gobuster"      # Directory/subdomain enumeration

# Additional useful tools
print_info "Installing additional utilities..."
install_package "openssl" "openssl"        # SSL/TLS certificate inspection
install_package "wget" "wget"              # Alternative to curl
install_package "net-tools" "ifconfig"     # Network utilities (optional)

# ============================================================================
# INSTALL GO-BASED TOOLS
# ============================================================================

print_header "Installing Go-Based Tools"

# Check if Go is installed
if ! check_command go; then
    print_info "Go not found. Installing Go..."
    
    if [ "$OS_TYPE" = "Linux" ]; then
        if [ -f /etc/os-release ]; then
            . /etc/os-release
            case "$ID" in
                ubuntu|debian)
                    sudo apt install -y golang-go >/dev/null 2>&1
                    ;;
                fedora|centos|rhel)
                    sudo yum install -y golang >/dev/null 2>&1
                    ;;
                arch)
                    sudo pacman -S go --noconfirm >/dev/null 2>&1
                    ;;
            esac
        fi
    elif [ "$OS_TYPE" = "Darwin" ]; then
        if check_command brew; then
            brew install go >/dev/null 2>&1
        fi
    fi
fi

if check_command go; then
    print_success "Go is installed"
    
    # Install subfinder
    print_info "Installing subfinder (subdomain enumeration)..."
    if go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest >/dev/null 2>&1; then
        print_success "subfinder installed successfully"
    else
        print_warning "subfinder installation had issues - may need manual setup"
    fi
    
    # Ensure Go bin is in PATH
    if [[ ":$PATH:" != *":$HOME/go/bin:"* ]]; then
        print_info "Adding Go bin directory to PATH..."
        export PATH="$HOME/go/bin:$PATH"
        echo 'export PATH="$HOME/go/bin:$PATH"' >> "$HOME/.bashrc"
        echo 'export PATH="$HOME/go/bin:$PATH"' >> "$HOME/.zshrc" 2>/dev/null || true
    fi
else
    print_warning "Go installation failed. You can install subfinder manually:"
    echo "    go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
fi

# ============================================================================
# SETUP AD-RECON
# ============================================================================

print_header "Setting up ad-recon"

# Make the script executable
if [ -f "ad-recon.sh" ]; then
    chmod +x ad-recon.sh
    print_success "ad-recon.sh is now executable"
else
    print_warning "ad-recon.sh not found in current directory"
fi

# Create reports directory
mkdir -p ./reports
print_success "Created ./reports directory for output"

# Create a symlink for easy access (optional)
if [ -f "ad-recon.sh" ]; then
    print_info "Creating symlink for global access (requires sudo)..."
    sudo ln -sf "$(pwd)/ad-recon.sh" /usr/local/bin/ad-recon 2>/dev/null || \
        print_warning "Could not create symlink - you can run: ./ad-recon.sh"
fi

# ============================================================================
# WORDLIST SETUP FOR GOBUSTER
# ============================================================================

print_header "Wordlist Configuration"

print_info "Checking for wordlists (required for gobuster)..."

if [ -f "/usr/share/wordlists/dirb/common.txt" ]; then
    print_success "Found: /usr/share/wordlists/dirb/common.txt"
elif [ -f "/usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt" ]; then
    print_success "Found: /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt"
elif [ -f "/usr/share/wordlists/seclists/Discovery/Web-Content/common.txt" ]; then
    print_success "Found: /usr/share/wordlists/seclists/Discovery/Web-Content/common.txt"
else
    print_warning "No default wordlists found"
    print_info "Install wordlists using one of these commands:"
    echo "    sudo apt install dirbuster"
    echo "    sudo apt install seclists"
    echo "    Or manually set: export WORDLIST=/path/to/wordlist.txt"
fi

# ============================================================================
# DEPENDENCY VERIFICATION
# ============================================================================

print_header "Verifying Installation"

MISSING_DEPS=0
REQUIRED_TOOLS=(
    "nslookup:dnsutils"
    "ping:iputils-ping"
    "whois:whois"
    "traceroute:traceroute"
    "curl:curl"
    "nmap:nmap"
    "wafw00f:wafw00f"
    "openssl:openssl"
)

for tool_pair in "${REQUIRED_TOOLS[@]}"; do
    tool="${tool_pair%:*}"
    pkg="${tool_pair#*:}"
    
    if check_command "$tool"; then
        print_success "$tool is installed"
    else
        print_error "$tool is NOT installed (package: $pkg)"
        MISSING_DEPS=$((MISSING_DEPS + 1))
    fi
done

# Check optional tools
OPTIONAL_TOOLS=(
    "whatweb:whatweb"
    "gobuster:gobuster"
    "subfinder:subfinder"
)

echo ""
print_info "Optional tools:"
for tool_pair in "${OPTIONAL_TOOLS[@]}"; do
    tool="${tool_pair%:*}"
    pkg="${tool_pair#*:}"
    
    if check_command "$tool"; then
        print_success "$tool is installed"
    else
        print_warning "$tool is NOT installed (package: $pkg) - some features will be limited"
    fi
done

# ============================================================================
# FINAL STATUS
# ============================================================================

echo ""
print_header "Installation Summary"

if [ $MISSING_DEPS -eq 0 ]; then
    print_success "All required dependencies are installed!"
    echo ""
    print_success "ad-recon is ready to use!"
    echo ""
    print_info "Quick start:"
    if [ -f "/usr/local/bin/ad-recon" ]; then
        echo "    ad-recon"
    else
        echo "    ./ad-recon.sh"
    fi
else
    print_error "$MISSING_DEPS required dependencies are missing"
    echo ""
    print_info "Run this command to install missing packages:"
    echo "    sudo apt install dnsutils iputils-ping whois traceroute curl nmap wafw00f whatweb gobuster openssl"
    exit 1
fi

echo ""
print_header "Environment Variables (Optional)"
echo ""
print_info "You can customize ad-recon with these environment variables:"
echo ""
echo "    export REPORTS_DIR=/custom/reports/path    # Custom reports directory"
echo "    export RESOLVER=8.8.8.8                    # Custom DNS resolver"
echo "    export WORDLIST=/path/to/wordlist.txt      # Custom wordlist for gobuster"
echo ""
print_info "Example usage:"
echo "    WORDLIST=/usr/share/wordlists/dirb/common.txt ./ad-recon.sh"
echo ""

print_success "Installation complete! Happy reconnaissance! 🔍"
