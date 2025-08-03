# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
    # Use a recent Ubuntu box
    config.vm.box = "ubuntu/focal64"
  
    # Configure the virtual machine's resources
    config.vm.provider "virtualbox" do |vb|
      vb.name = "datadog-project-vm"
      vb.memory = "2048"
      vb.cpus = "2"
    end
  
    # Configure port forwarding for SSH and Cockpit
    # This maps ports on your local machine to ports on the VM.
    # The SSH port is changed from 22 to 2022 for security demonstration.
    config.vm.network "forwarded_port", guest: 22, host: 2022, id: "ssh", auto_correct: true
    config.vm.network "forwarded_port", guest: 9090, host: 9090, id: "cockpit"
  
    # Provision the VM using the 'provision.sh' script
    # This script will be executed on the VM after it boots up.
    config.vm.provision "shell", path: "provision.sh"
  
    # Add a Datadog API key as an environment variable for the provision script.
    # IMPORTANT: Replace '<YOUR_DATADOG_API_KEY>' with your actual API key.
    # You can also pass it in via the command line with `vagrant up --provision-with "shell"`
    # if you don't want to hardcode it here.
    config.vm.provision "shell", inline: <<-SHELL
      export DD_API_KEY="<YOUR_DATADOG_API_KEY>"
    SHELL
  end