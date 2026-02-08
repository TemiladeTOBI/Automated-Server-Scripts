"Commence Deployment"


#1 - USER MANAGEMENT
#create user
sudo adduser auto_server

#add user to sudo
sudo adduser auto_server sudo

#set user password policy:
#Min passwd age: 3; Max passud age: 30; Inactivity period: 14; Warning period: 14;
chage -m 3 -M 30 -1 7 -k 14 auto_server

#2 - SECURITY CONFIGURATION
#enable ufw
sudo ufw enable

#close SSH Remote Access
sudo ufw deny 22

#enable NFS ports
sudo ufw insert 1 allow 2049,111,20048,4001,4002
43 - NETHORK FILE SYSTEM (NFS) SETUP

#install NFS
sudo apt Install nfs-kernel-server

#create mount directory
sudo akdir /mnt/nfs_share

#edit config
#Enable '/mnt/nfs_share" dir for Read/Hrite, Synced access, disable Subtree check
EXPORT = s"\n/mnt/nfs_share	*(rw,sync, no_subtree_check)"
sudo echo EXPORT	>>	/etc/exports
#apply new config
sudo exportfs -a


echo "End Of Line"