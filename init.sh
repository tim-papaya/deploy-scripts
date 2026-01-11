NEW_USER=mt_user
NEW_SSH_PORT=52781

sudo apt-get install vim
apt install git nmap net-tools curl docker.io openssl -y
udo apt install docker-compose-v2

sudo adduser $NEW_USER
sudo usermod -aG docker $NEW_USER


# check all open ports
sudo ss -tulpn
sudo ufw status verbose

# open new ssh port
sudo ufw allow $NEW_SSH_PORT/tcp

# FirstVds - check and remove hosting confs
ls -l /etc/ssh/sshd_config.d/
rm  /etc/ssh/sshd_config.d/40-hosting.conf

# Reload ssh service
sudo vim /etc/ssh/sshd_config
sudo systemctl restart sshd.service
sudo systemctl daemon-reload
sudo systemctl restart sshd.socket

# Check openvpn
# Remove comp-lzo
sudo ufw allow 1194/upd

ls -l /etc/openvpn/server
ls -l /etc/openvpn/client

sudo journalctl -u openvpn-server@server.service
sudo systemctl start openvpn-server@server.service

# CAREFULLY
# disable default ssh
sudo ufw deny 22/tcp