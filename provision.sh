#!/bin/bash

# --- 1. Install Cockpit ---
# This provides a web-based GUI for server management.
echo "--> Installing Cockpit..."
sudo apt update
sudo apt install -y cockpit
echo "--> Cockpit installed."

# Check Cockpit service status (it should start automatically)
echo "--> Checking Cockpit service status..."
sudo systemctl status cockpit --no-pager
# Expected output should show 'active (running)'

# Enable Cockpit if it's not already enabled
sudo systemctl enable --now cockpit.socket

# --- 2. Configure Firewall for Cockpit ---
# Allows inbound TCP traffic on port 9090 for the web interface.
echo "--> Configuring local firewall to open port 9090..."
sudo ufw allow 9090/tcp
sudo ufw reload
echo "--> Port 9090 opened in local firewall."

# --- 3. Install and Configure Datadog Agent ---
# This will collect all the metrics and logs for the Datadog platform.
echo "--> Installing Datadog Agent..."

# Get the latest Datadog Agent stable release key
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys A2923DFF56EDA6E76E55E492D3A80DD0FDC26E34

# Add the Datadog repository
echo "deb https://apt.datadoghq.com/ stable main" | sudo tee /etc/apt/sources.list.d/datadog.list

# Update package list and install the Agent
sudo apt update
sudo apt install datadog-agent -y

# Configure Datadog Agent with your API key
# The DD_API_KEY is passed from the Vagrantfile.
if [ -z "$DD_API_KEY" ]; then
  echo "Error: Datadog API key is not set. Please set it in your Vagrantfile or as an environment variable."
else
  sudo sed -i "s/# api_key: <API_KEY>/api_key: $DD_API_KEY/" /etc/datadog-agent/datadog.yaml
  echo "--> Datadog API key configured."
fi

# Restart the Agent to apply changes
sudo systemctl restart datadog-agent

# Check Agent status
sudo systemctl status datadog-agent
echo "--> Datadog Agent installed and configured."

# --- 4. Install Stress Utility ---
# This tool is used to simulate high CPU load.
echo "--> Installing stress utility..."
sudo apt install stress -y
echo "--> Stress utility installed."

# --- 5. Simulate CPU Load (Optional, for validation) ---
# Uncomment the following lines if you want to automatically stress the CPU on provisioning.
# echo "--> Simulating CPU load for 120 seconds..."
# stress --cpu 2 --timeout 120s &
# echo "--> CPU stress started in background."
