echo	"Commence Deployment"


#1 - USER MANAGEMENT
#create user
sudo adduser nfs_client

#add user to sudo
sudo adduser nfs_client
sudo

#set user password policy:
#Min passud age: 3; Max passud age: 30: Inactivity period: 14; Warning perlod: 14; chage -m 3 -M 30 -1 7 -W 14	nfs_client

#2 - SECURITY CONFIGURATION
#enable ufw
sudo ufw enable

#close SSH Remote Access
sudo ufw deny 22

#enable NFS ports
sudo ufw insert 1 allow 2049,111,20048,4001,4002

#3 - NETWORK FILE SYSTEM (NFS) SETUP
#Install NFS Client
sudo apt install nfs-common

#create mount directory
sudo skdir /mnt/nfs_cllent_share

#mount remote directory
echo	"Please run	-	sudo mount X.X.X.X:/mnt/nfs_share /mnt/nfs_cllent_share\nWhere X.X.X.X is the IP of the main server"


echo	"End Of Line"