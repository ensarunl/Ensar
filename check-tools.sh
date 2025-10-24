#!/bin/bash

# check-tools.sh
# A utility to check available development tools and their versions

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to print status
print_status() {
    local tool=$1
    local status=$2
    local version=$3

    if [ "$status" = "found" ]; then
        echo -e "${GREEN}✓${NC} $tool: $version"
    else
        echo -e "${RED}✗${NC} $tool: not found"
    fi
}

echo "========================================"
echo "  Development Tools Check"
echo "========================================"
echo ""

# Version Control
echo "Version Control:"
if command_exists git; then
    print_status "Git" "found" "$(git --version | cut -d' ' -f3)"
else
    print_status "Git" "not found" ""
fi
echo ""

# Programming Languages
echo "Programming Languages:"

# Python
if command_exists python3; then
    print_status "Python 3" "found" "$(python3 --version | cut -d' ' -f2)"
else
    print_status "Python 3" "not found" ""
fi

if command_exists python; then
    print_status "Python" "found" "$(python --version 2>&1 | cut -d' ' -f2)"
else
    print_status "Python" "not found" ""
fi

# Node.js
if command_exists node; then
    print_status "Node.js" "found" "$(node --version)"
else
    print_status "Node.js" "not found" ""
fi

# npm
if command_exists npm; then
    print_status "npm" "found" "$(npm --version)"
else
    print_status "npm" "not found" ""
fi

# Go
if command_exists go; then
    print_status "Go" "found" "$(go version | cut -d' ' -f3 | sed 's/go//')"
else
    print_status "Go" "not found" ""
fi

# Rust
if command_exists rustc; then
    print_status "Rust" "found" "$(rustc --version | cut -d' ' -f2)"
else
    print_status "Rust" "not found" ""
fi

# Java
if command_exists java; then
    print_status "Java" "found" "$(java -version 2>&1 | head -n 1 | cut -d'"' -f2)"
else
    print_status "Java" "not found" ""
fi

# Ruby
if command_exists ruby; then
    print_status "Ruby" "found" "$(ruby --version | cut -d' ' -f2)"
else
    print_status "Ruby" "not found" ""
fi
echo ""

# Build Tools
echo "Build Tools:"

# Make
if command_exists make; then
    print_status "Make" "found" "$(make --version | head -n 1 | grep -oP '\d+\.\d+' | head -n 1)"
else
    print_status "Make" "not found" ""
fi

# CMake
if command_exists cmake; then
    print_status "CMake" "found" "$(cmake --version | head -n 1 | cut -d' ' -f3)"
else
    print_status "CMake" "not found" ""
fi

# Gradle
if command_exists gradle; then
    print_status "Gradle" "found" "$(gradle --version | grep 'Gradle' | cut -d' ' -f2)"
else
    print_status "Gradle" "not found" ""
fi

# Maven
if command_exists mvn; then
    print_status "Maven" "found" "$(mvn --version | head -n 1 | cut -d' ' -f3)"
else
    print_status "Maven" "not found" ""
fi
echo ""

# Container Tools
echo "Container Tools:"

# Docker
if command_exists docker; then
    print_status "Docker" "found" "$(docker --version | cut -d' ' -f3 | tr -d ',')"
else
    print_status "Docker" "not found" ""
fi

# Docker Compose
if command_exists docker-compose; then
    print_status "Docker Compose" "found" "$(docker-compose --version | cut -d' ' -f3 | tr -d ',')"
else
    print_status "Docker Compose" "not found" ""
fi

# Kubernetes
if command_exists kubectl; then
    print_status "kubectl" "found" "$(kubectl version --client --short 2>/dev/null | cut -d' ' -f3 || echo 'installed')"
else
    print_status "kubectl" "not found" ""
fi
echo ""

# Text Editors & IDEs
echo "Editors:"

# Vim
if command_exists vim; then
    print_status "Vim" "found" "$(vim --version | head -n 1 | grep -oP '\d+\.\d+' | head -n 1)"
else
    print_status "Vim" "not found" ""
fi

# Nano
if command_exists nano; then
    print_status "Nano" "found" "$(nano --version | head -n 1 | grep -oP '\d+\.\d+' | head -n 1)"
else
    print_status "Nano" "not found" ""
fi

# Code
if command_exists code; then
    print_status "VS Code" "found" "$(code --version | head -n 1)"
else
    print_status "VS Code" "not found" ""
fi
echo ""

# Database Tools
echo "Database Tools:"

# MySQL
if command_exists mysql; then
    print_status "MySQL" "found" "$(mysql --version | grep -oP '\d+\.\d+\.\d+' | head -n 1)"
else
    print_status "MySQL" "not found" ""
fi

# PostgreSQL
if command_exists psql; then
    print_status "PostgreSQL" "found" "$(psql --version | cut -d' ' -f3)"
else
    print_status "PostgreSQL" "not found" ""
fi

# MongoDB
if command_exists mongo; then
    print_status "MongoDB" "found" "$(mongo --version | head -n 1 | grep -oP '\d+\.\d+\.\d+' | head -n 1)"
else
    print_status "MongoDB" "not found" ""
fi

# Redis
if command_exists redis-cli; then
    print_status "Redis" "found" "$(redis-cli --version | cut -d' ' -f2)"
else
    print_status "Redis" "not found" ""
fi
echo ""

# Other Useful Tools
echo "Other Tools:"

# curl
if command_exists curl; then
    print_status "curl" "found" "$(curl --version | head -n 1 | cut -d' ' -f2)"
else
    print_status "curl" "not found" ""
fi

# wget
if command_exists wget; then
    print_status "wget" "found" "$(wget --version | head -n 1 | cut -d' ' -f3)"
else
    print_status "wget" "not found" ""
fi

# jq
if command_exists jq; then
    print_status "jq" "found" "$(jq --version | cut -d'-' -f2)"
else
    print_status "jq" "not found" ""
fi

# tmux
if command_exists tmux; then
    print_status "tmux" "found" "$(tmux -V | cut -d' ' -f2)"
else
    print_status "tmux" "not found" ""
fi

# screen
if command_exists screen; then
    print_status "screen" "found" "$(screen --version | head -n 1 | grep -oP '\d+\.\d+\.\d+' | head -n 1)"
else
    print_status "screen" "not found" ""
fi

echo ""
echo "========================================"
echo "  Check Complete"
echo "========================================"
