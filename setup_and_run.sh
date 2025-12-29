#!/bin/bash

# Define colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}Starting setup for HHSTest App...${NC}"

# Check for API Key
if [ -z "$GOOGLE_API_KEY" ]; then
    echo -e "${YELLOW}WARNING: GOOGLE_API_KEY is not set.${NC}"
    echo "Please export your Google API Key to run the app:"
    echo "export GOOGLE_API_KEY='your-api-key-here'"
    read -p "Enter your Google API Key now (or press Enter to skip if set in environment): " user_key
    if [ ! -z "$user_key" ]; then
        export GOOGLE_API_KEY="$user_key"
    fi
fi

# Create Virtual Environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo -e "${GREEN}Creating virtual environment...${NC}"
    python3 -m venv venv
else
    echo -e "${GREEN}Virtual environment already exists.${NC}"
fi

# Activate Virtual Environment
source venv/bin/activate

# Install Dependencies
echo -e "${GREEN}Installing dependencies...${NC}"
pip install -r requirements.txt

# Run the App
echo -e "${GREEN}Running the application...${NC}"
python app.py
