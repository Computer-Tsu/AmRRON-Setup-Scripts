#!/bin/bash
 ################################################################################
 ################################################################################
 #######################       AmRRON Vara Setup        #########################
 #######################        Created by TB-14        #########################
 #######################          05 NOV 2022           #########################
 ################################################################################
 ################################################################################


### This script will perform basic setup for VARA.
### Tested on Mint 21
### Using guidance and tools from TK-05, KM4ACK, ptitSeb, Box86, and KI7POL

VARAHFVER=$(curl -s https://rosmodem.wordpress.com/ | grep -m 1 "VARA HF" | awk -F "VARA HF" '{print $2}' | awk -F " " '{print $1}' | sed s/\ //g)
VARAFMVER=$(curl -s https://rosmodem.wordpress.com/ | grep -m 1 "VARA FM" | awk -F "VARA FM" '{print $2}' | awk -F " " '{print $1}' | sed s/\ //g)
VARACHATVER=$(curl -s https://rosmodem.wordpress.com/ | grep -m 1 "VARA Chat" | awk -F "VARA Chat" '{print $2}' | awk -F " " '{print $1}' | sed s/\ //g)


VARAFMLINK=$(curl -s https://rosmodem.wordpress.com/ | grep -oP '(?=https://mega.nz).*?(?=" target="_blank" rel="noopener noreferrer">VARA FM v)')
VARAHFLINK=$(curl -s https://rosmodem.wordpress.com/ | grep -oP '(?=https://mega.nz).*?(?=" target="_blank" rel="noopener noreferrer">VARA HF v)')
VARACHATLINK=$(curl -s https://rosmodem.wordpress.com/ | grep -oP '(?=https://mega.nz).*?(?=" target="_blank" rel="noopener noreferrer">VARA Chat v)')


function usergroups() {
clear;echo
echo "adding user to tty, dialout, & audio groups"
sleep 1
MYUSER=$(whoami)
CHK_DIALOUT=$(id -nG | grep dialout)
CHK_TTY=$(id -nG | grep tty)
CHK_AUDIO=$(id -nG | grep audio)

if [ -z "$CHK_DIALOUT" ]; then
echo "Adding user to dialout group"
sudo usermod -a -G dialout $MYUSER
else
echo "User already in dialout group"
fi

if [ -z "$CHK_TTY" ]; then
echo "Adding user to tty group"
sudo usermod -a -G tty $MYUSER
else
echo "User already in tty group"
fi

if [ -z "$CHK_AUDIO" ]; then
echo "Adding user to audio group"
sudo usermod -a -G audio $MYUSER
else
echo "User already in audio group"
fi
}

function install_wine() {
export WINEARCH=win32

#install dependencies
sudo apt install -y wine-stable winetricks

#install with wintricks
winetricks winxp
winetricks sound=pulse
winetricks vb6run
winetricks -q vcrun2015

#Install Driver
cd $HOME/Downloads
wget http://files.k6eta.com/pdh.dll.zip
unzip pdh.dll.zip && rm pdh.dll.zip
mv pdh.dll $HOME/.wine/drive_c/windows/system32

}

function installvara() {
#download/install VARA HF/FM
sudo apt install -y megatools curl p7zip-full
mkdir -P $USERDIR/VARA && cd $USERDIR/VARA
megadl $VARAHFLINK
megadl $VARAFMLINK
megadl $VARACHATLINK
echo "unzipping VARA files"
sleep 1
unzip VARA\ FM\ $VARAFMVER\ Setup.zip
unzip VARA\ HF\ $VARAHFVER\ Setup.zip
unzip VARA\ Chat\ $VARACHATVER\ Setup.zip
rm VARA\ FM\ $VARAFMVER\ Setup.zip VARA\ HF\ $VARAHFVER\ Setup.zip VARA\ Chat\ $VARACHATVER\ Setup.zip
#install VARA FM with wine
/usr/bin/wine VARA\ FM\ setup\ \(Run\ as\ Administrator\).exe
#install VARA with wine
/usr/bin/wine VARA\ setup\ \(Run\ as\ Administrator\).exe


}

function installrmsexpress() {
mkdir -P $USERDIR/Winlink && cd $USERDIR/Winlink
wget -q -r -l1 -np -nd -A "Winlink_Express_install_*.zip" https://downloads.winlink.org/User%20Programs
unzip Winlink_Express_install*.zip
/usr/bin/wine Winlink_Express_install.exe

}


echo $VARAHFVER $VARAFMVER $VARACHATVER
megadl $VARAHFLINK
megadl $VARAFMLINK
megadl $VARACHATLINK
wget -q -r -l1 -np -nd -A "Winlink_Express_install_*.zip" https://downloads.winlink.org/User%20Programs
#usergroups
#install_wine
#installvara
#installrmsexpress