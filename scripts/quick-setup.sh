#!/bin/bash
# AI Agent Toolkit - Quick Setup Script
# Usage: ./quick-setup.sh

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print banner
echo -e "${BLUE}"
echo "╔═══════════════════════════════════════════╗"
echo "║     🤖 AI Agent Toolkit - Quick Setup     ║"
echo "╚═══════════════════════════════════════════╝"
echo -e "${NC}"

# Check if Hermes is installed
check_hermes() {
    if command -v hermes &> /dev/null; then
        echo -e "${GREEN}✓${NC} Hermes Agent is installed"
        hermes --version
    else
        echo -e "${YELLOW}⚠${NC} Hermes Agent not found"
        read -p "Install Hermes Agent? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            echo -e "${BLUE}Installing Hermes Agent...${NC}"
            curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
        else
            echo -e "${RED}✗${NC} Hermes Agent is required. Exiting."
            exit 1
        fi
    fi
}

# Setup SOUL.md
setup_soul() {
    echo -e "\n${BLUE}Setting up SOUL.md...${NC}"
    
    if [ -f ~/.hermes/SOUL.md ]; then
        echo -e "${YELLOW}⚠${NC} SOUL.md already exists"
        read -p "Overwrite? (y/n): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo -e "${BLUE}Skipping SOUL.md setup${NC}"
            return
        fi
    fi
    
    cp templates/SOUL.md ~/.hermes/SOUL.md
    echo -e "${GREEN}✓${NC} SOUL.md copied to ~/.hermes/"
    echo -e "${YELLOW}📝${NC} Edit ~/.hermes/SOUL.md to customize your agent"
}

# Setup config
setup_config() {
    echo -e "\n${BLUE}Setting up config.yaml...${NC}"
    
    if [ -f ~/.hermes/config.yaml ]; then
        echo -e "${YELLOW}⚠${NC} config.yaml already exists"
        read -p "Overwrite? (y/n): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo -e "${BLUE}Skipping config setup${NC}"
            return
        fi
    fi
    
    cp templates/config.yaml ~/.hermes/config.yaml
    echo -e "${GREEN}✓${NC} config.yaml copied to ~/.hermes/"
    echo -e "${YELLOW}📝${NC} Edit ~/.hermes/config.yaml to add your API keys"
}

# Setup skills
setup_skills() {
    echo -e "\n${BLUE}Setting up skills...${NC}"
    
    mkdir -p ~/.hermes/skills
    
    if [ -f ~/.hermes/skills/example-skill.md ]; then
        echo -e "${YELLOW}⚠${NC} Example skill already exists"
        read -p "Overwrite? (y/n): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo -e "${BLUE}Skipping skills setup${NC}"
            return
        fi
    fi
    
    cp templates/skills/example-skill.md ~/.hermes/skills/
    echo -e "${GREEN}✓${NC} Example skill copied to ~/.hermes/skills/"
}

# Install gateway
install_gateway() {
    echo -e "\n${BLUE}Installing gateway...${NC}"
    
    read -p "Install Hermes gateway as systemd service? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        # Enable linger for headless servers
        echo -e "${BLUE}Enabling linger...${NC}"
        sudo loginctl enable-linger $USER 2>/dev/null || true
        
        # Install gateway
        echo -e "${BLUE}Installing gateway service...${NC}"
        hermes gateway install <<< "y
y"
        
        echo -e "${GREEN}✓${NC} Gateway installed"
    else
        echo -e "${BLUE}Skipping gateway installation${NC}"
    fi
}

# Start gateway
start_gateway() {
    echo -e "\n${BLUE}Starting gateway...${NC}"
    
    read -p "Start Hermes gateway now? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        hermes gateway start
        echo -e "${GREEN}✓${NC} Gateway started"
        
        # Show status
        echo -e "\n${BLUE}Gateway Status:${NC}"
        hermes gateway status
    else
        echo -e "${BLUE}Skipping gateway start${NC}"
    fi
}

# Print next steps
print_next_steps() {
    echo -e "\n${GREEN}"
    echo "╔═══════════════════════════════════════════╗"
    echo "║          ✅ Setup Complete!               ║"
    echo "╚═══════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${BLUE}Next Steps:${NC}"
    echo ""
    echo "  1. Edit your agent personality:"
    echo -e "     ${YELLOW}nano ~/.hermes/SOUL.md${NC}"
    echo ""
    echo "  2. Configure your API keys:"
    echo -e "     ${YELLOW}nano ~/.hermes/config.yaml${NC}"
    echo ""
    echo "  3. Test your agent:"
    echo -e "     ${YELLOW}hermes${NC}"
    echo ""
    echo "  4. Check gateway status:"
    echo -e "     ${YELLOW}hermes gateway status${NC}"
    echo ""
    echo "  5. View logs:"
    echo -e "     ${YELLOW}journalctl --user -u hermes-gateway -f${NC}"
    echo ""
    echo -e "${BLUE}Documentation:${NC}"
    echo "  📖 https://hermes-agent.nousresearch.com/docs"
    echo ""
    echo -e "${BLUE}Examples:${NC}"
    echo "  🚀 examples/crypto-agent.md"
    echo "  🔧 examples/devops-agent.md"
    echo "  🎨 examples/creative-agent.md"
    echo ""
}

# Main setup flow
main() {
    check_hermes
    setup_soul
    setup_config
    setup_skills
    install_gateway
    start_gateway
    print_next_steps
}

# Run main function
main
