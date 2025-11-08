# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  # Use Ubuntu 22.04 LTS
  config.vm.box = "ubuntu/jammy64"
  
  # VM name
  config.vm.hostname = "disposable-security-vm"
  
  # Network configuration - forward port for web interface
  config.vm.network "forwarded_port", guest: 8080, host: 8080
  config.vm.network "forwarded_port", guest: 8090, host: 8090  # OWASP ZAP
  
  # VM resources
  config.vm.provider "virtualbox" do |vb|
    vb.name = "DisposableSecurityVM"
    vb.memory = "4096"
    vb.cpus = 2
  end
  
  # Provision the VM with security tools
  config.vm.provision "shell", path: "provision.sh"
  
  # Copy helper scripts to VM
  config.vm.provision "file", source: "scripts/", destination: "/home/vagrant/scripts/"
  
  # Copy web interface to VM
  config.vm.provision "file", source: "web/", destination: "/home/vagrant/web/"
  
  # Final setup
  config.vm.provision "shell", inline: <<-SHELL
    # Make scripts executable
    chmod +x /home/vagrant/scripts/*.sh
    
    # Set up simple web server for the onboarding interface
    cd /home/vagrant/web
    nohup python3 -m http.server 8080 > /dev/null 2>&1 &
    
    echo "=================================================="
    echo "DisposableVM is ready!"
    echo "Access the onboarding tutorial at: http://localhost:8080"
    echo "=================================================="
  SHELL
end
