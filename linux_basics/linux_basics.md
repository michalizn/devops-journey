# Linux Basics (DevOps Foundation Level)

We’ll structure it by topic — and you’ll create one Markdown file with all of this (I’ll show you exactly how).

⸻

##  1. Navigation & Filesystem

Linux organizes everything in a hierarchical structure — everything starts from / (root).

### Command	Description
pwd	Print current working directory
ls	List files in current dir
cd dir_name	Change directory
mkdir name	Create new directory
rmdir name	Remove empty directory
touch file.txt	Create empty file
cp source dest	Copy file
mv source dest	Move or rename file
rm file.txt	Delete file

Example:

mkdir -p ~/projects/linux_basics
cd ~/projects/linux_basics
touch test.txt
echo "Hello DevOps" > test.txt
cat test.txt


⸻

## 2. Viewing & Editing Files

### Command	Description
cat file.txt	Show entire file content
less file.txt	View file with scroll (q to quit)
head -n 5 file.txt	Show first 5 lines
tail -n 5 file.txt	Show last 5 lines
nano file.txt	Edit text directly in terminal
vim file.txt	Advanced terminal editor (optional)


⸻

## 3. Permissions & Ownership

Every file has an owner, group, and permission bits:

-rwxr-xr--

	•	r = read, w = write, x = execute
	•	First three: owner, next three: group, last three: others

### Command	Description
ls -l	Show permissions
chmod 755 file	Change permissions
chown user:group file	Change owner/group
sudo	Run command as root

Example:

chmod 600 test.txt
ls -l test.txt
sudo chown $USER:$USER test.txt


⸻

## 4. System Info & Processes

### Command	Description
uname -a	Show system info
top	Show running processes
ps aux	List all processes
kill PID	Stop a process
df -h	Disk space usage
free -h	Memory usage
uptime	System uptime


⸻

## 5. Networking

### Command	Description
ip a	Show IP addresses
ping 8.8.8.8	Test connectivity
curl http://example.com	Get web data
wget URL	Download file
ss -tuln	Show listening ports


⸻

## 6. Packages & Software

### Command	Description
sudo apt update	Refresh package lists
sudo apt upgrade	Update packages
sudo apt install package	Install new package
sudo apt remove package	Remove package

Example:

sudo apt install htop
htop


⸻

## 7. Scripting Basics

Create a file:

nano hello.sh

Paste:

#!/bin/bash
echo "Hello $(whoami)! The time is $(date)."

Save → exit (Ctrl + O, Enter, Ctrl + X)
Make it executable:

chmod +x hello.sh
./hello.sh

